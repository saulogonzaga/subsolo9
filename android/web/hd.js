'use strict';
/* Desenhista HD. O cartucho HD anota os comandos de desenho na memoria de video do TIC-80; este arquivo
   le a lista a cada quadro, monta as camadas em 240x136 e deixa o resto com a placa de video:
   contorno liso, relevo (normal mapping), luzes das lampadas e das armas, feixe do capacete e brilho (bloom). */
const HD=(()=>{
const W=240,H=136,MAGIA=[0x53,0x39,0x48,0x44,0xA7,0x5C,0xE3,0x1B];
const base=new Uint8Array(W*H*4), solido=new Uint8Array(W*H), RAIOS=48;
const luzA=new Float32Array(32*4), luzB=new Float32Array(32*4), raios=new Float32Array(RAIOS), cores=new Float32Array(48);
let gl,ui,ctx,prog={},alvo={},vao,Q,meio,quadro=-1,ram=-1,procura=0,uiAntes='',est={},textos=[];

// ------------------------------------------------ camadas em 240x136: R fundo, G parede, B piso, A personagens
let brilho=0,canal=3,claro=false;
function px(x,y,c){ if(x>=0&&y>=0&&x<W&&y<H)base[(y*W+x)*4+canal]=claro&&c>0?5:c+((brilho&&(c===4||c===5||c>=7&&c<=9))?16:0) }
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

function monta(m){ // m: memoria do TIC-80
  const s16=a=>{const v=m[a]|m[a+1]<<8;return v>32767?v-65536:v}, fim=m[12]|m[13]<<8;
  for(let i=0;i<base.length;i+=4){base[i]=0;base[i+1]=base[i+2]=base[i+3]=255} solido.fill(0); textos=[]; claro=false;
  let a=448,tri=null;
  while(a<fim){
    const b=m[a],k=b&15,c=m[a+1]; brilho=b>>4&1; canal=b>>5&1?1:3; a+=2; const v=i=>s16(a+i*2);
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
      default: a=fim;
    }
  }
  const e=est={modo:m[16],vida:m[17],arma:m[18],energia:m[19],vidas:m[20],pontos:m[21]|m[22]<<8|m[23]<<16,chefe:m[24],setor:m[25],troca:m[26],vivo:m[27],vira:m[28],fx:s16(32),fy:s16(34),n:Math.min(32,m[14])};
  for(let i=0;i<e.n;i++){ const p=64+i*12; luzA.set([s16(p)+.5,s16(p+2)+.5,m[p+4]?20:34,m[p+5]],i*4);
    const f=m[p+9]/100; luzB.set([m[p+6]/255*f,m[p+7]/255*f,m[p+8]/255*f,m[p+4]],i*4) }
  for(let i=0;i<48;i++)cores[i]=m[0x3FC0+i]/255;
  const b=v=>v>127?v-256:v; e.dx=b(m[0x3FF9]); e.dy=b(m[0x3FFA]);
  // feixe do capacete: um leque de raios que param na primeira parede
  if(e.vivo){ const g=e.vira?-1:1; for(let i=0;i<RAIOS;i++){ const t=.10+(i/(RAIOS-1)-.5)*.9, cx=Math.cos(t)*g, cy=Math.sin(t); let d=3;
    for(;d<230;d++){ const x=Math.floor(e.fx+4*g+cx*d), y=Math.floor(e.fy+cy*d); if(x<-8||x>W+8||y<0||y>=H)break; if(x>=0&&x<W&&solido[y*W+x])break } raios[i]=d } }
}

// ------------------------------------------------ programas da placa de video
const VS='#version 300 es\nout vec2 uv;void main(){vec2 p=vec2(gl_VertexID==1?3.:-1.,gl_VertexID==2?3.:-1.);uv=p*.5+.5;gl_Position=vec4(p,0,1);}';
const CAB='#version 300 es\nprecision highp float;precision highp int;precision highp sampler2D;in vec2 uv;out vec4 o;\n';
const FS={
// alisa os degraus dos pixels, dobrando o tamanho (EPX), nas quatro camadas de uma vez
dobra:`uniform sampler2D t;
vec4 f(ivec2 p){return texelFetch(t,clamp(p,ivec2(0),textureSize(t,0)-1),0);}
void main(){ivec2 q=ivec2(gl_FragCoord.xy),p=q>>1;vec4 C=f(p),U=f(p+ivec2(0,-1)),D=f(p+ivec2(0,1)),L=f(p+ivec2(-1,0)),R=f(p+ivec2(1,0));
vec4 ok=vec4(notEqual(U,D))*vec4(notEqual(L,R));vec4 A=(q.y&1)==0?U:D,B=(q.x&1)==0?L:R;o=mix(C,B,ok*vec4(equal(A,B)));}`,
// altura de cada camada: juntas pretas sao fundas, cor clara e alta
altura:`uniform sampler2D t;uniform vec3 pal[16];uniform float esc;
float h(float v,float s){int i=int(v*255.+.5);if(i==255)return 0.;i&=15;if(i==0)return 0.;vec3 c=pal[i];float l=max(c.r,max(c.g,c.b));return s>0.?1.3+1.2*l:1.7+.9*l;}
void main(){vec4 v=texelFetch(t,ivec2(gl_FragCoord.xy),0);o=vec4(h(v.r,0.),h(v.g,0.),h(v.b,0.),h(v.a,1.))*esc;}`,
corpo:`uniform sampler2D t;void main(){int i=int(texelFetch(t,ivec2(gl_FragCoord.xy),0).a*255.+.5);o=vec4(i<16?1.:0.);}`,
borra:`uniform sampler2D t;uniform vec2 d;uniform float s;void main(){vec4 c=vec4(0);float n=0.;int r=int(ceil(s*2.4));for(int i=-r;i<=r;i++){float w=exp(-.5*float(i*i)/(s*s));c+=texture(t,uv+d*float(i))*w;n+=w;}o=c/n;}`,
copia:`uniform sampler2D t;void main(){o=texture(t,uv);}`,
emite:`uniform sampler2D t;uniform vec3 pal[16];
vec3 e(ivec2 p){vec4 v=texelFetch(t,p,0);int s=int(v.a*255.+.5),m=int(v.g*255.+.5),b=int(v.b*255.+.5);if(s<255)return s>15?pal[s&15]:vec3(0);if(b<255)return vec3(0);return m>15&&m<255?pal[m&15]*vec3(1.,.9,.7):vec3(0);}
void main(){ivec2 p=ivec2(gl_FragCoord.xy)*2;o=vec4((e(p)+e(p+ivec2(1,0))+e(p+ivec2(0,1))+e(p+ivec2(1,1)))*.25,1);}`,
cena:`uniform sampler2D t,alt,crp;uniform vec3 pal[16];uniform vec4 la[32],lb[32];uniform int n;uniform float ras[${RAIOS}];uniform vec4 fei;uniform vec2 tam;uniform float esc,escuro;
const vec3 Ld=normalize(vec3(-.52,-.62,.59));
vec4 A(vec2 p){return texture(alt,p)/esc;}
void main(){
 vec2 P=vec2(uv.x*240.,uv.y*136.);
 vec3 c0=vec3(0),c1=vec3(0),c2=vec3(0),c3=vec3(0),em=vec3(0);float m1=0.,m2=0.,m3=0.,me=0.;
 for(int k=0;k<4;k++){vec2 j=(vec2(k&1,k>>1)-.5)*.5/tam;vec4 v=texture(t,uv+j)*255.;ivec4 i=ivec4(v+.5);
  c0+=pal[i.r&15];if(i.g<255){c1+=pal[i.g&15];m1++;}if(i.b<255){c2+=pal[i.b&15];m2++;}if(i.a<255){c3+=pal[i.a&15];m3++;}
  int e=i.a<255?i.a:i.b<255?0:i.g<255?i.g:0;if(e>15){me++;em+=pal[e&15];}}
 float a1=m1*.25,a2=m2*.25,a3=m3*.25,ek=me*.25;
 vec3 col=mix(mix(mix(c0*.25,c1/max(m1,1.),a1),c2/max(m2,1.),a2),c3/max(m3,1.),a3);
 vec2 d=vec2(.35/240.,.35/136.);vec4 gx=(A(uv+vec2(d.x,0))-A(uv-vec2(d.x,0)))/.7,gy=(A(uv+vec2(0,d.y))-A(uv-vec2(0,d.y)))/.7;
 vec2 dc=vec2(.7/240.,.7/136.);
 #define V(p) (3.6*smoothstep(.42,1.,texture(crp,p).r))
 vec2 gc=vec2(V(uv+vec2(dc.x,0))-V(uv-vec2(dc.x,0)),V(uv+vec2(0,dc.y))-V(uv-vec2(0,dc.y)))/1.4;
 #define NR(g,k) normalize(vec3(-(g)*(k),1.))
 vec3 N=mix(mix(mix(NR(vec2(gx.r,gy.r),.45),NR(vec2(gx.g,gy.g),.8),a1),NR(vec2(gx.b,gy.b),.8),a2),NR(vec2(gx.a,gy.a)+gc,.62),a3);N=normalize(N);
 float z=mix(mix(mix(1.,8.,a1),21.,a2),19.,a3),sp=mix(mix(mix(.05,.3,a1),.28,a2),.75,a3),gan=mix(mix(1.25,.98,a2),.86,a3);
 float amb=mix(.42,.085,escuro),key=mix(.95,.13,escuro),bo=1.+(1.9*a3+.45*a2*(1.-a3))*escuro; // personagens e piso nunca somem no escuro
 vec3 L=(amb*(.82-.28*N.y)+key*max(dot(N,Ld),0.)/Ld.z*vec3(.93,1.,1.06))*bo*vec3(.9,1.,.97);
 vec3 S=vec3(pow(max(dot(N,normalize(Ld+vec3(0,0,1))),0.),38.)*key*.55);
 for(int i=0;i<n;i++){vec3 D=vec3(la[i].xy-P,max(la[i].z-z*.6,5.));float d2=dot(D.xy,D.xy),r=la[i].w,at=1./pow(1.+d2/(r*r)*2.2,1.6);
  if(lb[i].w<.5){float b=max(-D.y,0.),k=D.x/(20.+.55*b);at*=(.12+.88*smoothstep(-3.,3.,-D.y))*exp(-k*k);}
  if(at<.004)continue;vec3 l=normalize(D);L+=lb[i].rgb*at*max(dot(N,l),0.)*1.25;S+=lb[i].rgb*at*pow(max(dot(N,normalize(l+vec3(0,0,1))),0.),30.)*.8;}
 // feixe do capacete
 float nev=0.;
 if(fei.w>.5){vec2 q=P-fei.xy;q.x*=fei.z;float r=length(q),t=atan(q.y,q.x)-.10;
  if(q.x>0.&&abs(t)<.449){float u=(t/.9+.5)*${RAIOS-1}.;int i=int(u);float lim=mix(ras[i],ras[min(i+1,${RAIOS-1})],fract(u));
   float fo=exp(-t*t/.035)+.22*exp(-t*t/.0035),vis=1.-smoothstep(lim+3.,lim+11.,r),at=fo*vis*smoothstep(1.,9.,r)/(1.+r*r/9000.);
   vec3 cb=vec3(.80,.93,1.),l=normalize(vec3(-q.x*fei.z*.55,-q.y,24.));L+=cb*at*3.4*max(dot(N,l),0.);S+=cb*at*pow(max(dot(N,normalize(l+vec3(0,0,1))),0.),24.)*1.1;
   nev=fo*(1.-smoothstep(lim-2.,lim+2.,r))*smoothstep(1.,7.,r)/(1.+r*r/3200.)*(1.-.7*a2);}}
 vec3 f=col*L*gan+S*sp*.5*(.3+max(col.r,max(col.g,col.b)));
 f=mix(f,em/max(me,1.)*1.35,ek)+nev*vec3(.62,.80,.95)*.26;o=vec4(f*.5,1);}`,
fim:`uniform sampler2D t,b1,b2,b3,b4;uniform vec2 tr;uniform float q;
void main(){vec2 p=vec2(uv.x,1.-uv.y)-tr;vec3 c=texture(t,p).rgb*2.+(texture(b1,p).rgb*.5+texture(b2,p).rgb*.5+texture(b3,p).rgb*.42+texture(b4,p).rgb*.3)*1.35;
c=mix(c,.7+.3*tanh((c-.7)/.3),step(.7,c));c=pow(max(c,0.),vec3(.94));c+=(fract(sin(dot(gl_FragCoord.xy,vec2(12.9898,78.233)))*43758.5453)-.5)/255.;o=vec4(c,1);}`};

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
function passo(nome,para,tex,uni){
  const {p,u}=prog[nome]; gl.useProgram(p); gl.bindFramebuffer(gl.FRAMEBUFFER,para?para.f:null); gl.viewport(0,0,para?para.w:gl.canvas.width,para?para.h:gl.canvas.height);
  let i=0; for(const k in tex){ gl.activeTexture(gl.TEXTURE0+i); gl.bindTexture(gl.TEXTURE_2D,tex[k].t); gl.uniform1i(u[k],i++) }
  if(u.pal)gl.uniform3fv(u.pal,cores); if(uni)uni(u); gl.drawArrays(gl.TRIANGLES,0,3);
}
function borra(de,aux,para,s){ passo('borra',aux,{t:de},u=>{gl.uniform2f(u.d,1/aux.w,0);gl.uniform1f(u.s,s)}); passo('borra',para,{t:aux},u=>{gl.uniform2f(u.d,0,1/para.h);gl.uniform1f(u.s,s)}) }

const NIVEIS=[5,4,3,2,1.5]; // pontos por pixel do jogo; os dois ultimos dispensam a camada de 1920
function cria(){
  gl.disable(gl.BLEND); meio=!!(gl.getExtension('EXT_color_buffer_float')||gl.getExtension('EXT_color_buffer_half_float'));
  vao=gl.createVertexArray(); gl.bindVertexArray(vao); for(const k in FS)prog[k]=programa(k);
  const a=alvo={}; a.i1=tela(W,H); a.i2=tela(W*2,H*2); a.i4=tela(W*4,H*4); a.i8=tela(W*8,H*8);
  a.h1=tela(W*4,H*4,1,1); a.h2=tela(W*4,H*4,1,1); a.c1=tela(W*2,H*2,1); a.c2=tela(W*2,H*2,1);
  [['e',2],['f',1],['g',.5],['k',.25]].forEach(([k,s])=>{a[k+0]=tela(W*s,H*s,1);a[k+1]=tela(W*s,H*s,1);a[k+2]=tela(W*s,H*s,1)}); qualidade(Q);
}
function qualidade(q){ Q=Math.max(0,Math.min(NIVEIS.length-1,q)); if(alvo.s){gl.deleteTexture(alvo.s.t);gl.deleteFramebuffer(alvo.s.f)} alvo.s=tela(W*NIVEIS[Q],H*NIVEIS[Q],1) }

function pinta(){
  const a=alvo,esc=meio?1:.25,joga=est.modo===3||est.modo===4;
  gl.bindTexture(gl.TEXTURE_2D,a.i1.t); gl.texSubImage2D(gl.TEXTURE_2D,0,0,0,W,H,gl.RGBA,gl.UNSIGNED_BYTE,base);
  passo('dobra',a.i2,{t:a.i1}); passo('dobra',a.i4,{t:a.i2}); const fina=NIVEIS[Q]>2; if(fina)passo('dobra',a.i8,{t:a.i4});
  passo('altura',a.h2,{t:a.i4},u=>gl.uniform1f(u.esc,esc)); borra(a.h2,a.h1,a.h2,2);
  passo('corpo',a.c2,{t:a.i2}); borra(a.c2,a.c1,a.c2,3.4);
  passo('cena',a.s,{t:fina?a.i8:a.i4,alt:a.h2,crp:a.c2},u=>{ gl.uniform1i(u.n,joga?est.n:0); gl.uniform4fv(u.la,luzA); gl.uniform4fv(u.lb,luzB); gl.uniform1fv(u.ras,raios);
    gl.uniform4f(u.fei,est.fx+(est.vira?-4:4)+.5,est.fy+.5,est.vira?-1:1,est.vivo); gl.uniform2f(u.tam,a.s.w,a.s.h); gl.uniform1f(u.esc,esc); gl.uniform1f(u.escuro,joga?1:0) });
  passo('emite',a.e0,{t:a.i4}); borra(a.e0,a.e1,a.e2,2.2);
  passo('copia',a.f0,{t:a.e0}); borra(a.f0,a.f1,a.f2,3.2); passo('copia',a.g0,{t:a.f0}); borra(a.g0,a.g1,a.g2,4); passo('copia',a.k0,{t:a.g0}); borra(a.k0,a.k1,a.k2,5);
  passo('fim',null,{t:a.s,b1:a.e2,b2:a.f2,b3:a.g2,b4:a.k2},u=>gl.uniform2f(u.tr,-est.dx/W,-est.dy/H));
}

// ------------------------------------------------ placar e textos, em letra lisa
const cor=(i,a=1)=>`rgba(${[0,1,2].map(k=>Math.round(cores[i*3+k]*255))},${a})`;
const LETRA='"Roboto Condensed","sans-serif-condensed","Liberation Sans Narrow","Arial Narrow",sans-serif';
function escreve(s,x,y,t,c,al='left',esp=0){ ctx.font=`700 ${t}px ${LETRA}`; ctx.textAlign=al; ctx.textBaseline='alphabetic'; ctx.letterSpacing=esp+'px'; ctx.fillStyle='rgba(0,0,0,.85)'; ctx.fillText(s,x+.5,y+.6); ctx.fillStyle=c; ctx.fillText(s,x,y) }
function faixa(x,y,w,h){ ctx.beginPath(); ctx.moveTo(x,y);ctx.lineTo(x+w,y);ctx.lineTo(x+w-4,y+h);ctx.lineTo(x,y+h);ctx.closePath(); ctx.fillStyle='rgba(6,9,13,.75)'; ctx.fill(); ctx.strokeStyle=cor(12,.55); ctx.lineWidth=.35; ctx.stroke() }
function interfaceHD(){
  const e=est, joga=e.modo===3||e.modo===4, pisca=joga&&e.vida<3&&(quadro%20<10), v=JSON.stringify([textos,joga&&[e.vida,pisca,e.arma,e.energia,e.vidas,e.pontos,e.chefe,e.troca],ui.width,[...cores].map(x=>x.toFixed(2))]);
  if(v===uiAntes)return; uiAntes=v; ctx.setTransform(1,0,0,1,0,0); ctx.clearRect(0,0,ui.width,ui.height); ctx.setTransform(ui.width/W,0,0,ui.height/H,0,0);
  if(joga){
    faixa(4,3,64,9); escreve('VIDA',7,9.3,5,'#bec4cc');
    for(let i=0;i<8;i++){ const x=21+i*5.3; ctx.beginPath(); ctx.moveTo(x+1,4.8);ctx.lineTo(x+5,4.8);ctx.lineTo(x+4,10.2);ctx.lineTo(x,10.2);ctx.closePath(); ctx.fillStyle=i<e.vida?(pisca?'#7c1a20':'#d63e2e'):'#1e222c'; ctx.fill(); if(i<e.vida){ctx.fillStyle='#ff965a';ctx.fillRect(x+1,4.8,4,.9)} }
    faixa(70,3,62,9); escreve(['PULSO','DISPERSOR','PERFURANTE'][e.arma-1]||'',73,9.3,5,e.troca?'#fff':'#7cb8e8'); ctx.fillStyle='#1e222c'; ctx.fillRect(104,6.2,22,2.6); ctx.fillStyle='#f8d870'; ctx.fillRect(104,6.2,22*e.energia/28,2.6);
    escreve(String(e.pontos).padStart(6,'0'),235,9.3,6,'#f4f4f4','right'); escreve('x'+e.vidas+(e.vidas===1?' vida':' vidas'),235,15.6,4.4,'#aab0ba','right');
    if(e.chefe<255){ ctx.fillStyle='rgba(0,0,0,.75)'; ctx.fillRect(66,127,108,4); ctx.fillStyle='#d63e2e'; ctx.fillRect(66.6,127.6,106.8*Math.max(0,e.chefe-0)/200,2.8); escreve('ESCAVADEIRA K-9',120,125.4,4.6,'#e6e6eb','center') }
  }
  for(const [k,s,x,y,c,z] of textos){
    if(k===14){ ctx.font=`700 6px ${LETRA}`; const l=ctx.measureText(s).width+12; ctx.fillStyle='rgba(0,0,0,.75)'; ctx.fillRect(120-l/2,34,l,11); escreve(s,120,41.8,6,cor(9),'center') }
    else if(k===13){ const l=s.length*6*z, t=7.6*z; ctx.font=`700 ${t}px ${LETRA}`; ctx.textAlign='left'; ctx.textBaseline='alphabetic'; ctx.letterSpacing='0px'; const f=Math.min(1.25,l/ctx.measureText(s).width);
      ctx.save(); ctx.translate(x+(l-ctx.measureText(s).width*f)/2,y+5.6*z); ctx.scale(f,1); ctx.fillStyle='rgba(0,0,0,.9)'; ctx.fillText(s,z*.4,z*.5); const g=ctx.createLinearGradient(0,-5.4*z,0,0); g.addColorStop(0,cor(c>>4)); g.addColorStop(1,cor(c&15)); ctx.fillStyle=g; ctx.fillText(s,0,0); ctx.restore() }
    else{ const l=s.length*6*z-z; if(z===1&&x>24&&Math.abs(x+l/2-120)<4)escreve(s,120,y+5.4,6.4,cor(c),'center',.35); else escreve(s,x,y+5.4,6.4*z,cor(c),'left',.35) }
  }
}

// ------------------------------------------------ ligacao com o motor
function memoria(){ return typeof HEAPU8!=='undefined'?HEAPU8:window.Module&&Module.HEAPU8 }
function acha(h){ // a memoria do TIC-80 fica em algum ponto da memoria do motor; a assinatura diz onde
  for(let i=h.indexOf(0x53);i>=0&&i<h.length-0x18000;i=h.indexOf(0x53,i+1)){ let k=1; while(k<8&&h[i+k]===MAGIA[k])k++; if(k===8)return i } return -1;
}
function desenha(m){ quadro=m[8]|m[9]<<8|m[10]<<16; monta(m); pinta(); interfaceHD() }
let antes=0,marca=0,ultimo=0,lento=0,parado=0,medidor;
function volta(agora){
  requestAnimationFrame(volta); if(gl.isContextLost())return;
  const h=memoria(); if(!h)return;
  if(ram<0||h[ram]!==0x53||h[ram+4]!==0xA7){ if(++procura%15)return; ram=acha(h); if(ram<0)return }
  const m=h.subarray(ram,ram+0x18000), q=m[8]|m[9]<<8|m[10]<<16;
  if(q===quadro){ if(++parado>90){parado=0;ram=-1} return } parado=0; desenha(m);
  // se o aparelho nao acompanha, baixa a resolucao interna
  // conta os quadros do jogo em janelas de um segundo e meio; pausas nao valem
  if(agora-ultimo>1000||q<marca)antes=0; ultimo=agora; if(!antes){antes=agora;marca=q;return}
  const d=agora-antes; if(d<1500)return; const qps=(q-marca)*1000/d; antes=agora; marca=q;
  if(qps<52){ if(++lento>1||qps<30){ lento=0; if(Q<NIVEIS.length-1)qualidade(Q+(qps<30?2:1)) } } else lento=0;
  if(medidor)medidor.textContent=Math.round(qps)+' qps · HD '+(NIVEIS.length-Q);
}
function tamanho(){ const r=gl.canvas.getBoundingClientRect(), d=Math.min(devicePixelRatio||1,1920/Math.max(1,r.width)); for(const c of [gl.canvas,ui]){c.width=Math.max(1,Math.round(r.width*d));c.height=Math.max(1,Math.round(r.height*d))} uiAntes='' }
function inicia(cena,textosEl,med){
  gl=cena.getContext('webgl2',{alpha:false,antialias:false,depth:false,powerPreference:'high-performance'}); if(!gl)return false;
  ui=textosEl; ctx=ui.getContext('2d'); medidor=med; Q=0; cria(); tamanho(); addEventListener('resize',tamanho);
  cena.addEventListener('webglcontextlost',e=>e.preventDefault()); cena.addEventListener('webglcontextrestored',()=>{alvo={};cria()});
  return true;
}
return {inicia,liga:()=>requestAnimationFrame(volta),desenha,qualidade,get estado(){return est},get nivel(){return Q},get quadro(){return quadro}};
})();
