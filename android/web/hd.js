'use strict';
/* Desenhista HD. O cartucho HD anota os comandos de desenho na memoria de video do TIC-80; este arquivo
   le a lista a cada quadro, monta as camadas em 240x136 e deixa o resto com a placa de video:
   contorno liso, relevo (normal mapping), luzes das lampadas e das armas, feixe do capacete e brilho (bloom). */
const HD=(()=>{
const W=240,H=136,MAGIA=[0x53,0x39,0x48,0x44,0xA7,0x5C,0xE3,0x1B];
const base=new Uint8Array(W*H*4), solido=new Uint8Array(W*H), RAIOS=48;
const luzA=new Float32Array(32*4), luzB=new Float32Array(32*4), raios=new Float32Array(RAIOS), cores=new Float32Array(48);
let gl,ui,ctx,prog={},alvo={},vao,Q,meio,quadro=-1,ram=-1,procura=0,uiAntes='',barra,cb,barraAntes=[],est={},textos=[];

// ------------------------------------------------ camadas em 240x136: R fundo, G parede, B piso, A personagens
let brilho=0,canal=3,claro=false,heroi=0; // o heroi leva a marca 32: ele desliza separado dos outros
function px(x,y,c){ if(x>=0&&y>=0&&x<W&&y<H)base[(y*W+x)*4+canal]=(claro&&c>0?5:c+((brilho&&(c===4||c===5||c>=7&&c<=9))?16:0))+heroi }
function ret(x,y,w,h,c){ for(let j=Math.max(0,y);j<Math.min(H,y+h);j++)for(let i=Math.max(0,x);i<Math.min(W,x+w);i++)px(i,j,c) }
function lin(x,y,a,b,c){
  const dx=Math.abs(a-x),dy=-Math.abs(b-y),sx=x<a?1:-1,sy=y<b?1:-1;let e=dx+dy,n=dx-dy+2;
  while(n--){ px(x,y,c); if(x===a&&y===b)break; const f=2*e; if(f>=dy){e+=dy;x+=sx} if(f<=dx){e+=dx;y+=sy} }
}
function circulo(x,y,r,c,so){ for(let j=-r;j<=r;j++)for(let i=-r;i<=r;i++){const d=i*i+j*j; if(d<=r*r+r*.8&&(!so||d>(r-1)*(r-1)+(r-1)*.8))px(x+i,y+j,c)} }
function trian(p,c){
  const [a,b,d,e,f,g]=p, s=(d-a)*(g-b)-(e-b)*(f-a); if(!s)return;
  for(let y=Math.max(0,Math.min(b,e,g));y<=Math.min(H-1,Math.max(b,e,g));y++)for(let x=Math.max(0,Math.min(a,d,f));x<=Math.min(W-1,Math.max(a,d,f));x++){
    const u=((x-a)*(g-b)-(y-b)*(f-a))/s, v=((d-a)*(y-b)-(e-b)*(x-a))/s; if(u>=-.01&&v>=-.01&&u+v<=1.01)px(x,y,c);
  }
}
function mapa(m,mx,my,mw,mh,sx,sy,chave){
  const longe=my>=102&&!chave;
  for(let j=0;j<mh;j++){ const y0=sy+j*8; if(y0<=-8||y0>=H||my+j<0||my+j>135)continue;
    for(let i=0;i<mw;i++){ const x0=sx+i*8; if(x0<=-8||x0>=W||mx+i<0||mx+i>239)continue;
      const t=m[0x8000+(my+j)*240+mx+i], f=m[0x14404+t], ch=longe?0:(f&3)?2:1, p=0x4000+t*32;
      let n9=0; if(ch===1)for(let k=0;k<32;k++){const v=m[p+k]; if((v&15)===9)n9++; if(v>>4===9)n9++}
      for(let y=0;y<8;y++){ const Y=y0+y; if(Y<0||Y>=H)continue;
        for(let x=0;x<8;x++){ const X=x0+x; if(X<0||X>=W)continue;
          const v=m[p+y*4+(x>>1)], c=x&1?v>>4:v&15; if(chave&&c===15)continue;
          const o=Y*W+X; base[o*4+ch]=ch===1&&n9>1&&(c===9||c===5)?c+16:c; if(f&1&&!longe)solido[o]=1;
        } } } }
}
function sprite(m,id,x0,y0,vira){
  const p=0x4000+id*32;
  for(let y=0;y<8;y++){ const Y=y0+y; if(Y<0||Y>=H)continue;
    for(let x=0;x<8;x++){ const k=vira?7-x:x, v=m[p+y*4+(k>>1)], c=k&1?v>>4:v&15, X=x0+x; if(c===15||X<0||X>=W)continue;
      base[(Y*W+X)*4+canal]=claro&&c>0?5:(brilho||c===9)?c+16:c } }
}
const ACENTO={'{':'\u0301','~':'\u0303','^':'\u0302','}':'\u0327'};
function acentos(s){ let r='',m=''; for(const k of s){ if(ACENTO[k])m=ACENTO[k]; else{r+=k+m;m=''} } return r.normalize('NFC') }

const CHEFES=['ESCAVADEIRA K-9','DRAGA S-1','CADINHO F-2','TURBINA V-3','TECELÃ E-4'];
function monta(m){ // m: memoria do TIC-80
  const s16=a=>{const v=m[a]|m[a+1]<<8;return v>32767?v-65536:v}, fim=m[12]|m[13]<<8;
  for(let i=0;i<base.length;i+=4){base[i]=0;base[i+1]=base[i+2]=base[i+3]=255} solido.fill(0); textos=[]; claro=false;
  let a=448,tri=null;
  while(a<fim){
    const b=m[a],k=b&15,c=m[a+1]; brilho=b>>4&1; canal=b>>5&1?1:3; heroi=b>>6&1?32:0; a+=2; const v=i=>s16(a+i*2);
    switch(k){
      case 1: mapa(m,m[a],m[a+1],m[a+2],m[a+3],v(2),v(3),c); a+=8; break;
      case 2: sprite(m,v(0),v(1),v(2),c&1); a+=6; break;
      case 3: px(v(0),v(1),c); a+=4; break;
      case 4: lin(v(0),v(1),v(2),v(3),c); a+=8; break;
      case 5: ret(v(0),v(1),v(2),v(3),c); a+=8; break;
      case 6: {const x=v(0),y=v(1),w=v(2),h=v(3); ret(x,y,w,1,c);ret(x,y+h-1,w,1,c);ret(x,y,1,h,c);ret(x+w-1,y,1,h,c); a+=8; break}
      case 7: circulo(v(0),v(1),v(2),c); a+=6; break;
      case 8: circulo(v(0),v(1),v(2),c,true); a+=6; break;
      case 9: tri=[v(0),v(1),v(2),v(3)]; a+=8; break;
      case 10: trian([...tri,v(0),v(1)],c); a+=4; break;
      case 11: claro=!!c; a+=2; break;
      case 12: case 13: case 14: {const n=v(3); let s=''; for(let i=0;i<n;i++)s+=String.fromCharCode(m[a+8+i]); textos.push([k,acentos(s),v(0),v(1),c,v(2)]); a+=8+n; break}
      case 15: {const x=v(0),y=v(1); a+=4; for(let i=0;i<c;i++){const d=m[a++]; px(x+i,y+(d>>4)-8,d&15)} break}
      default: a=fim;
    }
  }
  const e=est={modo:m[16],vida:m[17],arma:m[18],energia:m[19],vidas:m[20],pontos:m[21]|m[22]<<8|m[23]<<16,chefe:m[24],nome:CHEFES[m[50]]||'',setor:m[25],troca:m[26],vivo:m[27],vira:m[28],fx:s16(32),fy:s16(34),x:s16(36),n:Math.min(32,m[14])};
  // a camera e o heroi andam em fracoes; aqui viram fracoes do ponto da tela final, para nada tremer
  const z=NIVEIS[Q]||4, ar=v=>Math.round(v*z)/z, f8=a=>s16(a)/256, cx=f8(38), cy=f8(40), hx=f8(42), hy=f8(44);
  e.cx=ar(cx); e.cy=ar(cy); e.hx=e.cx+ar(hx-cx); e.hy=e.cy+ar(hy-cy); e.bx=ar(f8(46))-e.cx; e.by=ar(f8(48))-e.cy; if(e.vivo){e.fx+=e.hx;e.fy+=e.hy}
  for(let i=0;i<e.n;i++){ const p=64+i*12; luzA.set([s16(p)+.5,s16(p+2)+.5,m[p+4]?20:34,m[p+5]],i*4);
    const f=m[p+9]/100; luzB.set([m[p+6]/255*f,m[p+7]/255*f,m[p+8]/255*f,m[p+4]],i*4) }
  for(let i=0;i<48;i++)cores[i]=m[0x3FC0+i]/255;
  const b=v=>v>127?v-256:v; e.dx=b(m[0x3FF9]); e.dy=b(m[0x3FFA]);
  // feixe do capacete: um leque de raios que param na primeira parede
  if(e.vivo){ const g=e.vira?-1:1; for(let i=0;i<RAIOS;i++){ const t=.10+(i/(RAIOS-1)-.5)*.9, cx=Math.cos(t)*g, cy=Math.sin(t); let d=3;
    for(;d<230;d++){ const x=Math.floor(e.fx+4*g+cx*d), y=Math.floor(e.fy+cy*d); if(x<-8||x>W+8||y<0||y>=H)break; if(x>=0&&x<W&&solido[y*W+x])break } raios[i]=d } }
}

// ------------------------------------------------ programas da placa de video
// O que pesa em celular e o numero de pontos calculados. Por isso a luz e somada em 240x136 (cor + direcao media),
// o relevo e o brilho em 480x272, e so a cena final roda em resolucao alta, com uma conta por ponto.
const VS='#version 300 es\nuniform vec2 tr;uniform float vira;out vec2 uv;void main(){vec2 p=vec2(gl_VertexID==1?3.:-1.,gl_VertexID==2?3.:-1.);uv=p*.5+.5;if(vira>.5)uv.y=1.-uv.y;uv-=tr;gl_Position=vec4(p,0,1);}';
const CAB='#version 300 es\nprecision highp float;precision highp int;precision highp sampler2D;in vec2 uv;layout(location=0) out vec4 o;\n';
const FS={
// alisa os degraus dos pixels, dobrando o tamanho (EPX), nas quatro camadas de uma vez
dobra:`uniform sampler2D t;
vec4 f(ivec2 p){return texelFetch(t,clamp(p,ivec2(0),textureSize(t,0)-1),0);}
void main(){ivec2 q=ivec2(gl_FragCoord.xy),p=q>>1;vec4 C=f(p),U=f(p+ivec2(0,-1)),D=f(p+ivec2(0,1)),L=f(p+ivec2(-1,0)),R=f(p+ivec2(1,0));
vec4 ok=vec4(notEqual(U,D))*vec4(notEqual(L,R));vec4 A=(q.y&1)==0?U:D,B=(q.x&1)==0?L:R;o=mix(C,B,ok*vec4(equal(A,B)));}`,
// altura de cada camada: juntas pretas sao fundas, cor clara e alta. R guarda o corpo dos personagens
altura:`uniform sampler2D t;uniform vec3 pal[16];uniform float esc;
float h(float v,vec2 k){int i=int(v*255.+.5);if(i==255)return 0.;i&=15;if(i==0)return 0.;vec3 c=pal[i];return k.x+k.y*max(c.r,max(c.g,c.b));}
void main(){vec4 v=texelFetch(t,ivec2(gl_FragCoord.xy),0);o=vec4(v.a<.9?1.:0.,vec3(h(v.g,vec2(1.7,.9)),h(v.b,vec2(1.7,.9)),h(v.a,vec2(1.3,1.2)))*esc);}`,
// dois borroes em um: largo no corpo (R), curto nas alturas; cada leitura ja soma dois pontos vizinhos
borraAlt:`uniform sampler2D t;uniform vec2 d;void main(){vec4 c=texture(t,uv)*vec4(.1173,.3991,.3991,.3991);
c+=(texture(t,uv+d*1.2)+texture(t,uv-d*1.2))*vec4(0.,.3004,.3004,.3004);
c.r+=(texture(t,uv+d*1.47).r+texture(t,uv-d*1.47).r)*.2110+(texture(t,uv+d*3.43).r+texture(t,uv-d*3.43).r)*.1424+(texture(t,uv+d*5.4).r+texture(t,uv-d*5.4).r)*.0667+(texture(t,uv+d*7.4).r+texture(t,uv-d*7.4).r)*.0212;o=c;}`,
borra:`uniform sampler2D t;uniform vec2 d;uniform vec4 k,w;uniform float w0;void main(){vec3 c=texture(t,uv).rgb*w0;for(int i=0;i<4;i++)c+=(texture(t,uv+d*k[i]).rgb+texture(t,uv-d*k[i]).rgb)*w[i];o=vec4(c,1);}`,
copia:`uniform sampler2D t;void main(){o=texture(t,uv);}`,
emite:`uniform sampler2D t;uniform vec3 pal[16];
void main(){vec4 v=texelFetch(t,ivec2(gl_FragCoord.xy),0);int s=int(v.a*255.+.5),m=int(v.g*255.+.5),b=int(v.b*255.+.5);
o=vec4(s<255?((s&16)>0?pal[s&15]:vec3(0)):b<255?vec3(0):m>15&&m<255?pal[m&15]*vec3(1.,.9,.7):vec3(0),1);}`,
soma:`uniform sampler2D b1,b2,b3,b4;void main(){o=vec4((texture(b1,uv).rgb*.5+texture(b2,uv).rgb*.5+texture(b3,uv).rgb*.42+texture(b4,uv).rgb*.3)*.675,1);}`,
luz:`layout(location=1) out vec4 dir;uniform sampler2D t;uniform vec4 la[32],lb[32];uniform int n;uniform float ras[${RAIOS}];uniform vec4 fei;
void main(){vec2 P=gl_FragCoord.xy;vec4 v=texelFetch(t,ivec2(P),0);bool piso=v.b<.99&&v.a>.99;float z=v.a<.99?19.:v.b<.99?21.:v.g<.99?8.:1.;
 vec3 L=vec3(0),Q=vec3(0);float W=1e-4;
 for(int i=0;i<n;i++){vec3 D=vec3(la[i].xy-P,max(la[i].z-z*.6,5.));float d2=dot(D.xy,D.xy),r=la[i].w,at=pow(1.+d2/(r*r)*2.2,-1.6);
  if(lb[i].w<.5){float b=max(-D.y,0.),k=D.x/(20.+.55*b);at*=(.12+.88*smoothstep(-3.,3.,-D.y))*exp(-k*k);}
  vec3 c=lb[i].rgb*at;float w=c.r+c.g+c.b;L+=c;W+=w;Q+=normalize(D)*w;}
 float nev=0.;
 if(fei.w>.5){vec2 q=P-fei.xy;q.x*=fei.z;float r=length(q),t=atan(q.y,q.x)-.10;
  if(q.x>0.&&abs(t)<.449){float u=(t/.9+.5)*${RAIOS-1}.;int i=int(u);float lim=mix(ras[i],ras[min(i+1,${RAIOS-1})],fract(u));
   float fo=exp(-t*t/.035)+.22*exp(-t*t/.0035);vec3 c=vec3(.80,.93,1.)*(2.72*fo*(1.-smoothstep(lim+3.,lim+11.,r))*smoothstep(1.,9.,r)/(1.+r*r/9000.));
   float w=c.r+c.g+c.b;L+=c;W+=w;Q+=normalize(vec3(-q.x*fei.z*.55,-q.y,24.))*w;
   nev=fo*(1.-smoothstep(lim-2.,lim+2.,r))*smoothstep(1.,7.,r)/(1.+r*r/3200.)*(piso?.3:1.);}}
 o=vec4(L*.2,nev);dir=vec4(Q/W*.5+.5,1);}`,
cena:`uniform sampler2D t,alt,lz,dr,bl;uniform vec3 pal[16];uniform float esc,escuro;uniform vec2 fun,hdes;uniform vec4 hcx;
const vec3 Ld=vec3(-.519,-.619,.589),Hd=vec3(-.2911,-.3472,.8914);
vec3 c0,c1,c2,c3,em;float m1,m2,m3,me;
void soma(vec4 v){ivec4 i=ivec4(v*255.+.5);if(i.g<255){c1+=pal[i.g&15];m1++;}if(i.b<255){c2+=pal[i.b&15];m2++;}if(i.a<255){c3+=pal[i.a&15];m3++;}
 int e=i.a<255?i.a:i.b<255?0:i.g<255?i.g:0;if((e&16)>0){me++;em+=pal[e&15];}}
// f: tudo menos o heroi (marca 32); g: so o heroi, que tem o seu proprio deslize
vec4 f(ivec2 p,ivec2 M){vec4 v=texelFetch(t,clamp(p,ivec2(0),M),0);if(v.a>.12)v.a=1.;return v;}
float g(ivec2 p,ivec2 M){float a=texelFetch(t,clamp(p,ivec2(0),M),0).a;return a>.12?a:1.;}
void main(){
 c0=c1=c2=c3=em=vec3(0);m1=m2=m3=me=0.;
 // o ultimo alisamento e feito aqui mesmo: os quatro filhos do ponto, ja somados
 ivec2 M=textureSize(t,0)-1,p=ivec2(floor(uv*vec2(M+1)));vec4 C=f(p,M),U=f(p+ivec2(0,-1),M),D=f(p+ivec2(0,1),M),E=f(p+ivec2(-1,0),M),R=f(p+ivec2(1,0),M);
 vec2 uh=uv-hdes,ua=uv;vec2 hq=abs(uh-hcx.xy);bool cx=hq.x<hcx.z&&hq.y<hcx.w;
 vec4 h=vec4(1);if(cx){ivec2 q=ivec2(floor(uh*vec2(M+1)));float c=g(q,M),u=g(q+ivec2(0,-1),M),d=g(q+ivec2(0,1),M),l=g(q+ivec2(-1,0),M),r=g(q+ivec2(1,0),M);
  h=vec4(c);if(u!=d&&l!=r)h=vec4(u==l?l:c,u==r?r:c,d==l?l:c,d==r?r:c);if(min(min(h.x,h.y),min(h.z,h.w))<.9)ua=uh;else cx=false;}
 if(!cx&&U==C&&D==C&&E==C&&R==C){soma(C);c1*=4.;c2*=4.;c3*=4.;em*=4.;m1*=4.;m2*=4.;m3*=4.;me*=4.;}
 else{vec4 ok=vec4(notEqual(U,D))*vec4(notEqual(E,R)),k0=mix(C,E,ok*vec4(equal(U,E))),k1=mix(C,R,ok*vec4(equal(U,R))),k2=mix(C,E,ok*vec4(equal(D,E))),k3=mix(C,R,ok*vec4(equal(D,R)));
  if(h.x<.9)k0.a=h.x;if(h.y<.9)k1.a=h.y;if(h.z<.9)k2.a=h.z;if(h.w<.9)k3.a=h.w;soma(k0);soma(k1);soma(k2);soma(k3);}
 if(m1+m2+m3<12.)c0=pal[int(texelFetch(t,clamp(ivec2(floor((uv+fun)*vec2(M+1))),ivec2(0),M),0).r*255.+.5)&15]; // o fundo tambem anda no passo dele
 float a1=m1*.25,a2=m2*.25,a3=m3*.25,ek=me*.25;
 vec3 col=mix(mix(mix(c0,c1/max(m1,1.),a1),c2/max(m2,1.),a2),c3/max(m3,1.),a3);
 vec2 d=vec2(.4/240.,.4/136.);vec4 x0=texture(alt,ua-vec2(d.x,0)),x1=texture(alt,ua+vec2(d.x,0)),y0=texture(alt,ua-vec2(0,d.y)),y1=texture(alt,ua+vec2(0,d.y));
 vec4 pr=vec4(0,vec3(1.25/esc)),gx=(x1-x0)*pr,gy=(y1-y0)*pr;
 vec2 gc=vec2(smoothstep(.42,1.,x1.r)-smoothstep(.42,1.,x0.r),smoothstep(.42,1.,y1.r)-smoothstep(.42,1.,y0.r))*4.5;
 vec3 N=normalize(vec3(-mix(mix(vec2(gx.g,gy.g)*.8*a1,vec2(gx.b,gy.b)*.8,a2),(vec2(gx.a,gy.a)+gc)*.62,a3),1.));
 float sp=mix(mix(mix(.05,.3,a1),.28,a2),.75,a3),gan=mix(mix(1.25,.98,a2),.86,a3),amb=mix(.42,.085,escuro),key=mix(.95,.13,escuro),bo=1.+(1.9*a3+.45*a2*(1.-a3))*escuro; // personagens e piso nunca somem no escuro
 vec4 lu=texture(lz,uv);vec3 lc=lu.rgb*5.,dm=texture(dr,uv).xyz*2.-1.;float k=length(dm);
 vec3 L=(amb*(.82-.28*N.y)+key*max(dot(N,Ld),0.)*1.698*vec3(.93,1.,1.06))*bo*vec3(.9,1.,.97)+lc*max(dot(N,dm),0.)*1.25;
 float s1=max(dot(N,Hd),0.),s2=max(dot(N,normalize(dm/max(k,.01)+vec3(0,0,1))),0.);
 vec3 S=vec3(pow(s1,38.)*key*.55)+lc*pow(s2,30.)*k*k*.7;
 vec3 q=col*L*gan+S*sp*.5*(.3+max(col.r,max(col.g,col.b)));
 q=mix(q,em/max(me,1.)*1.35,ek)+lu.a*vec3(.161,.208,.247)+texture(bl,uv).rgb*2.;
 q=mix(q,.7+.3*tanh((q-.7)/.3),step(.7,q));o=vec4(pow(max(q,0.),vec3(.94)),1);}`};

function programa(nome){
  const p=gl.createProgram();
  for(const [t,s] of [[gl.VERTEX_SHADER,VS],[gl.FRAGMENT_SHADER,CAB+FS[nome]]]){ const h=gl.createShader(t); gl.shaderSource(h,s); gl.compileShader(h);
    if(!gl.getShaderParameter(h,gl.COMPILE_STATUS)&&!gl.isContextLost())throw Error(nome+': '+gl.getShaderInfoLog(h)); gl.attachShader(p,h) }
  gl.linkProgram(p); if(!gl.getProgramParameter(p,gl.LINK_STATUS)&&!gl.isContextLost())throw Error(nome+': '+gl.getProgramInfoLog(p));
  const u={}; for(let i=0,n=gl.getProgramParameter(p,gl.ACTIVE_UNIFORMS);i<n;i++){const k=gl.getActiveUniform(p,i).name.replace('[0]','');u[k]=gl.getUniformLocation(p,k)} return {p,u};
}
function tela(w,h,liso,fino){ // textura onde se pode desenhar
  w=Math.round(w);h=Math.round(h);
  const t=gl.createTexture(),f=gl.createFramebuffer(); gl.bindTexture(gl.TEXTURE_2D,t);
  fino&&meio?gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA16F,w,h,0,gl.RGBA,gl.HALF_FLOAT,null):gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA8,w,h,0,gl.RGBA,gl.UNSIGNED_BYTE,null);
  for(const k of [gl.TEXTURE_MIN_FILTER,gl.TEXTURE_MAG_FILTER])gl.texParameteri(gl.TEXTURE_2D,k,liso?gl.LINEAR:gl.NEAREST);
  for(const k of [gl.TEXTURE_WRAP_S,gl.TEXTURE_WRAP_T])gl.texParameteri(gl.TEXTURE_2D,k,gl.CLAMP_TO_EDGE);
  gl.bindFramebuffer(gl.FRAMEBUFFER,f); gl.framebufferTexture2D(gl.FRAMEBUFFER,gl.COLOR_ATTACHMENT0,gl.TEXTURE_2D,t,0); return {t,f,w,h};
}
function dupla(w,h){ // dois resultados no mesmo passo: cor e direcao da luz
  const a=tela(w,h,1,1),b=tela(w,h,1,1); gl.bindFramebuffer(gl.FRAMEBUFFER,a.f); gl.framebufferTexture2D(gl.FRAMEBUFFER,gl.COLOR_ATTACHMENT1,gl.TEXTURE_2D,b.t,0); gl.drawBuffers([gl.COLOR_ATTACHMENT0,gl.COLOR_ATTACHMENT1]); a.dir=b; return a;
}
function passo(nome,para,tex,uni){
  const {p,u}=prog[nome]; gl.useProgram(p); gl.bindFramebuffer(gl.FRAMEBUFFER,para?para.f:null); gl.viewport(0,0,para?para.w:gl.canvas.width,para?para.h:gl.canvas.height);
  let i=0; for(const k in tex){ gl.activeTexture(gl.TEXTURE0+i); gl.bindTexture(gl.TEXTURE_2D,tex[k].t); gl.uniform1i(u[k],i++) }
  if(!para){gl.uniform1f(u.vira,1);gl.uniform2f(u.tr,(est.dx-est.cx)/W,(est.dy-est.cy)/H)} else gl.invalidateFramebuffer(gl.FRAMEBUFFER,para.dir?DUPLO:SIMPLES);
  if(u.pal)gl.uniform3fv(u.pal,cores); if(uni)uni(u); gl.drawArrays(gl.TRIANGLES,0,3);
}
const SIMPLES=[0x8CE0],DUPLO=[0x8CE0,0x8CE1];
// pesos do borrao: cada leitura cai entre dois pontos e vale pelos dois
const pesos={}; function gauss(s){ if(pesos[s])return pesos[s]; const g=i=>Math.exp(-.5*i*i/(s*s)),k=[],w=[];let n=1; for(let i=1;i<9;i+=2){const a=g(i),b=g(i+1);k.push((a*i+b*(i+1))/(a+b));w.push(a+b);n+=2*(a+b)} return pesos[s]={k,w:w.map(x=>x/n),w0:1/n} }
function borra(de,aux,para,s){ const g=gauss(s),f=(x,y)=>u=>{gl.uniform2f(u.d,x,y);gl.uniform4fv(u.k,g.k);gl.uniform4fv(u.w,g.w);gl.uniform1f(u.w0,g.w0)}; passo('borra',aux,{t:de},f(1/aux.w,0)); passo('borra',para,{t:aux},f(0,1/para.h)) }

const NIVEIS=[4,3,2]; // pontos por pixel do jogo na cena final
function cria(){
  gl.disable(gl.BLEND); meio=!!(gl.getExtension('EXT_color_buffer_float')||gl.getExtension('EXT_color_buffer_half_float'));
  vao=gl.createVertexArray(); gl.bindVertexArray(vao); for(const k in FS)prog[k]=programa(k);
  const a=alvo={}; a.i1=tela(W,H); a.i2=tela(W*2,H*2); a.i4=tela(W*4,H*4); a.h1=tela(W*2,H*2,1,1); a.h2=tela(W*2,H*2,1,1); a.l=dupla(W,H); a.b=tela(W*2,H*2,1);
  [['e',2],['f',1],['g',.5],['k',.25]].forEach(([k,s])=>{for(let i=0;i<3;i++)a[k+i]=tela(W*s,H*s,1)});
}
function qualidade(q){ Q=Math.max(0,Math.min(NIVEIS.length-1,q)); gl.canvas.width=W*NIVEIS[Q]; gl.canvas.height=H*NIVEIS[Q] }

function pinta(){
  const a=alvo,esc=meio?1:.25,joga=est.modo===3||est.modo===4;
  gl.bindTexture(gl.TEXTURE_2D,a.i1.t); gl.texSubImage2D(gl.TEXTURE_2D,0,0,0,W,H,gl.RGBA,gl.UNSIGNED_BYTE,base);
  passo('dobra',a.i2,{t:a.i1}); if(NIVEIS[Q]>2)passo('dobra',a.i4,{t:a.i2});
  passo('altura',a.h2,{t:a.i2},u=>gl.uniform1f(u.esc,esc)); passo('borraAlt',a.h1,{t:a.h2},u=>gl.uniform2f(u.d,1/(W*2),0)); passo('borraAlt',a.h2,{t:a.h1},u=>gl.uniform2f(u.d,0,1/(H*2)));
  passo('luz',a.l,{t:a.i1},u=>{ gl.uniform1i(u.n,joga?est.n:0); gl.uniform4fv(u.la,luzA); gl.uniform4fv(u.lb,luzB); gl.uniform1fv(u.ras,raios); gl.uniform4f(u.fei,est.fx+(est.vira?-4:4)+.5,est.fy+.5,est.vira?-1:1,est.vivo) });
  passo('emite',a.e0,{t:a.i2}); borra(a.e0,a.e1,a.e2,2.2); passo('copia',a.f0,{t:a.e0}); borra(a.f0,a.f1,a.f2,3.2);
  passo('copia',a.g0,{t:a.f0}); borra(a.g0,a.g1,a.g2,4); passo('copia',a.k0,{t:a.g0}); borra(a.k0,a.k1,a.k2,5); passo('soma',a.b,{b1:a.e2,b2:a.f2,b3:a.g2,b4:a.k2});
  passo('cena',null,{t:NIVEIS[Q]>2?a.i4:a.i2,alt:a.h2,lz:a.l,dr:a.l.dir,bl:a.b},u=>{ gl.uniform1f(u.esc,esc); gl.uniform1f(u.escuro,joga?1:0);
    gl.uniform2f(u.fun,est.bx/W,est.by/H); gl.uniform2f(u.hdes,est.hx/W,est.hy/H); gl.uniform4f(u.hcx,(est.fx-est.hx)/W,(est.fy-est.hy+10)/H,est.vivo?36/W:-1,26/H) });
}

// ------------------------------------------------ placar e textos, em letra lisa
const cor=(i,a=1)=>`rgba(${[0,1,2].map(k=>Math.round(cores[i*3+k]*255))},${a})`;
const fonte=u=>`400 ${u}px Geo,"sans-serif-condensed",sans-serif`;
const TIRA=18; // altura da tira do placar, em pontos do jogo
// Os algarismos da Geo sao baixos e o 1 parece um 7: aqui eles crescem ate a altura das maiusculas e o 1 ganha um pe.
// Com pinta=false so mede. O contorno fino da mesma cor engrossa o traco, para ler em tela de celular.
let degrade=null; // titulos: de cima para baixo
function letras(s,x,y,t,esp,pinta){
  const x0=x, n=t*1.26; ctx.textAlign='left'; ctx.textBaseline='alphabetic'; ctx.lineJoin='miter'; ctx.letterSpacing='0px';
  const poe=(k,u)=>{ if(pinta){ if(degrade){const g=ctx.createLinearGradient(0,-degrade[2],0,0);g.addColorStop(0,degrade[0]);g.addColorStop(1,degrade[1]);ctx.fillStyle=ctx.strokeStyle=g} ctx.fillText(k,0,0); ctx.lineWidth=u*.03; ctx.strokeText(k,0,0) } };
  for(const k of s.match(/\d|\D/g)||[]){ const num=k>='0'&&k<='9', u=num?n*1.27:n, f=num?.8:1; ctx.font=fonte(u);
    if(pinta){ ctx.save(); ctx.translate(x,y); ctx.scale(f,1); poe(k,u); if(k==='1'){ctx.fillRect(u*.15,-u*.085,u*.32,u*.1)} ctx.restore() }
    x+=ctx.measureText(k).width*f+esp }
  return x-x0-esp;
}
function escreve(s,x,y,t,c,al='left',esp=0){ if(al!=='left'){const l=letras(s,0,0,t,esp,false); x-=al==='center'?l/2:l}
  for(const [d,k] of [[.5,'rgba(0,0,0,.85)'],[0,c]]){ ctx.fillStyle=ctx.strokeStyle=k; letras(s,x+d,y+d*1.2,t,esp,true) } }
function faixa(x,y,w,h){ ctx.beginPath(); ctx.moveTo(x,y);ctx.lineTo(x+w,y);ctx.lineTo(x+w-4,y+h);ctx.lineTo(x,y+h);ctx.closePath(); ctx.fillStyle='rgba(6,9,13,.75)'; ctx.fill(); ctx.strokeStyle=cor(12,.55); ctx.lineWidth=.35; ctx.stroke() }
// O placar fica numa tira pequena no alto e so redesenha o pedaco que mudou: atirar gasta energia a toda hora.
// A folha dos textos cobre a tela toda; sem texto ela some, e a placa de video nao precisa mistura-la.
function pedaco(i,sinal,x,w,f){
  if(barraAntes[i]===sinal)return; barraAntes[i]=sinal; const t=ctx; ctx=cb; ctx.save(); ctx.setTransform(barra.width/W,0,0,barra.width/W,0,0);
  ctx.beginPath(); ctx.rect(x,0,w,TIRA); ctx.clip(); ctx.clearRect(x,0,w,TIRA); f(); ctx.restore(); ctx=t;
}
function mostra(el,sim){ const v=sim?'block':'none'; if(el.style.display!==v)el.style.display=v }
function interfaceHD(){
  const e=est, joga=e.modo===3||e.modo===4, pisca=joga&&e.vida<3&&(quadro%20<10), pal=cores[15]+cores[36]+cores[27];
  mostra(barra,joga);
  if(joga){
    pedaco(0,`${e.vida},${pisca},${pal}`,0,69,()=>{ faixa(4,3,64,9); escreve('VIDA',7,9.3,5,'#bec4cc');
      for(let i=0;i<8;i++){ const x=21+i*5.3; ctx.beginPath(); ctx.moveTo(x+1,4.8);ctx.lineTo(x+5,4.8);ctx.lineTo(x+4,10.2);ctx.lineTo(x,10.2);ctx.closePath(); ctx.fillStyle=i<e.vida?(pisca?'#7c1a20':'#d63e2e'):'#1e222c'; ctx.fill(); if(i<e.vida){ctx.fillStyle='#ff965a';ctx.fillRect(x+1,4.8,4,.9)} } });
    pedaco(1,`${e.arma},${e.energia},${e.troca},${pal}`,69,65,()=>{ faixa(70,3,62,9); escreve(['PULSO','DISPERSOR','PERFURANTE'][e.arma-1]||'',73,9.3,5,e.troca?'#fff':'#7cb8e8'); ctx.fillStyle='#1e222c'; ctx.fillRect(104,6.2,22,2.6); ctx.fillStyle='#f8d870'; ctx.fillRect(104,6.2,22*e.energia/28,2.6) });
    pedaco(2,e.pontos+','+e.vidas,200,40,()=>{ escreve(String(e.pontos).padStart(6,'0'),235,9.3,6,'#f4f4f4','right'); escreve('x'+e.vidas+(e.vidas===1?' vida':' vidas'),235,15.6,4.4,'#aab0ba','right') });
  }
  const chefe=joga&&e.chefe<255; mostra(ui,chefe||textos.length>0); if(!chefe&&!textos.length)return;
  let v=ui.width+'|'+pal; if(chefe)v+='|'+e.chefe+e.nome; for(const t of textos)v+='|'+t;
  if(v===uiAntes)return; uiAntes=v; ctx.setTransform(1,0,0,1,0,0); ctx.clearRect(0,0,ui.width,ui.height); ctx.setTransform(ui.width/W,0,0,ui.height/H,0,0);
  if(chefe){ ctx.fillStyle='rgba(0,0,0,.75)'; ctx.fillRect(66,127,108,4); ctx.fillStyle='#d63e2e'; ctx.fillRect(66.6,127.6,106.8*e.chefe/200,2.8); escreve(e.nome,120,125.4,4.6,'#e6e6eb','center') }
  for(const [k,s,x,y,c,z] of textos){
    if(k===14){ const l=letras(s,0,0,6,0,false)+12; ctx.fillStyle='rgba(0,0,0,.75)'; ctx.fillRect(120-l/2,34,l,11); escreve(s,120,41.8,6,cor(9),'center') }
    else if(k===13){ const l=s.length*6*z, t=7.6*z, r=letras(s,0,0,t,0,false), f=Math.min(1.6,l*.97/r);
      ctx.save(); ctx.translate(x+(l-r*f)/2,y+5.6*z); ctx.scale(f,1); ctx.fillStyle=ctx.strokeStyle='rgba(0,0,0,.9)'; letras(s,z*.4,z*.5,t,0,true);
      degrade=[cor(c>>4),cor(c&15),5.4*z]; letras(s,0,0,t,0,true); degrade=null; ctx.restore() }
    else{ const l=s.length*6*z-z; if(z===1&&x>24&&Math.abs(x+l/2-120)<4)escreve(s,120,y+5.4,6.4,cor(c),'center',.35); else escreve(s,x,y+5.4,6.4*z,cor(c),'left',.35) }
  }
}

// ------------------------------------------------ ligacao com o motor
function memoria(){ return typeof HEAPU8!=='undefined'?HEAPU8:window.Module&&Module.HEAPU8 }
function acha(h){ // a memoria do TIC-80 fica em algum ponto da memoria do motor; a assinatura diz onde
  // o motor pode guardar uma copia antiga do jogo: se a imagem estava parada numa, passa para a seguinte
  const l=[]; for(let i=h.indexOf(0x53);i>=0&&i<h.length-0x18000;i=h.indexOf(0x53,i+1)){ let k=1; while(k<8&&h[i+k]===MAGIA[k])k++; if(k===8)l.push(i) }
  const r=l.find(i=>i>presa)??l[0]??-1; presa=-1; return r;
}
function desenha(m){ quadro=m[8]|m[9]<<8|m[10]<<16; monta(m); pinta(); interfaceHD() }
// O motor mede o tempo por conta propria e, com qualquer variacao da tela, anda 0 ou 2 passos em vez de 1: e isso que
// se ve como quadro pulado. Aqui a tela marca o compasso e o motor recebe um relogio que anda sempre 1/60 s.
const PASSO=1000/60, CURTO=16, agoraReal=performance.now.bind(performance), pedeTela=window.requestAnimationFrame.bind(window);
let presa=-1, pausado=false, start=false, fila=[], relogio=0, dentro=false, sobra=0, ultima=0;
let desenhados=0,desde=0,lento=0,parado=0,pulos=0,cansaco=0;
const gasto={jogo:[0,0,0],tela:[0,0,0]}; // soma, maior e vezes, em ms: mostra no registro o que pesa
function conta(g,t){ t=agoraReal()-t; g[0]+=t; if(t>g[1])g[1]=t; g[2]++ }
const media=g=>(g[0]/Math.max(1,g[2])).toFixed(0)+'/'+g[1].toFixed(0), zera=()=>{for(const k in gasto)gasto[k].fill(0)};
function chama(ms){ const f=fila; fila=[]; relogio+=ms; dentro=true; try{for(const g of f)g(relogio)}finally{dentro=false} }
const lido=()=>{ const h=memoria(); return ram<0||!h?-1:h[ram+8]|h[ram+9]<<8|h[ram+10]<<16 };
function umPasso(){ // um passo do jogo, nem mais nem menos: o relogio anda um pouco menos que 1/60 s e completa se faltar
  const q=lido(); chama(CURTO); if(q>=0)for(let i=0;i<6&&lido()===q;i++)chama(1);
}
// Pausa propria: o menu do motor ficaria invisivel atras da cena. O Start do controle nunca chega ao motor.
const controles=navigator.getGamepads?navigator.getGamepads.bind(navigator):()=>[], MENU=[8,9,16];
function semMenu(){ return Array.from(controles(),c=>c&&{id:c.id,index:c.index,connected:c.connected,timestamp:c.timestamp,mapping:c.mapping,axes:c.axes,
  buttons:c.buttons.map((b,i)=>MENU.includes(i)?{pressed:false,touched:false,value:0}:b)}) }
function pausa(v){ if(v===pausado)return; pausado=v; sobra=desde=0; dispatchEvent(new CustomEvent('pausa',{detail:v})) }
function vePausa(){ let b=false; for(const c of controles())if(c&&c.buttons[9]&&c.buttons[9].pressed)b=true; if(b&&!start)pausa(!pausado); start=b }
function compasso(t){
  pedeTela(compasso); let d=ultima?t-ultima:PASSO; ultima=t; vePausa(); if(d<=0||pausado)return;
  if(d>1500){d=PASSO;sobra=0;desde=0}                                 // voltou de uma pausa
  const n=Math.round(d/(PASSO/2)); if(n&&Math.abs(d-n*PASSO/2)<1.6)d=n*PASSO/2; // 60 e 120 Hz: encaixa certinho
  sobra=Math.min(sobra+d,PASSO*4); let k=0; while(sobra>=PASSO-.01&&k<3){sobra-=PASSO;const a=agoraReal();umPasso();conta(gasto.jogo,a);k++}
  if(!k)return; pulos+=k-1; volta(t);
}
function liga(){
  relogio=agoraReal(); performance.now=()=>dentro?relogio:agoraReal();
  window.requestAnimationFrame=f=>{fila.push(f);return fila.length}; navigator.getGamepads=semMenu; pedeTela(compasso);
}
function volta(agora){
  if(gl.isContextLost())return; const h=memoria(); if(!h)return;
  if(ram<0||h[ram]!==0x53||h[ram+4]!==0xA7){ if(++procura%15)return; ram=acha(h); if(ram<0)return }
  const m=h.subarray(ram,ram+0x18000), q=m[8]|m[9]<<8|m[10]<<16;
  if(q===quadro){ if(++parado>90){parado=0;presa=ram;ram=-1} return } parado=0; const antes=agoraReal(); desenha(m); conta(gasto.tela,antes);
  // conta os quadros mostrados a cada segundo e meio; se faltam muitos, baixa a resolucao da cena
  if(!desde){desde=agora;desenhados=pulos=0;zera();return} desenhados++; const d=agora-desde; if(d<1500)return;
  const qps=desenhados*1000/d, pl=pulos; desde=agora; desenhados=pulos=0;
  if(qps<54){ if(++lento>1||qps<30){ lento=0; if(Q<NIVEIS.length-1)qualidade(Q+1) } } else lento=0;
  // quase 60, mas pulando sempre: troca um pouco de nitidez por folga, uma vez so
  cansaco=pl?cansaco+1:Math.max(0,cansaco-1); if(cansaco>4&&Q===0){cansaco=0;qualidade(1)}
  console.log(`HD qps=${Math.round(qps)} pulos=${pl} nivel=${NIVEIS.length-Q} setor=${est.setor} x=${est.x} vida=${est.vida} jogo=${media(gasto.jogo)} tela=${media(gasto.tela)}`); zera(); // o teste do APK le esta linha
}
// O motor continua achando que desenha, mas nada chega a placa de video: a imagem dele nunca aparece.
function cala(tela){ const abre=tela.getContext.bind(tela); tela.getContext=(...a)=>{ const g=abre(...a), nada=()=>{};
  if(g)for(const k of ['clear','clearBufferfv','clearBufferfi','clearBufferiv','clearBufferuiv','drawArrays','drawElements','drawArraysInstanced','drawElementsInstanced','texSubImage2D','blitFramebuffer'])g[k]=nada; return g } }
function tamanho(){ const r=gl.canvas.getBoundingClientRect(), d=Math.min(devicePixelRatio||1,1440/Math.max(1,r.width)), w=Math.max(1,Math.round(r.width*d));
  ui.width=w; ui.height=Math.max(1,Math.round(r.height*d)); barra.width=w; barra.height=Math.max(1,Math.round(w*TIRA/W));
  barra.style.cssText+=`;left:${r.left}px;top:${r.top}px;width:${r.width}px;height:${r.width*TIRA/W}px`; uiAntes=''; barraAntes=[] }
function inicia(cena,textosEl){
  barra=document.createElement('canvas'); barra.style.cssText='position:fixed;pointer-events:none;display:none'; textosEl.after(barra); cb=barra.getContext('2d');
  gl=cena.getContext('webgl2',{alpha:false,antialias:false,depth:false,powerPreference:'high-performance'}); if(!gl)return false;
  ui=textosEl; ctx=ui.getContext('2d'); cria(); qualidade(0); tamanho(); addEventListener('resize',tamanho);
  if(document.fonts)document.fonts.load('20px Geo').then(()=>{uiAntes='';barraAntes=[]},()=>{}); // redesenha os textos quando a letra chega
  cena.addEventListener('webglcontextlost',e=>e.preventDefault()); cena.addEventListener('webglcontextrestored',()=>{alvo={};cria();qualidade(Q)});
  return true;
}
return {inicia,liga,cala,desenha,qualidade,pausa,get pausado(){return pausado},get estado(){return est},get nivel(){return Q},get quadro(){return quadro}};
})();
