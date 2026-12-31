-- title:  SUBSOLO 9
-- author: GonzagaBrothers
-- desc:   A dark NES-style run-and-gun.
-- script: lua
-- saveid: subsolo9
-- Setas: andar / abaixar   Z: pular   X: atirar   A: trocar arma
-- Abaixar + pular desce das plataformas.

--@DATA@

floor,sin,cos,abs,min,max,rnd=math.floor,math.sin,math.cos,math.abs,math.min,math.max,math.random
T=0       -- quadros
CX=0 CY=0 -- camera
FC=0      -- pausa entre ataques inimigos

-- DIFICULDADE: mexa aqui para deixar mais facil ou mais dificil
DF={
 queda=8,      -- vida perdida ao cair num fosso: 8 mata na hora; menos que isso devolve ao ultimo chao firme
 empurra=1.2,  -- forca do empurrao ao levar dano no chao
 empurra_ar=.9, -- e no ar (0 desliga)
 inv=100,      -- quadros sem levar dano depois de apanhar
 pausa=45,     -- quadros minimos entre o ataque de um inimigo e o de outro
 tregua=true,  -- ninguem comeca a atirar enquanto voce atravessa um fosso, e o drone recua
 tdrone=190,   -- quadros entre os tiros do drone
 baixo=100,    -- quadros do voo baixo do drone, um tiro sim, outro nao, ja contando a descida (0 desliga)
 vdrone=1.2,   -- velocidade dos tiros: drone, torreta e androide
 vtorre=1.35,
 vandro=1.6,
 drop=.42,     -- chance de um inimigo soltar um item
 prensa=2,     -- dano da prensa
 coleira=110,  -- distancia que o drone persegue a partir do seu posto
 chefe=84,     -- vida dos chefes: ESCAVADEIRA K-9 (setor 5)
 draga=48,     -- DRAGA S-1 (setor 1)
 cadinho=56,   -- CADINHO F-2 (setor 2)
 turbina=60,   -- TURBINA V-3 (setor 3)
 tecela=64,    -- TECELA E-4 (setor 4)
 vento=1,      -- forca do vento que empurra para os lados (setor 3)
 mina=1,       -- dano da explosao da mina (setor 3)
 desce=2,      -- velocidade da descida do elevador (setor 4)
 folga=50,     -- quadros de descanso entre os grupos de inimigos do elevador
}
SHK=0     -- tremor
HI=pmem(0)

---------------------------------------------------------------- PALETA
PB={0x000000,0x0a141c,0x20305c,0x3c68b0,0x7cb8e8,0xf4f4f4,0x581020,0xb83028,0xf07830,0xf8d870,0x103830,0x286c5c,0x78b09c,0x30303c,0x7c7c84,0xff00ff}
PL={{0x0a141c,0x103830,0x286c5c,0x78b09c},{0x180e12,0x40201c,0x804428,0xd09860},{0x0c1016,0x26323e,0x526874,0xa8bcc0},{0x10140a,0x2c361a,0x5e6c34,0xb4b878},{0x140a1c,0x34183c,0x6c3c74,0xb888c0}}
FD=4 FT=0 PN=1 -- fade atual, alvo, paleta da fase
function setpal()
 local k=(4-floor(FD+.5))/4
 for i=0,15 do
  local c=PB[i+1] local q=PL[PN]
  if i==1 then c=q[1] elseif i>=10 and i<=12 then c=q[i-8] end
  local a=0x3FC0+i*3
  poke(a,floor((c>>16)*k)) poke(a+1,floor((c>>8&255)*k)) poke(a+2,floor((c&255)*k))
 end
end
function fade() if FD<FT then FD=min(FT,FD+.2) elseif FD>FT then FD=max(FT,FD-.2) end end

---------------------------------------------------------------- RUIDOS
-- tudo e sintetizado direto nos registradores de som
function mkw(f) local r={} for i=0,15 do r[i]=floor(f(i*2))|floor(f(i*2+1))<<4 end return r end
NZ=mkw(function() return 0 end)
SQ=mkw(function(i) return i<16 and 15 or 0 end)
PU=mkw(function(i) return i<6 and 15 or 0 end)
TR=mkw(function(i) return i<16 and i or 31-i end)
SW=mkw(function(i) return i//2 end)
CH={} -- canais 1..3 (o 0 e o vento)
S={
 shot={3,5,function(t) if t<2 then return 1500-t*500,9,PU end if t<10 then return 3000-t*260,9-t,NZ end end},
 spread={3,5,function(t) if t<2 then return 700,10,SW end if t<14 then return 2400-t*150,10-t*.7,NZ end end},
 pierce={3,5,function(t) if t<16 then return 2600-t*140,8-t*.5,PU end end},
 step={3,1,function(t) if t<3 then return 520-t*120,3-t,NZ end end},
 land={3,2,function(t) if t<7 then return 260-t*20,6-t*.8,NZ end end},
 jump={3,2,function(t) if t<7 then return 700+t*170,3,NZ end end},
 hurt={3,8,function(t) if t<16 then return 230-t*9,10-t*.6,t%4<2 and SW or NZ end end},
 swap={3,3,function(t) if t<2 then return 2800,4,NZ elseif t>5 and t<8 then return 1500,5,NZ elseif t<8 then return 100,0,TR end end},
 item={3,6,function(t) if t<4 then return 900,4,NZ elseif t<18 then return 180+t*9,5-t*.2,TR end end},
 die={3,9,function(t) if t<70 then return 900-t*11,13-t*.18,t%6<2 and SW or NZ end end},
 ping={2,4,function(t) if t<6 then return 2100-t*60,6-t,SQ end end},
 clink={2,3,function(t) if t<5 then return 3300+t%2*400,5-t,TR end end},
 boom={2,7,function(t) if t<34 then return 1500*.9^t+90,13-t*.36,NZ end end},
 bigb={1,9,function(t) if t<70 then return 700*.94^t+50,14-t*.18,NZ end end},
 crawl={2,1,function(t) if t<9 then return t%3==0 and 1700 or 380,t%3==0 and 3 or 1,NZ end end},
 rotor={2,1,function(t) if t<14 then return 150+sin(t*.9)*26,3,SW end end},
 clank={2,2,function(t) if t<2 then return 900,5,NZ elseif t<8 then return 170-t*8,4-t*.4,SQ end end},
 lock={2,4,function(t) if t<18 then return 300+t*22,3,PU end end},
 eshot={2,5,function(t) if t<11 then return 1900-t*140,8-t*.6,t<3 and SW or NZ end end},
 steam={1,3,function(t) if t<50 then return 3900-t*8,6-t*.1,NZ end end},
 slam={1,6,function(t) if t<24 then return 240*.88^t+60,13-t*.5,NZ end end},
 winch={1,2,function(t) if t<10 then return 64+t%5*5,4,SW end end},
 arc={1,3,function(t) if t<8 then return t%3==0 and 3800 or 900,6-t*.3,t%2==0 and NZ or PU end end},
 tread={1,3,function(t) if t<12 then return t%4<2 and 210 or 130,5,NZ end end},
 charge={1,5,function(t) if t<34 then return 90+t*t*.6,3+t*.1,SW end end},
 beam={1,7,function(t) if t<26 then return t%2==0 and 1200 or 95,9,t%2==0 and NZ or SW end end},
 door={1,6,function(t) if t<8 then return 300,7,NZ elseif t<40 then return 70+t,4,SW elseif t<48 then return 160,9,NZ end end},
 splash={3,2,function(t) if t<9 then return 1500-t*130+t%3*300,4-t*.4,NZ end end},
 fall={3,9,function(t) if t<5 then return 2600-t*300,9,NZ elseif t<40 then return 500-t*9+t%5*60,7-t*.17,NZ end end},
 chitter={2,5,function(t) if t<20 then return t%4<2 and 2900 or 1400,t%4<2 and 5 or 1,t%4<2 and PU or NZ end end},
 beep={2,4,function(t) if t<4 then return 2300,5,PU end end},
 crash={2,6,function(t) if t<26 then return 1100*.9^t+t%3*150+80,12-t*.45,t%5<2 and SW or NZ end end},
 whoosh={1,0,function(t) if t<80 then return 700+sin(t/80*3.14)*1500,3.2*sin(t/80*3.14),NZ end end},
 clang={1,0,function(t) if t<50 then return 330-t%2*40,4*.94^t,SQ end end},
 key={3,1,function(t) if t<2 then return 2600,3,NZ end end},
 -- ambiente
 drip={1,0,function(t) if t<5 then return 1300-t*150,4-t*.5,TR elseif t>13 and t<18 then return 1000-t*20,1,TR elseif t<18 then return 100,0,TR end end},
 groan={1,0,function(t) if t<90 then return 62+sin(t*.07)*9+sin(t*.9),2.6*sin(t/90*3.14),SW end end},
 thud={1,0,function(t) if t<40 then return 120*.95^t+40,5-t*.12,NZ end end},
 relay={1,0,function(t) if t==0 or t==4 then return 3200,3,NZ elseif t<5 then return 100,0,TR end end},
 hiss={1,0,function(t) if t<70 then return 4000,2.4*sin(t/70*3.14),NZ end end},
 hum={1,0,function(t) if t<120 then return 50+(t//60),2.2*sin(t/120*3.14),TR end end},
}
AMB={{"drip","drip","drip","groan","hum","thud"},{"thud","hiss","groan","relay","hum","thud"},{"hiss","whoosh","groan","whoosh","relay","hiss"},{"thud","relay","groan","thud","hum","clang"},{"hum","hum","relay","groan","hiss","relay"}}
WN={{420,130},{210,50},{760,300},{150,40},{120,30}} -- vento de cada setor: tom e variacao
function snd(n,x)
 local d=S[n] local v,p=1,0
 if x then local dx=x-CX-120 v=1-max(0,abs(dx)-90)/90 p=max(-1,min(1,dx/150)) end
 if v<=.05 then return end
 local c=CH[d[1]] if c and c.d[2]>d[2] then return end
 CH[d[1]]={d=d,t=0,v=v,p=p}
end
function reg(ch,f,v,w,p)
 local a=0xFF9C+ch*18
 f=max(20,min(4095,floor(f))) v=max(0,min(15,floor(v+.5)))
 poke(a,f&255) poke(a+1,f>>8|v<<4)
 for i=0,15 do poke(a+2+i,w[i]) end
 poke(0xFFE4+ch,floor(15*min(1,1-p*.7))|floor(15*min(1,1+p*.7))<<4)
end
function sndtick()
 -- vento constante, bem baixo
 local w=sin(T*.011)+sin(T*.0047)
 if RD and RD.st==2 then reg(0,T%14<2 and 210 or 74+RD.v*10+sin(T*.6)*5,3,SW,0) -- motor do elevador
 else reg(0,WN[PN][1]+w*WN[PN][2],(w>.3 and 2 or 1)+(PN==3 and 1 or 0),NZ,sin(T*.006)*.6) end
 for i=1,3 do
  local c=CH[i]
  if c then
   local f,v,wv=c.d[3](c.t)
   if f then reg(i,f,v*c.v,wv,c.p) c.t=c.t+1 else CH[i]=nil end
  end
 end
 if T%95==0 and not CH[1] and rnd()<.75 then local a=AMB[PN] snd(a[rnd(#a)],CX+20+rnd(200)) end
end

---------------------------------------------------------------- DESENHO
function ms(n,x,y,f)
 local s=SP[n] local t=s[2] x=floor(x) y=floor(y)
 for i=1,#t,3 do spr(t[i],x+(f==1 and s[1]-8-t[i+1] or t[i+1]),y+t[i+2],15,1,f or 0) end
end
function white(on) for i=0,14 do poke4(0x3FF0*2+i,on and i>0 and 5 or i) end end
-- texto com acentos: { agudo  ~ til  ^ circunflexo  } cedilha
function tlen(s) return #(s:gsub("[{~^}]",""))*6 end
function txt(s,x,y,c)
 local m
 for i=1,#s do local k=s:sub(i,i)
  if k=="{" or k=="~" or k=="^" or k=="}" then m=k else
   print(k,x+1,y+1,0,true) print(k,x,y,c,true)
   if m=="{" then pix(x+3,y-3,c) pix(x+2,y-2,c)
   elseif m=="~" then pix(x+1,y-2,c) pix(x+2,y-3,c) pix(x+3,y-2,c) pix(x+4,y-3,c)
   elseif m=="^" then pix(x+1,y-2,c) pix(x+2,y-3,c) pix(x+3,y-2,c)
   elseif m=="}" then pix(x+2,y+6,c) pix(x+1,y+7,c) end
   m=nil x=x+6
  end
 end
end
function ctr(s,y,c) txt(s,120-tlen(s)//2,y,c) end
function big(s,x,y,sc,cols)
 print(s,x+2,y+2,0,true,sc)
 local h=6*sc/#cols
 for i=1,#cols do clip(0,floor(y+(i-1)*h),240,math.ceil(h)) print(s,x,y,cols[i],true,sc) end
 clip()
end

---------------------------------------------------------------- CONTROLE
function bt(i) return btn(i) end
PV={} NW={}
function pad() for i=0,7 do PV[i]=NW[i] NW[i]=bt(i) end end
function hit(i) return NW[i] and not PV[i] end

---------------------------------------------------------------- COLISAO
function tf(px,py,b)
 local x,y=px//8,max(0,py//8)
 if x<0 or x>=L.w then return b==0 end
 if y>(L.rides[1] and 16 or 33) then return false end -- no elevador, abaixo da tela e sempre vazio: o mapa de la so guarda pecas do poco
 return fget(mget(x,y+L.y0),b)
end
function sol(x,y) return tf(x,y,0) end
function mvx(o,dx)
 if dx==0 then return end
 local nx=o.x+dx local ex=dx>0 and nx+o.w-.01 or nx
 for i=0,3 do
  if sol(ex,o.y+(o.h-1)*i/3) then
   if dx>0 then o.x=ex//8*8-o.w else o.x=ex//8*8+8 end
   return true
  end
 end
 o.x=nx
end
function mvy(o,dy)
 local ny=o.y+dy
 for i=0,2 do
  local px=o.x+(o.w-1)*i/2
  if dy>0 then
   local ft=ny+o.h local top=ft//8*8
   if sol(px,ft) or (not o.drop and o.y+o.h<=top+.01 and tf(px,ft,1)) then o.y=top-o.h return true end
  elseif sol(px,ny) then o.y=ny//8*8+8 return true end
 end
 o.y=ny
end
function ov(a,b) return a.x<b.x+b.w and b.x<a.x+a.w and a.y<b.y+b.h and b.y<a.y+a.h end
function onscr(e) return e.x+e.w>CX and e.x<CX+240 and e.y+e.h>CY+8 and e.y<CY+136 end

---------------------------------------------------------------- PARTICULAS
function spark(x,y,n,c,sp)
 for i=1,n do local a=rnd()*6.28 local v=(.3+rnd())*(sp or 1.2) PT[#PT+1]={x=x,y=y,vx=cos(a)*v,vy=sin(a)*v-.5,l=10+rnd(16),c=c,g=.07} end
end
function boom(x,y) BM[#BM+1]={x=x,y=y,t=0} end
function smoke(x,y,c) PT[#PT+1]={x=x,y=y,vx=rnd()*.4-.2,vy=-.3-rnd()*.4,l=14+rnd(14),c=c or 14,g=0} end
function sweep(t) for i=#t,1,-1 do if t[i].dead then table.remove(t,i) end end end
function upfx()
 for _,p in ipairs(PT) do p.x=p.x+p.vx p.y=p.y+p.vy p.vy=p.vy+p.g p.l=p.l-1 p.dead=p.l<=0 end
 for _,b in ipairs(BM) do b.t=b.t+1 b.dead=b.t>=15 end
 sweep(PT) sweep(BM)
end

---------------------------------------------------------------- BANCOS
-- cada setor tem um banco com blocos, sprites, mapa e flags; sync so vale uma vez por quadro
function maps(i) sync(71,LV[i].n-1,false) end

---------------------------------------------------------------- JOGO
WNAME={"PULSO","DISPERSOR","PERFURANTE"}
function newgame() lives=3 score=0 WP=1 HV={true,false,false} EN=0 loadlv(1) end
function loadlv(i) LI=i L=LV[i] LN=L.n PN=LN maps(i) CP=1 BOSSD=false spawn() mode="card" MT=0 FD=4 FT=0 end
function spawn()
 ES={} SH={} EB={} PT={} BM={} BOSS=nil ARENA=false BW=0
 setrides() for _,e in ipairs(L.e) do add(e[1],e[2]*8,e[3]*8,e[4]) end
 local x=L.cps[CP][1]*8 local y=L.cps[CP][2]*8-22
 P={sx=x,sy=y,x=x,y=y,w=10,h=22,vx=0,vy=0,f=0,hp=8,inv=60,cd=0,an=0,gr=false,co=0,jb=0,fl=0}
 CX=max(0,min(L.w*8-240,P.x-90)) CY=camy() SHK=0 FC=60
end

SZ={crawler={14,14,2},drone={14,12,2},sent={12,22,3},turret={14,13,3},stalk={12,12,3},mine={12,12,2},guard={12,22,4},miss={12,6,1},boss={44,48,84},draga={30,24,48},cadinho={42,50,56},turbina={44,50,60},tecela={40,40,64}}
BN={boss="ESCAVADEIRA K-9",draga="DRAGA S-1",cadinho="CADINHO F-2",turbina="TURBINA V-3",tecela="TECEL~A E-4"} -- nomes dos chefes
function add(t,x,y,a)
 local z=SZ[t] local e={t=t,x=x,y=y,w=16,h=16,a=a or 0,tm=a or 0,f=1,vx=0,vy=0,fl=0,x0=x,y0=y}
 if z then e.w=z[1] e.h=z[2] e.hp=z[3] e.foe=true end
 if t=="crawler" or t=="sent" or t=="boss" or t=="guard" then e.y=y-e.h end
 if t=="turret" or t=="drone" then e.x=x+1 end
 if t=="i_w2" and HV and HV[2] or t=="i_w3" and HV and HV[3] then return end
 if t:sub(1,2)=="i_" then e.y=y-16 e.item=true end
 if t=="press" or t=="arc" then local r=y//8 while r<33 and not fget(mget(x//8,r+L.y0),0) do r=r+1 end e.fy=r*8 end
 if t=="door" then e.w=12 e.h=30 e.x=x+10 e.y=y-30 end
 if BN[t] then BOSS=e e.boss=true e.st="wait" e.on=false e.hp=t=="boss" and DF.chefe or DF[t] e.mx=e.hp end
 ES[#ES+1]=e return e
end

function damage(d,fx)
 if P.inv>0 or P.dead or mode~="play" then return end
 P.hp=P.hp-d P.inv=DF.inv
 -- empurra sempre; no ar e mais curto e nao corta a subida do pulo
 local g=(fx and fx>P.x+5) and -1 or 1
 if P.gr then P.kb=8 P.vx=g*DF.empurra P.vy=-1.4 elseif DF.empurra_ar>0 then P.kb=6 P.vx=g*DF.empurra_ar P.vy=min(P.vy,-.8) end
 spark(P.x+5,P.y+8,8,9) snd("hurt") SHK=5
 if P.hp<=0 then kill() end
end
function kill()
 if P.dead then return end
 P.hp=0 P.dead=0 snd("die") SHK=14
 for i=1,6 do boom(P.x+rnd(16)-3,P.y+rnd(22)) end spark(P.x+5,P.y+10,26,4,2)
end

-- cair num fosso: com DF.queda=8 (vida cheia) e sempre morte
function fall()
 if P.dead then return end
 if L.rides[1] then snd("groan") else spark(P.x+5,P.y+18,18,LN==3 and 7 or 12,1.8) snd("fall") end SHK=6 P.hp=P.hp-DF.queda
 if P.hp<=0 then kill() return end
 P.x=P.sx P.y=P.sy P.h=22 P.dk=false P.vx=0 P.vy=0 P.kb=0 P.inv=DF.inv+20 FC=max(FC,60)
end
function overpit() local x=P.x+5 for _,q in ipairs(L.pits) do if not q[4] and x>q[1]*8-10 and x<q[2]*8+18 and P.y<q[3] and P.y>q[3]-110 then return q end end end
function wind(x,y)
 local a,b=BW,0 for _,q in ipairs(L.wind) do if x>=q[1]*8 and x<q[2]*8+8 and y>=q[3]*8 and y<q[4]*8+8 then a=a+q[5]*.01*DF.vento b=b+q[6]*.01 end end return a,b
end
function inwater(x,ft) for _,q in ipairs(L.water) do if x>q[1]*8 and x<q[2]*8+8 and ft>q[3]+3 and ft<q[3]+20 then return q end end end
function firm(p)
 local ft=p.y+p.h+2
 if p.dk or not (sol(p.x-5,ft) and sol(p.x+15,ft)) or tf(p.x+5,ft,2) then return end
 for _,e in ipairs(ES) do if (e.t=="press" or e.t=="arc" or e.t=="jet") and abs(e.x-p.x)<22 then return end end
 return true
end
function fire()
 local g=P.f==0 and 1 or -1 local x=P.x+5+g*13 local y=P.dk and P.y+5 or P.y+9
 local function s(vx,vy,d,k) SH[#SH+1]={x=x,y=y,vx=vx*g,vy=vy,d=d,k=k,l=60,h={}} end
 if WP==1 then if #SH>=4 then return end s(4.2,0,1,1) P.cd=9 snd("shot")
 elseif WP==2 then s(3.8,0,1,2) s(3.6,-.8,1,2) s(3.6,.8,1,2) P.cd=15 EN=EN-1 snd("spread")
 else s(6,0,3,3) P.cd=22 EN=EN-2 snd("pierce") end
 P.mz=3
 if WP>1 and EN<=0 then EN=0 WP=1 end
end
function swap()
 for i=1,2 do WP=WP%3+1 if WP==1 or (HV[WP] and EN>0) then break end end
 snd("swap") P.wm=60
end

function upplayer()
 local p=P
 if p.dead then
  p.dead=p.dead+1
  if p.dead>100 then
   lives=lives-1
   if lives<0 then mode="over" MT=0 else spawn() FD=4 FT=0 end
  end
  return
 end
 if p.inv>0 then p.inv=p.inv-1 end if p.cd>0 then p.cd=p.cd-1 end if p.mz and p.mz>0 then p.mz=p.mz-1 end if p.wm then p.wm=p.wm-1 if p.wm<=0 then p.wm=nil end end
 -- abaixar
 local want=NW[1] and p.gr
 if want and not p.dk then p.dk=true p.y=p.y+10 p.h=12
 elseif p.dk and not want and not sol(p.x,p.y-10) and not sol(p.x+9,p.y-10) and not sol(p.x,p.y-3) and not sol(p.x+9,p.y-3) then p.dk=false p.y=p.y-10 p.h=22 end
 -- andar
 local ax=0 if NW[2] then ax=-1 elseif NW[3] then ax=1 end
 if p.kb and p.kb>0 then p.kb=p.kb-1 else
  if ax~=0 then p.f=ax<0 and 1 or 0 end
  if p.dk then ax=0 end
  local tv=ax*(p.wet and .95 or 1.35) p.vx=p.vx+max(-.22,min(.22,tv-p.vx))
 end
 local bx=0 if p.gr and (tf(p.x+5,p.y+p.h+1,2)) then bx=-.6 end
 local wx,wy=wind(p.x+5,p.y+p.h-4) if p.dk and p.gr then wx=0 end -- abaixado o vento nao arrasta
 mvx(p,p.vx+bx+wx)
 if ARENA then p.x=max(CX+2,p.x) end
 -- pular
 if p.gr then p.co=6 else p.co=p.co-1 end
 if hit(4) then p.jb=7 else p.jb=p.jb-1 end
 if p.jb>0 and p.co>0 then
  if p.dk and tf(p.x+5,p.y+p.h+1,1) then p.dt=8 p.jb=0 p.co=0
  elseif not p.dk then p.vy=p.wet and -3.2 or -3.5 p.jb=0 p.co=0 p.gr=false p.cut=true snd(p.wet and "splash" or "jump") end
 end
 if p.cut and p.vy<-1.2 and not NW[4] then p.vy=-1.2 end if p.vy>=0 then p.cut=false end
 p.dt=(p.dt or 0)-1 p.drop=p.dt>0
 p.vy=min(4,p.vy+.17) if wy>0 then p.vy=max(min(p.vy,-1.9),p.vy-wy) if wy>.17 then p.cut=false p.co=0 end end
 local wasg=p.gr local v=p.vy
 if mvy(p,p.vy) then if v>0 then if not wasg and v>1 then snd("land") if v>2.5 then smoke(p.x+1,p.y+p.h-1) smoke(p.x+9,p.y+p.h-1) end end p.gr=true p.vy=0 else p.vy=0 end else p.gr=false end
 -- animar
 if p.gr and abs(p.vx)>.3 and not p.dk then local o=floor(p.an) p.an=(p.an+abs(p.vx)*.13)%6 local n=floor(p.an) if n~=o and n%3==0 then snd(p.wet and "splash" or "step") if p.wet then spark(p.x+5,p.wet[3],2,12,.8) end end else p.an=0 end
 if NW[5] and p.cd<=0 then fire() end
 if hit(6) then swap() end
 local ft=p.y+p.h local w=inwater(p.x+5,ft)
 if w and not p.wet then snd("splash") spark(p.x+5,w[3],8,12,1.2) end p.wet=w
 if p.gr and T%4==0 and firm(p) then p.sx=p.x p.sy=p.y end
 for _,q in ipairs(L.pits) do if p.x+5>q[1]*8-2 and p.x+5<q[2]*8+10 and ft>q[3]+5 and ft<q[3]+50 then fall() break end end
 if p.y>290 then fall() end
 for i=1,#L.cps do local c=L.cps[i] if i>CP and abs(p.x-c[1]*8)<20 and abs(ft-c[2]*8)<30 then CP=i MSG={"PONTO DE RETORNO",90} snd("relay") end end
end

function camy()
 local ft=P.y+P.h
 for _,z in ipairs(L.zones) do if P.x+5>=z[1]*8 and P.x+5<z[2]*8+8 then return max(0,min(136,ft-86)) end end
 return ft>150 and 136 or 0
end
function upcam()
 if ARENA then local t=L.w*8-240 CX=CX+max(-1.5,min(1.5,t-CX))
 elseif RD then CX=CX+max(-2,min(2,RD.x*8-CX))
 else
  local t=P.x-105+(P.f==0 and 18 or -18)
  local d=(t-CX)*.09 CX=CX+max(-3,min(3,d))
 end
 CX=max(0,min(L.w*8-240,CX))
 if not P.dead then local d=camy()-CY CY=CY+max(-4,min(4,d*.1)) if abs(d)<.6 then CY=camy() end end
end

---------------------------------------------------------------- INIMIGOS
function ebul(x,y,vx,vy,d) EB[#EB+1]={x=x,y=y,vx=vx,vy=vy,d=d or 1,t=0} end
function aim(x,y,sp) local dx,dy=P.x+5-x,P.y+8-y local m=max(1,math.sqrt(dx*dx+dy*dy)) return dx/m*sp,dy/m*sp end
function near(e,d) return abs(P.x+5-e.x-e.w/2)<d and abs(P.y-e.y)<100 and not P.dead end
function may() return FC<=0 and not (DF.tregua and overpit()) end
U={}
function U.crawler(e)
 e.vy=min(4,e.vy+.17) if mvy(e,e.vy) then e.vy=0 end
 local s=.45*e.f if near(e,70) and (P.x>e.x)==(e.f>0) then s=.85*e.f end
 if mvx(e,s) or not (sol(e.x+(e.f>0 and e.w+1 or -1),e.y+e.h+2)) then e.f=-e.f end
 if tf(e.x+7,e.y+e.h+1,2) then mvx(e,-.4) end
 if e.tm%22==0 then snd("crawl",e.x) end
end
function U.drone(e)
 if not e.on then if near(e,130) then e.on=true end else
  local op=DF.tregua and overpit() local o=op and 90 or 38+e.x0//8%4*15 local tx=max(e.x0-DF.coleira,min(e.x0+DF.coleira,P.x+(e.x>P.x and o or -o))) local a,m=op and .09 or .03,op and 1.5 or 1 e.vx=e.vx+max(-a,min(a,(tx-e.x)*(op and .01 or .002))) e.vx=max(-m,min(m,e.vx))
  -- depois da hora do tiro ele desce ate a altura da arma do jogador; sobre um fosso, nao
  local lo=not op and e.tm>125 and (e.tm-125+e.x0//8%2*DF.tdrone)%(DF.tdrone*2)<DF.baixo
  local ty=lo and P.y+P.h-19+sin(e.tm*.06)*3 or P.y-24-e.x0//8%3*9+sin(e.tm*.06)*9 local s=lo and 1.1 or .7 e.vy=max(-s,min(s,(ty-e.y)*(lo and .06 or .04)))
  if mvx(e,e.vx) then e.vx=-e.vx end if e.vy~=0 then mvy(e,e.vy) end
  local k=e.tm%DF.tdrone if k==100 then e.go=onscr(e) and may() if e.go then FC=DF.pausa snd("lock",e.x) end end
  if op then e.go=false end if k==125 and e.go and onscr(e) then local x,y=aim(e.x+7,e.y+12,DF.vdrone) ebul(e.x+7,e.y+12,x,y) snd("eshot",e.x) end
 end
 e.f=P.x>e.x and 1 or -1
 if e.tm%15==0 then snd("rotor",e.x) end
end
function U.sent(e)
 e.vy=min(4,e.vy+.17) if mvy(e,e.vy) then e.vy=0 end
 if e.st=="aim" then
  e.k=e.k+1
  if e.k==22 or e.k==34 then local g=e.f ebul(e.x+6+g*13,e.y+9,g*DF.vandro,0) snd("eshot",e.x) e.mz=3 end
  if e.k>56 then e.st=nil e.cool=70 end
 else
  e.cool=(e.cool or 20)-1
  if near(e,105) and abs(P.y-e.y)<34 then e.f=P.x>e.x and 1 or -1 if e.cool<=0 and onscr(e) and may() then FC=DF.pausa+30 e.st="aim" e.k=0 snd("lock",e.x) return end end
  local d=abs(P.x-e.x) local mv=(near(e,115) and d<44) and -e.f or e.f
  if not (near(e,115) and d<58 and d>44) then
   local ax=e.x+(mv>0 and e.w+1 or -1)
   if not (sol(ax,e.y+e.h+2) or tf(ax,e.y+e.h+2,1)) or mvx(e,mv*.55) then if not near(e,115) then e.f=-e.f end
   else e.an=((e.an or 0)+.09)%4 if floor(e.an*2)%4==0 and e.tm%24==0 then snd("clank",e.x) end end
  end
 end
 if e.mz and e.mz>0 then e.mz=e.mz-1 end
end
function U.turret(e)
 local x,y=aim(e.x+7,e.y+8,1) y=max(0,y) e.ax=(e.ax or 0)+(x-(e.ax or 0))*.06 e.ay=(e.ay or 1)+(y-(e.ay or 1))*.06
 local k=e.tm%120
 if near(e,125) and onscr(e) then
  if k==70 then e.go=may() if e.go then FC=DF.pausa snd("lock",e.x) end end
  if k==95 and e.go then local m=math.sqrt(e.ax^2+e.ay^2)+.01 ebul(e.x+7+e.ax/m*9,e.y+8+e.ay/m*9,e.ax/m*DF.vtorre,e.ay/m*DF.vtorre) snd("eshot",e.x) end
 end
end
function U.jet(e)
 local k=e.tm%140 e.on=k>90
 if k==90 then snd("steam",e.x) end
 if k>66 and k%4==0 then smoke(e.x+3+rnd(3),e.y-2,14) end
 if k>94 and ov(P,{x=e.x+1,y=e.y-42,w=7,h=42}) then damage(1,e.x+4) end
end
function U.press(e) -- e.py: descida a partir do teto
 local k=e.tm%150 local bot=e.fy-e.y-16
 e.py=e.py or 8
 if k<70 then e.py=8 elseif k<90 then e.py=8+k%2 elseif e.dn==nil then e.pv=(e.pv or 0)+.6 e.py=e.py+e.pv if e.py>=bot then e.py=bot e.pv=0 e.dn=1 snd("slam",e.x) if onscr(e) then SHK=4 end for i=1,6 do smoke(e.x+rnd(16),e.fy-1) end end
 elseif k>112 then e.py=max(8,e.py-2) if k%10==0 then snd("winch",e.x) end end
 if k==0 then e.dn=nil end
 if ov(P,{x=e.x+1,y=e.y,w=14,h=e.py+16}) then damage(DF.prensa,e.x+8) end
end
function U.arc(e)
 local k=e.tm%130 e.on=k>75
 if k>50 and k<75 and k%8==0 then snd("relay",e.x) end
 if e.on then if k%7==0 then snd("arc",e.x) end if ov(P,{x=e.x+2,y=e.y,w=5,h=e.fy-e.y}) then damage(2,e.x+4) end end
end
-- espreitador: imovel no teto; avisa, cai e salta em arcos
function U.stalk(e)
 if not e.st then e.st="hang" e.x=e.x+1 end
 if e.st=="hang" then if near(e,36) and P.y>e.y then e.st="warn" e.k=0 snd("chitter",e.x) end return end
 e.k=e.k+1
 if e.st=="warn" then if e.k>30 then e.st="leap" e.vy=0 e.vx=0 end return end
 e.vy=min(4,e.vy+.17) local v=e.vy
 if mvy(e,v) then e.vy=0 if v>0 and e.st=="leap" then e.st="rest" e.k=0 snd("clank",e.x) smoke(e.x+1,e.y+11) smoke(e.x+11,e.y+11) end end
 if e.st=="rest" then
  e.f=P.x>e.x and 1 or -1
  if e.k%18==0 then snd("crawl",e.x) end
  if e.k==40 and near(e,140) then snd("chitter",e.x) end
  if e.k>58 and near(e,140) then e.st="leap" e.vy=-2.7 e.vx=e.f*max(.5,min(1.5,abs(P.x-e.x)/32)) end
 elseif mvx(e,e.vx) then e.vx=0 end
end
-- mina: flutua, aproxima-se devagar, apita e explode
function U.mine(e)
 if not e.on then e.x0=e.x e.y0=e.y e.on=true end
 local dx,dy=P.x+5-e.x-6,P.y+P.h/2-e.y-6 local d=math.sqrt(dx*dx+dy*dy)+.01
 if e.k then
  e.k=e.k+1 if e.k%9==1 then snd("beep",e.x) end
  if e.k>42 then
   e.dead=true boom(e.x+6,e.y+6) boom(e.x,e.y+1) boom(e.x+12,e.y+10) spark(e.x+6,e.y+6,16,9,2.4) snd("boom",e.x) SHK=5
   if d<30 then damage(DF.mina,e.x+6) end
  end
 elseif d<30 and not P.dead then e.k=0
 elseif d<92 and not P.dead then e.x0=e.x0+dx/d*.32 e.y0=e.y0+dy/d*.2 end
 local nx,ny=e.x0,e.y0+sin(e.tm*.05+e.a)*5
 if sol(nx+6+(dx>0 and 6 or -6),e.y+6) then e.x0=e.x nx=e.x end if sol(e.x+6,ny+(ny>e.y and 12 or 0)) then e.y0=e.y0-(ny-e.y) ny=e.y end
 e.x=nx e.y=ny
end
-- escudeiro: o escudo para os tiros de frente (menos o perfurante); abre a guarda para atirar e demora a virar
function U.guard(e)
 e.vy=min(4,e.vy+.17) if mvy(e,e.vy) then e.vy=0 end
 if e.mz and e.mz>0 then e.mz=e.mz-1 end
 if e.st=="aim" then
  e.k=e.k+1 if e.k==26 or e.k==42 then local g=e.f ebul(e.x+6+g*13,e.y+9,g*DF.vandro,0) snd("eshot",e.x) e.mz=3 end
  if e.k>70 then e.st=nil e.cool=90 snd("clank",e.x) end return
 end
 e.cool=(e.cool or 50)-1 if not near(e,160) then return end
 local g=P.x>e.x and 1 or -1
 if g~=e.f then e.tn=(e.tn or 0)+1 if e.tn>36 then e.f=g e.tn=0 snd("clank",e.x) end return end
 e.tn=0
 if e.cool<=0 and abs(P.y-e.y)<40 and onscr(e) and may() then FC=DF.pausa+30 e.st="aim" e.k=0 snd("lock",e.x) return end
 local ax=e.x+(g>0 and e.w+1 or -1)
 if abs(P.x-e.x)>34 and sol(ax,e.y+e.h+2) and not mvx(e,g*.42) then e.an=((e.an or 0)+.07)%4 if e.tm%28==0 then snd("clank",e.x) end end
end
function U.junk(e)
 e.vy=min(3.6,e.vy+.1) e.y=e.y+e.vy
 if ov(P,{x=e.x+2,y=e.y+2,w=12,h=12}) then damage(2,e.x+8) end
 if sol(e.x+8,e.y+15) then e.dead=true snd("crash",e.x) SHK=5 spark(e.x+8,e.y+12,14,14,2) for i=1,5 do smoke(e.x+rnd(16),e.y+12) end elseif e.y>150 then e.dead=true end
end

---------------------------------------------------------------- ELEVADOR
-- cada descida e uma lista de grupos; cada item: tipo, x na tela, espera (quadros)
RW={
 {{{"crawler",60,40},{"crawler",168,70}},{{"drone",40,40},{"drone",190,100},{"junk",120,90},{"junk",70,150}},{{"sent",180,40}},{{"crawler",50,40},{"sent",176,90}},{{"i_hp",112,30}},
  {{"turret",0,20},{"crawler",150,60},{"junk",100,120}},{{"crawler",60,40},{"turret",1,60},{"crawler",168,110},{"junk",130,150}},{{"i_hp",112,30}},{{"guard",180,40}},{{"guard",46,40},{"crawler",176,120}}},
 {{{"sent",46,40},{"crawler",170,90}},{{"turret",0,20},{"turret",1,140},{"junk",60,80},{"junk",150,130},{"junk",100,190}},{{"guard",170,40},{"drone",50,120},{"drone",190,180}},{{"sent",46,40},{"sent",180,130}},{{"i_hp",112,30}},
  {{"crawler",60,40},{"crawler",110,70},{"crawler",170,100},{"junk",140,170}},{{"guard",180,40},{"crawler",60,110},{"junk",90,170}},{{"i_hp",112,30}},{{"turret",0,20},{"sent",176,70},{"junk",120,130}},{{"guard",46,40},{"sent",182,150}}},
 {{{"crawler",60,40},{"crawler",168,60},{"junk",110,120}},{{"drone",40,40},{"drone",190,90}},{{"guard",180,40},{"junk",70,120}},{{"i_hp",112,30}},{{"turret",0,20},{"turret",1,120},{"crawler",110,70}},{{"sent",46,40},{"sent",180,100},{"junk",120,170}},{{"i_hp",70,30},{"i_en",150,40}},{{"guard",46,40},{"guard",180,150}}},
}
function blk(r,k) for x=0,29 do for y=0,16 do if not ((y==14 or y==15) and x>3 and x<26) then mset(r.x+x,L.y0+y,mget(k*30+x,L.y0+17+y)) end end end end
function setrides()
 RD=nil EO=0 RS={}
 for i,x in ipairs(L.rides) do local r={x=x,i=i,st=L.cps[CP][1]>x and 3 or 0,k=0,q={}} RS[i]=r blk(r,r.st==3 and 1 or 0) end
end
function upride()
 for _,r in ipairs(RS) do if r.st==0 and P.gr and not P.dead and P.x>r.x*8+64 and P.x<r.x*8+200 then r.st=1 RD=r MSG={"DESCENDO",90} snd("door") end end
 local r=RD if not r then return end
 r.k=r.k+1
 if r.st==1 then
  if abs(CX-r.x*8)<.6 and r.k>45 then r.st=2 CX=r.x*8 blk(r,2) r.y=0 r.v=0 r.w=0 r.t=0 snd("slam") SHK=8 end return
 end
 if r.tot then r.v=min(r.v,max(.3,(r.tot-r.y)*.025)) else r.v=min(DF.desce,r.v+.02) end
 r.y=r.y+r.v EO=EO+r.v*.4
 local n=0 for _,e in ipairs(ES) do if e.rd then n=n+1 end if e.wall then e.y=e.y-r.v if e.y<-14 then e.dead=true end end end
 r.t=r.t+1
 if not r.tot and not P.dead and #r.q==0 and (n==0 and r.t>DF.folga or r.t>900) then
  r.w=r.w+1 r.t=0 local w=RW[(L.pt-1)*2+r.i][r.w]
  if w then for _,o in ipairs(w) do r.q[#r.q+1]={o[1],o[2],k=o[3]} end else r.tot=(floor(r.y)//136+2)*136 end
 end
 for _,o in ipairs(r.q) do o.k=o.k-1
  if o.k==34 and o[1]~="junk" and o[1]~="turret" and abs(r.x*8+o[2]-P.x)<36 then o[2]=P.x-r.x*8<114 and 176 or 44 end -- ninguem cai na sua cabeca
  if o.k==34 then snd(o[1]=="junk" and "groan" or "relay",r.x*8+o[2]) end
  if o.k<=0 then o.dead=true local t,x=o[1],r.x*8+o[2]
   if t=="turret" then local e=add(t,o[2]==0 and r.x*8+22 or r.x*8+203,142) e.wall=o[2]
   elseif t:sub(1,2)=="i_" then local e=add(t,x,14) if e then e.grav=true end
   else local e=add(t,x,0) if t=="junk" then e.y=-16 elseif t=="drone" then e.y=14 e.on=true e.rd=true e.x0=(r.x*8+140)//96*96+(o[2]>120 and 8 or 0) else e.rd=true end end
  end
 end sweep(r.q)
 if r.tot and r.y>=r.tot-.4 then r.st=3 blk(r,1) RD=nil SHK=10 snd("slam") MSG={"FIM DA DESCIDA",90} end
end
function drawride(r)
 local n,o=floor(r.y)//136,floor(r.y)%136
 for j=0,1 do local k=n+j map((k==0 and 0 or r.tot and k*136>=r.tot and 1 or 2)*30,L.y0+17,30,17,0,j*136-o,15) end
 map(r.x+4,L.y0+14,22,2,32,112,15)
end
function cables(r,cx)
 local x=r.x*8-cx if x<-240 or x>240 then return end
 for _,a in ipairs{40,196} do rect(x+a,12,4,100,0) line(x+a+1,12,x+a+1,111,14) line(x+a+2,12,x+a+2,111,13) for y=12-floor(r.y or 0)%8+8,111,8 do pix(x+a+1,y,5) end rect(x+a-3,106,10,6,13) line(x+a-3,106,x+a+6,106,5) end
end
function U.lamp(e) if e.off then e.off=e.off-1 if e.off<=0 then e.off=nil end elseif rnd(420)==1 then e.off=4+rnd(9) snd("relay",e.x) end end
function U.miss(e)
 local x,y=aim(e.x+6,e.y+3,1.25) local s=e.tm<20 and .02 or .045
 e.vx=e.vx+(x-e.vx)*s e.vy=e.vy+(y-e.vy)*s e.x=e.x+e.vx e.y=e.y+e.vy
 if e.tm%4==0 then smoke(e.x+6,e.y+3) end
 if ov(P,e) then damage(1,e.x) e.dead=true boom(e.x+6,e.y+3) snd("boom",e.x) end
 if e.tm>260 or sol(e.x+6,e.y+3) then e.dead=true boom(e.x+6,e.y+3) snd("boom",e.x) end
end
function U.wave(e)
 e.x=e.x+e.vx e.w=8 e.h=12 if e.tm%5==0 then spark(e.x+4,e.y+10,1,9) end
 if ov(P,e) then damage(1,e.x+4) end if e.x<CX-10 then e.dead=true end
end
function U.door(e)
 if P.gr and not P.dead and ov(P,e) and mode=="play" then local n=LV[LI+1] mode=n and n.n==LN and "pass" or "clear" MT=0 snd("door") score=score+1000 end
end
function U.item(e)
 if e.grav then e.vy=min(3,e.vy+.12) if mvy(e,e.vy) then e.vy=0 end if e.tm>420 then e.dead=true end end
 if ov(P,e) and not P.dead then
  if e.t=="i_hp" then P.hp=min(8,P.hp+4) elseif e.t=="i_en" then EN=min(28,EN+14)
  elseif e.t=="d_hp" then P.hp=min(8,P.hp+1) elseif e.t=="d_en" then EN=min(28,EN+4)
  else local n=e.t=="i_w2" and 2 or 3 HV[n]=true WP=n EN=28 MSG={"ARMA: "..WNAME[n],130} end
  e.dead=true score=score+50 snd("item") spark(e.x+e.w/2,e.y+e.h/2,8,9,.8)
 end
end
-- chefes: entrada na arena e explosao final sao iguais para todos
function arena(e,d)
 if not ARENA and P.x>(L.w*8-240)+d then ARENA=true e.st="enter" e.k=0 MSG={BN[e.t],140} snd("groan") end
 e.k=(e.k or 0)+1 return ARENA
end
function dying(e,x,y,w,h)
 BW=0
 if e.k%6==0 then boom(x+rnd(w)-8,y+rnd(h)-8) snd("boom") SHK=4 end
 if e.k==150 then snd("bigb") SHK=24 for i=1,14 do boom(x+rnd(w)-8,y+rnd(h)-8) spark(x+w/2,y+h/2,6,i%2==0 and 9 or 8,3) end e.dead=true score=score+5000 mode="clear" MT=0 end
end
-- ESCAVADEIRA K-9: o nucleo so sofre dano com a comporta aberta
function U.boss(e)
 if not ARENA then e.x=L.w*8+20 end
 if not arena(e,44) then return end
 local fast=e.hp<DF.chefe/2 local R=L.w*8
 local function go(s) e.st=s e.k=0 end
 if e.st=="dying" then
  dying(e,e.x,e.y,50,46)
  return
 end
 if e.st=="enter" then e.x=e.x-.7 if e.k%12==0 then snd("tread",e.x) end if e.x<R-66 then go("wait") end return end
 e.open=e.st~="wait" and e.st~="move"
 if e.st=="wait" then if e.k>(fast and 28 or 50) then e.n=(e.n or 0)+1 e.tx=R-66-rnd(fast and 70 or 44) go("move") end
 elseif e.st=="move" then
  local d=e.tx-e.x e.x=e.x+max(-.8,min(.8,d)) if e.k%12==0 then snd("tread",e.x) end
  if abs(d)<1 then local o={"volley","wave","miss","beam"} go(o[(e.n-1)%4+1]) end
 elseif e.st=="volley" then
  if e.k==8 then snd("lock",e.x) end
  if e.k>=30 and e.k%(fast and 14 or 20)==0 and e.k<100 then local x,y=aim(e.x-8,e.y+17,2) ebul(e.x-8,e.y+17,x,y) ebul(e.x-8,e.y+17,x,y-.45) e.rc=5 snd("eshot",e.x) end
  if e.k>120 then go("wait") end
 elseif e.st=="wave" then
  if e.k==20 or e.k==(fast and 60 or 75) then local w=add("wave",e.x-4,e.y+36) w.vx=fast and -2.3 or -1.9 snd("slam") SHK=6 end
  if e.k>115 then go("wait") end
 elseif e.st=="miss" then
  if e.k==20 or e.k==50 or (fast and e.k==80) then local m=add("miss",e.x+32,e.y-10) m.vx=-.4 m.vy=-1.6 snd("spread") end
  if e.k>150 then go("wait") end
 elseif e.st=="beam" then
  if e.k==1 then snd("charge") end
  if e.k==45 or e.k==70 then snd("beam") end
  if e.k>45 and e.k<92 and ov(P,{x=CX,y=e.y+22,w=e.x+4-CX,h=9}) then damage(2,e.x) end
  if e.k>115 then go("wait") end
 end
 if e.rc and e.rc>0 then e.rc=e.rc-1 end
 if fast and T%9==0 then smoke(e.x+36,e.y-6,14) end
 if ov(P,{x=e.x,y=e.y+6,w=44,h=42}) then damage(2,e.x+20) P.x=min(P.x,e.x-10) end
end
-- DRAGA S-1: vive nos fossos. O borbulhar avisa de onde ela sai; so a boca aberta sofre dano
function U.draga(e)
 local R=L.w*8-240 local q,B=e.q or 1,L.pits
 local function px(i) local p=B[#B-2+i] return (p[1]+p[2]+1)*4 end -- os dois ultimos fossos sao os da arena
 local function go(s) e.st=s e.k=0 end
 if not e.sg then e.sg={} e.cx=px(2) e.cy=330 for i=1,8 do e.sg[i]={x=e.cx,y=330} end end
 if not arena(e,30) then return end
 local fast=e.hp<e.mx/2
 e.open=false
 if e.st=="dying" then e.open=true e.cy=min(e.cy+.12,246) dying(e,e.cx-22,e.cy-18,44,40)
 elseif e.st=="enter" then e.cy=330 if e.k>110 then e.n=0 go("wait") end
 elseif e.st=="wait" then -- escondida: escolhe o fosso e o golpe
  if e.k==1 then
   e.n=e.n+1 local o={"lob","jump","jato","jump"} e.nx=o[(e.n-1)%4+1]
   e.q=abs(P.x-px(1))>abs(P.x-px(2)) and 1 or 2 if e.nx=="jump" then e.q=3-e.q end
   e.cx=px(e.q) e.cy=330 for _,g in ipairs(e.sg) do g.x=e.cx g.y=330 end
  end
  if e.k>12 then if e.k%4==0 then spark(e.cx-14+rnd(28),258,2,12,1) smoke(e.cx-14+rnd(28),256,11) end if e.k%16==0 then snd("splash",e.cx) end end
  if e.k>(fast and 46 or 62) then go(e.nx) snd("fall",e.cx) spark(e.cx,256,20,12,2.2) SHK=4 end
 elseif e.st=="lob" or e.st=="jato" then
  if e.k<150 then e.cy=e.cy+(229+sin(e.k*.07)*3-e.cy)*.09 else e.cy=e.cy+min(3.2,(e.k-150)*.12) end
  if e.k<56 then e.f=P.x+5>e.cx and 1 or -1 end
  e.open=e.k>34 and e.k<150
  if e.st=="lob" then
   if e.k>=56 and e.k<=(fast and 122 or 100) and (e.k-56)%22==0 then local g=add("glob",e.cx+e.f*20-4,e.cy-6) g.vy=-2.7 g.vx=max(-2,min(2,(P.x+1-g.x+P.vx*18)/52)) e.f=P.x+5>e.cx and 1 or -1 snd("spread",e.cx) e.rc=5 end
  else
   if e.k==50 then snd("charge") end if e.k>=84 and e.k<126 and e.k%10==4 then snd("beam") end
   if e.k>=84 and e.k<126 and ov(P,{x=e.f>0 and e.cx+16 or R,y=e.cy-6,w=e.f>0 and R+240-e.cx-16 or e.cx-16-R,h=9}) then damage(2,e.cx) end
  end
  if e.k>182 then go("wait") end
 elseif e.st=="jump" then
  local a,b=px(e.q),px(3-e.q) local t=e.k/(fast and 58 or 66) local function arc(t) t=max(0,min(1,t)) return a+(b-a)*t,290-420*t*(1-t) end
  if t<=1 then e.f=b>a and 1 or -1 e.cx,e.cy=arc(t) else if e.cy<300 then spark(b,256,20,12,2.2) snd("splash",b) SHK=4 end e.cy=330 end
  for i,g in ipairs(e.sg) do g.x,g.y=arc(t-i*.066) end -- o corpo passa pelo mesmo arco
  if e.k>(fast and 96 or 112) then e.jn=(e.jn or 0)+1 if fast and e.jn%2==1 then e.q=3-e.q e.k=0 e.cx=px(e.q) for _,g in ipairs(e.sg) do g.x=e.cx g.y=330 end else e.jn=0 go("wait") end end
 end
 if e.rc and e.rc>0 then e.rc=e.rc-1 end
 local y=e.cy+8
 for i,g in ipairs(e.sg) do
  if e.st~="jump" then g.x=g.x+(e.cx-(e.f or 1)*(i<3 and 9 or 5)+sin(T*.05+i)*2-g.x)*.2 g.y=y+i*14-6 end
  if e.st~="dying" and g.y<262 and ov(P,{x=g.x-8,y=g.y-8,w=16,h=16}) then damage(1,g.x) end
 end
 e.x=e.cx-15 e.y=e.cy-12
 if e.st~="dying" and e.cy<262 and ov(P,e) then damage(2,e.cx) end
end
-- bolha de acido: sobe, cai e respinga
function U.glob(e)
 e.w=8 e.h=8 e.vy=e.vy+.1 e.x=e.x+e.vx e.y=e.y+e.vy
 if e.tm%5==0 then smoke(e.x+4,e.y+4,11) end
 if ov(P,e) then damage(1,e.x+4) e.dead=true end
 if sol(e.x+4,e.y+8) or e.y>268 then e.dead=true snd("splash",e.x) end
 if e.dead then spark(e.x+4,e.y+4,10,12,1.3) end
end
-- metal derretido: cai em arco e deixa uma brasa no chao
function U.lava(e)
 e.w=8 e.h=8 e.vy=min(3.4,e.vy+.1) e.x=e.x+e.vx e.y=e.y+e.vy
 if e.tm%4==0 then spark(e.x+4,e.y+4,1,8,.5) end
 if ov(P,e) then damage(1,e.x+4) end
 if e.vy>0 and sol(e.x+4,e.y+8) then e.dead=true add("brasa",e.x-3,(e.y+8)//8*8-6) snd("steam",e.x) spark(e.x+4,e.y+4,8,9,1.3) elseif e.x<CX-10 or e.y>CY+140 then e.dead=true end
end
function U.brasa(e)
 e.w=14 e.h=6 if e.tm%9==0 then smoke(e.x+2+rnd(10),e.y,14) end
 if e.tm<76 and ov(P,{x=e.x+2,y=e.y+1,w=10,h=5}) then damage(1,e.x+7) end if e.tm>90 then e.dead=true end
end
function U.sucata(e)
 e.x=e.x+e.vx if ov(P,{x=e.x+3,y=e.y+3,w=10,h=10}) then damage(1,e.x+20) end if e.x<CX-20 then e.dead=true end
end
-- CADINHO F-2: anda e bate o martelo. A grade da fornalha fica alta: so pulando ou da plataforma
function U.cadinho(e)
 local R=L.w*8-240 local fast=e.hp<e.mx/2 local function go(s) e.st=s e.k=0 end
 if not ARENA then e.x=R+252 e.y=186 e.p=0 end
 if not arena(e,40) then return end
 e.open=e.st~="wait" and e.st~="walk" and e.st~="enter"
 if e.st=="dying" then dying(e,e.x+10,e.y+8,50,50) return end
 if e.st=="enter" or e.st=="walk" then
  local d=e.st=="enter" and R+150-e.x or e.tx-e.x e.x=e.x+max(-.75,min(.75,d)) e.p=e.p*.9
  if e.k%18==0 then snd("slam",e.x) end
  if abs(d)<1 then if e.st=="enter" then e.n=0 go("wait") else local o={"mart","pour","mart","rain"} go(o[(e.n-1)%4+1]) end end
 elseif e.st=="wait" then if e.k>(fast and 26 or 46) then e.n=e.n+1 e.tx=R+96+rnd(56) go("walk") end
 elseif e.st=="mart" then -- e.p: -1 martelo erguido, 1 no chao
  local k=(e.k-1)%64+1 if k<40 then e.p=max(-1,e.p-.05) elseif k<48 then e.p=min(1,e.p+.27) else e.p=max(0,e.p-.04) end
  if k==12 then snd("winch",e.x) end
  if k==47 then local w=add("wave",e.x-8,236) w.vx=fast and -2.2 or -1.9 snd("slam") SHK=7 for i=1,6 do smoke(e.x-8+rnd(20),246) end end
  if k>=43 and k<54 and ov(P,{x=e.x-12,y=214,w=26,h=34}) then damage(2,e.x+14) end
  if e.k>=(fast and 128 or 64) then go("cool") end
 elseif e.st=="cool" then if e.k>34 then go("wait") end
 elseif e.st=="pour" then
  local i=(e.k-30)//15 if e.k>=30 and (e.k-30)%15==0 and i<(fast and 4 or 3) then local g=add("lava",e.x+22,e.y+6) g.vy=-2.4 g.vx=max(-2.6,min(1,(P.x+({0,-34,30,0})[i+1]-g.x)/66)) snd("spread",e.x) end
  if e.k>124 then go("wait") end
 elseif e.st=="rain" then
  if e.k==1 then snd("groan") SHK=6 end
  if e.k==18 then e.rn={} for i=1,5 do e.rn[i]=max(R+6,min(R+232,P.x+(i-3)*36+rnd(8)-4)) end end
  if e.k>18 and e.k<62 and e.k%5==0 then for _,x in ipairs(e.rn) do spark(x+4,166,1,9,.4) end end
  if e.k>=62 and (e.k-62)%9==0 and e.rn[(e.k-62)//9+1] then local g=add("lava",e.rn[(e.k-62)//9+1],164) g.vy=.4 end
  if e.k>150 then go("wait") end
 end
 if ov(P,{x=e.x+16,y=e.y+14,w=42,h=50}) then damage(2,e.x+30) P.x=min(P.x,e.x+4) end
end
-- TURBINA V-3: voa. A grade abre quando ela atira ou sopra; na investida, abaixe
function U.turbina(e)
 local R=L.w*8-240 local fast=e.hp<e.mx/2 local function go(s) e.st=s e.k=0 end
 if not ARENA then e.cx=R+280 e.cy=50 e.sp=.1 end
 local r=arena(e,40) e.x=e.cx-22 e.y=e.cy-25 if not r then return end
 local function vai(x,y,v) e.cx=e.cx+max(-v,min(v,(x-e.cx)*.08)) e.cy=e.cy+max(-v,min(v,(y-e.cy)*.08)) end
 e.open=(e.st=="rajada" or e.st=="sopro") and e.k>24 BW=0
 e.sp=e.sp+((e.st=="sopro" and .5 or e.st=="dash" and .4 or .16)-e.sp)*.05 e.an=(e.an or 0)+e.sp
 if e.tm%14==0 then snd("rotor",e.cx) end
 if e.st=="dying" then e.open=true e.cy=min(e.cy+.15,86) dying(e,e.cx-26,e.cy-26,52,52) return end
 if e.st=="enter" then vai(R+192,58,1.2) if e.k>110 then e.n=0 go("wait") end
 elseif e.st=="wait" then vai(R+192,58+sin(e.k*.08)*6,1.6) if e.k>(fast and 34 or 54) then e.n=e.n+1 local o={"rajada","dash","sopro","dash"} go(o[(e.n-1)%4+1]) end
 elseif e.st=="rajada" then
  vai(R+194,82,1.6)
  if e.k==40 then snd("lock",e.cx) end
  if e.k==56 or e.k==96 or fast and e.k==136 then local x,y=aim(e.cx-14,e.cy,1) local a=math.atan(y,x) for i=-1,1 do ebul(e.cx-14,e.cy,cos(a+i*.45)*1.6,sin(a+i*.45)*1.6) end snd("eshot",e.cx) end
  if e.k>(fast and 170 or 138) then go("wait") end
 elseif e.st=="sopro" then
  vai(R+198,80,1.6) if e.k==20 or e.k==90 then snd("whoosh") end
  if e.k>30 and e.k<200 then BW=-.5 if e.k%(fast and 32 or 40)==0 then local alto=rnd()<.5 local j=add("sucata",R+242,alto and 79 or 97) j.vx=-2.3 snd("crash",j.x) end end
  if e.k>236 then go("wait") end
 elseif e.st=="dash" then
  local v=fast and 3.3 or 2.7
  if e.k<50 then vai(R+202,68,1.6) e.cx=e.cx+(e.k>20 and rnd(3)-2 or 0) if e.k==14 then snd("charge") end
  elseif not e.vt then e.cy=68 e.cx=max(R+34,e.cx-v) if e.cx<=R+34 then e.vt=e.k SHK=3 end
  elseif e.k>e.vt+34 then e.cx=min(R+194,e.cx+v) if e.cx>=R+194 then e.vt=nil go("wait") end end
  if e.k%5==0 and e.k>50 then smoke(e.cx+26,e.cy+rnd(20)-10) end
 end
 if ov(P,{x=e.cx-22,y=e.cy-25,w=44,h=50}) then damage(2,e.cx) end
end
-- TECELA E-4: pendurada no cabo. Cai em cima, estende fios eletricos, balanca e solta crias
function U.tecela(e)
 local R=L.w*8-240 local fast=e.hp<e.mx/2 local function go(s) e.st=s e.k=0 end
 if not ARENA then e.cx=R+150 e.sy=-70 end
 local r=arena(e,40) e.x=e.cx-20 e.y=e.sy+6 if not r then return end
 local function vai(x,y,v) e.cx=e.cx+max(-v,min(v,(x-e.cx)*.1)) e.sy=e.sy+max(-v,min(v,(y-e.sy)*.1)) end
 e.open=false
 if e.st=="dying" then e.open=true if e.sy<64 then e.sy=min(64,e.sy+1.4) end dying(e,e.cx-24,e.sy+2,48,44) return end
 if e.st=="enter" then vai(R+150,16,1.1) if e.k%16==0 then snd("winch",e.cx) end if e.k>120 then e.n=0 go("wait") end
 elseif e.st=="wait" then vai(max(R+40,min(R+200,P.x+(P.x-R>120 and -70 or 70))),18+sin(e.k*.09)*4,1.3) if e.k>(fast and 30 or 50) then e.n=e.n+1 local o={"queda","teia","queda","bal","cria"} go(o[(e.n-1)%5+1]) end
 elseif e.st=="queda" then
  if e.k<44 then vai(max(R+12,min(R+228,P.x+5)),14,2.6) if e.k%8==0 then snd("winch",e.cx) end
  elseif e.k==44 then snd("lock",e.cx)
  elseif e.k>64 and not e.po then e.vy=e.vy+.35 e.sy=e.sy+e.vy if e.sy>=64 then e.sy=64 e.vy=0 e.po=e.k snd("slam") SHK=9 for i=1,8 do smoke(e.cx-24+rnd(48),110) end end
  elseif e.po then local t=e.k-e.po e.open=t<(fast and 62 or 80) if not e.open then e.sy=e.sy-1.5 if t%10==0 then snd("winch",e.cx) end if e.sy<=18 then e.po=nil go("wait") end end end
 elseif e.st=="teia" then
  vai(R+120,30,1.6) e.open=e.k>20
  if e.k==30 then local x=P.x+5 e.fi={x,x-58,x+58} if fast then e.fi[4]=x-116 e.fi[5]=x+116 end end
  if e.k>30 and e.k<76 and e.k%8==0 then snd("relay",e.cx) end
  if e.k>=76 and e.k<126 then if e.k%7==0 then snd("arc",e.cx) end for _,x in ipairs(e.fi) do if ov(P,{x=x-3,y=16,w=6,h=96}) then damage(2,x) end end end
  if e.k>150 then e.fi=nil go("wait") end
 elseif e.st=="bal" then
  local a=.95 local t=e.k<50 and a or a*cos((e.k-50)*(fast and .064 or .055)) local x,y=R+120+sin(t)*96,-45+cos(t)*96
  if e.k<50 then vai(x,y,2.4) if e.k==20 then snd("charge") end else e.cx=x e.sy=y if e.k%24==0 then snd("whoosh") end end
  if e.k>50+6.283*2/(fast and .064 or .055) then go("wait") end
 elseif e.st=="cria" then
  vai(R+120,24,1.6) e.open=e.k>16
  if e.k==40 or e.k==64 or fast and e.k==88 then local n=0 for _,o in ipairs(ES) do if o.t=="crawler" then n=n+1 end end if n<3 then local c=add("crawler",e.cx-7+(P.x>e.cx and -34 or 34),58) snd("chitter",e.cx) c.f=P.x>c.x and 1 or -1 end end
  if e.k>130 then go("wait") end
 end
 if ov(P,{x=e.cx-20,y=e.sy+6,w=40,h=40}) then damage(2,e.cx) end
end
-- onde o tiro pega: 1 fere, 2 bate na couraca
BH={}
function BH.boss(e,s)
 if s.x>e.x+4 and s.x<e.x+26 and s.y>e.y+17 and s.y<e.y+42 then return e.open and 1 or 2 end
 if s.x>e.x+14 and s.x<e.x+50 and s.y>e.y and s.y<e.y+48 then return 2 end
end
function BH.cadinho(e,s)
 local x,y=s.x-e.x,s.y-e.y if x>20 and x<50 and y>20 and y<42 then return e.open and 1 or 2 end
 if x>20 and x<58 and y>10 and y<62 then return 2 end
end
function BH.turbina(e,s)
 local x,y=abs(s.x-e.cx),abs(s.y-e.cy) if x<22 and y<19 then return e.open and 1 or x<14 and 2 end
 if x*x+y*y<780 then return e.open and x>14 and y<19 and 1 or 2 end
end
function BH.tecela(e,s)
 local x,y=abs(s.x-e.cx),s.y-e.sy if x<16 and y>20 and y<46 then return e.open and 1 or 2 end
 if x<20 and y>8 and y<=20 then return 2 end
end
function BH.draga(e,s)
 if e.cy>262 then return end
 if abs(s.x-e.cx)<19 and abs(s.y-e.cy)<15 then return e.open and s.vx*e.f<0 and 1 or 2 end
 for _,g in ipairs(e.sg) do if abs(s.x-g.x)<9 and abs(s.y-g.y)<9 then return 2 end end
end

KO={miss=1,wave=1,glob=1,lava=1,brasa=1,sucata=1,crawler=1} -- somem quando o chefe cai
function hurt(e,d)
 e.hp=e.hp-d e.fl=4 snd("ping",e.x)
 if e.hp>0 then return end
 if e.boss then e.st="dying" e.k=0 e.open=true EB={} for _,o in ipairs(ES) do if KO[o.t] then o.dead=true end end return end
 e.dead=true boom(e.x+e.w/2,e.y+e.h/2) if e.t=="sent" then boom(e.x+e.w/2+3,e.y+4) end
 spark(e.x+e.w/2,e.y+e.h/2,12,14,1.8) spark(e.x+e.w/2,e.y+e.h/2,6,8,1.4) snd("boom",e.x) SHK=max(SHK,3)
 score=score+({crawler=100,drone=150,sent=300,turret=250,stalk=350,mine=120,guard=500,miss=50})[e.t]
 local r=rnd() if e.t~="miss" and r<DF.drop then local i=add((r<DF.drop*.65 or not (HV[2] or HV[3])) and "d_hp" or "d_en",e.x+3,e.y) i.w=8 i.h=8 i.item=true i.grav=true i.vy=-1.5 end
end

function upents()
 if FC>0 then FC=FC-1 end
 for i=1,#ES do local e=ES[i]
  if e.boss or abs(e.x-CX-120)<190 and abs(e.y-CY-68)<125 then
   e.tm=e.tm+1 if e.fl>0 then e.fl=e.fl-1 end
   if e.item then U.item(e) elseif U[e.t] then U[e.t](e) end
   if e.foe and not e.boss and e.t~="miss" and not e.dead and ov(P,e) then if e.t=="mine" then e.k=99 end damage(1,e.x+e.w/2) end
   if e.foe and e.t~="drone" and e.t~="miss" and not e.boss then for _,q in ipairs(L.pits) do if e.x+6>q[1]*8 and e.x+6<q[2]*8+8 and e.y+e.h>q[3]+4 and e.y<q[3]+40 and e.t~="mine" and not e.wall then e.dead=true if not q[4] then spark(e.x+6,q[3],10,12,1.5) snd(LN==3 and "crash" or "splash") end end end end
  end
 end
 sweep(ES)
 for _,s in ipairs(SH) do
  s.x=s.x+s.vx s.y=s.y+s.vy s.l=s.l-1
  if s.l<=0 or s.x<CX-6 or s.x>CX+246 then s.dead=true
  elseif sol(s.x,s.y) then s.dead=true spark(s.x-s.vx,s.y,3,9,.8) snd("clink",s.x)
  else for _,e in ipairs(ES) do
   if e.foe and not e.dead and not s.dead and not s.h[e] then
    if e.boss then local r=ARENA and e.st~="dying" and BH[e.t](e,s)
     if r then s.dead=true if r==1 then hurt(e,s.d) spark(s.x,s.y,4,8) else snd("clink",s.x) spark(s.x,s.y,3,5,.9) end end
    elseif s.x>e.x-3 and s.x<e.x+e.w+3 and s.y>e.y-2 and s.y<e.y+e.h+1 and e.t=="guard" and e.st~="aim" and s.k~=3 and s.vx*e.f<0 then s.dead=true snd("clink",s.x) spark(s.x,s.y,4,5,1) e.sh=4
    elseif s.x>e.x-3 and s.x<e.x+e.w+3 and s.y>e.y-2 and s.y<e.y+e.h+1 then
     hurt(e,s.d) spark(s.x,s.y,4,9) s.h[e]=true if s.k~=3 then s.dead=true end
    end
   end
  end end
 end
 sweep(SH)
 for _,b in ipairs(EB) do
  b.x=b.x+b.vx b.y=b.y+b.vy b.t=b.t+1
  if sol(b.x,b.y) then b.dead=true spark(b.x,b.y,3,8,.7) elseif b.x<CX-20 or b.x>CX+260 or b.y>CY+150 or b.y<CY-20 then b.dead=true
  elseif not P.dead and b.x>P.x-1 and b.x<P.x+11 and b.y>P.y and b.y<P.y+P.h then damage(b.d,b.x-b.vx*9) b.dead=true end
 end
 sweep(EB)
end

---------------------------------------------------------------- CENA
D={}
function D.crawler(e,x,y) ms("crawl"..(e.tm//7%2),x-1,y-2,e.f<0 and 1 or 0) end
function D.drone(e,x,y) ms("drone"..(e.tm//3%2),x-1,y-1) local k=e.tm%DF.tdrone if e.go and k>100 and k<125 and k%4<2 then circ(x+7,y+12,2,9) end end
function D.sent(e,x,y)
 local fl=e.f<0 and 1 or 0 local sx=e.f>0 and x-3 or x-9
 ms(e.st=="aim" and "s_aim" or "s_walk"..floor(e.an or 0),sx,y-2,fl)
 if e.st=="aim" and e.k<22 and e.k%4<2 then pix(x+6+e.f*14,y+9,9) end
 if e.mz and e.mz>0 then flash(x+6+e.f*17,y+9) end
end
function flash(x,y) circ(x,y,3,9) circ(x,y,1,5) line(x-5,y,x+5,y,9) line(x,y-3,x,y+3,8) end
function D.turret(e,x,y)
 if e.wall then local a,b=e.wall==0 and x-7 or x+8,y-4 rect(a,b,14,5,0) rect(a,b+1,14,3,13) line(a,b+1,a+13,b+1,14) end
 local m=math.sqrt((e.ax or 0)^2+(e.ay or 1)^2)+.01 local a,b=(e.ax or 0)/m,(e.ay or 1)/m
 ms("turret",x-1,y)
 for _,i in ipairs{-2,2,-1,0,1} do line(x+7+a*3+b*i,y+8+b*3-a*i,x+7+a*11+b*i,y+8+b*11-a*i,abs(i)==2 and 0 or i==0 and 14 or i==-1 and 5 or 13) end
end
function D.jet(e,x,y)
 rect(x,y-3,9,3,13) line(x,y-3,x+8,y-3,14) rect(x+2,y-3,5,2,0)
 if e.on then local k=e.tm%140-90 local h=min(42,k*8) for i=0,h do local w=1.5+i/11 local o=sin(i*.22-T*.5)*(1+i*.03) local yy=y-4-i if i<h*.7 then line(x+4-w*.6+o,yy,x+4+w*.6+o,yy,5) end for j=-1,1,2 do local q=x+4+o+j*w pix(q,yy,14) if (i*5+T)%7<4 then pix(q+j,yy,14) pix(q-j,yy,(i+T//2)%3==0 and 13 or 14) end if (i*3+T)%11<3 then pix(q+j*3,yy,13) end end end end
end
function D.press(e,x,y)
 local p=y+floor(e.py or 8)
 rect(x+5,y,6,p-y,0) rect(x+6,y,4,p-y,14) line(x+6,y,x+6,p,5) line(x+9,y,x+9,p,13)
 rect(x,p,16,16,0) rect(x+1,p+1,14,10,13) line(x+1,p+1,x+14,p+1,5) line(x+1,p+1,x+1,p+10,14)
 for i=0,13 do for j=0,2 do pix(x+1+i,p+12+j,(i+j)//3%2==0 and 8 or 0) end end
 rect(x+4,p+4,8,3,0) line(x+5,p+5,x+10,p+5,e.tm%150>62 and e.tm%4<2 and 8 or 6)
end
function D.arc(e,x,y)
 local b=y+e.fy-e.y
 for _,q in ipairs{y,b-5} do rect(x-1,q,11,5,0) rect(x,q,9,4,13) line(x,q,x+8,q,14) rect(x+3,q+1,3,2,e.on and 5 or 6) end
 if e.on then local px=x+4 for yy=y+4,b-6,6 do local nx=yy>=b-12 and x+4 or x+rnd(9)-1 local y2=min(b-5,yy+6) line(px-1,yy,nx-1,y2,3) line(px+1,yy,nx+1,y2,4) line(px,yy,nx,y2,5) px=nx end
 elseif e.tm%130>50 and T%6<2 then line(x+4,y+4,x+3+rnd(3),y+12,4) line(x+4,b-5,x+3+rnd(3),b-13,4) end
end
function D.stalk(e,x,y)
 if e.st==nil or e.st=="hang" or e.st=="warn" then
  ms("stalkh",x-2+(e.st=="warn" and e.k%4//2 or 0),y,e.f<0 and 1 or 0)
  if e.st=="warn" and e.k%6<3 then rect(x+8,y+5,4,2,9) end
 else ms(e.st=="leap" and "stalk1" or "stalk0",x-2,y-4+(e.st=="rest" and e.k>40 and 1 or 0),e.f<0 and 1 or 0) end
end
function D.mine(e,x,y) ms(e.k and e.k%8<4 and "mine1" or e.tm%50<6 and "mine1" or "mine0",x-2,y-2) if e.k and e.k%8<4 then circb(x+6,y+6,9+e.k//5,8) end end
function D.guard(e,x,y)
 local fl=e.f<0 and 1 or 0 local a=e.st=="aim"
 ms(a and "s_aim" or "s_walk"..floor(e.an or 0),e.f>0 and x-3 or x-9,y-2,fl)
 if a then if e.k<24 and e.k%4<2 then pix(x+6+e.f*14,y+9,9) end ms("shield",x+2-e.f*7,y,fl) else ms("shield",x+2+e.f*(e.sh and 8 or 9),y-1,fl) end
 e.sh=e.sh and e.sh>1 and e.sh-1 or nil
 if e.mz and e.mz>0 then flash(x+6+e.f*17,y+9) end
end
function D.junk(e,x,y) ms("junk",x,y,e.tm//6%2) end
-- ventilador de parede: helice girando atras da cena
function D.fan(e,x,y)
 local r=e.a circ(x,y,r+3,0) circb(x,y,r+3,11) circb(x,y,r+1,10)
 for i=0,4 do local a=T*.11+i*1.2566 local c,s,c2,s2=cos(a),sin(a),cos(a+.62),sin(a+.62) tri(x+c*4,y+s*4,x+c*r,y+s*r,x+c2*r,y+s2*r,10) line(x+c*4,y+s*4,x+c*r,y+s*r,11) end
 for i=-1,1 do line(x+i*r*.55,y-r*(i==0 and 1 or .8),x+i*r*.55,y+r*(i==0 and 1 or .8),0) end
 circ(x,y,5,11) circ(x,y,3,10) pix(x-1,y-2,12)
end
-- helices deitadas: no fundo dos fossos e nas grades que sopram para cima
function rotor(x,y,w)
 for i=0,w//32 do local a=x+i*32 if a+31<=x+w then
  local h=floor(abs(cos(T*.3+i*1.3))*14)+1 rect(a+13,y+1,6,7,0) rect(a+14,y+1,4,7,13) line(a+14,y+1,a+14,y+7,14)
  rect(a+16-h,y-1,h*2,2,14) line(a+16-h,y-1,a+15+h,y-1,5) pix(a+16-h,y,8) pix(a+15+h,y,8) end end
end
function winds(cx,cy)
 for _,q in ipairs(L.wind) do
  local x,y,w,h=q[1]*8-cx,q[3]*8-cy,(q[2]-q[1]+1)*8,(q[4]-q[3]+1)*8
  if x<240 and x+w>0 and y<136 and y+h>0 then
   local up=q[6]>0
   if q[6]>=30 and sol(q[1]*8+4,q[4]*8+12) then rect(x+1,y+h,w-2,9,0) line(x,y+h+9,x+w-1,y+h+9,11) rotor(x,y+h+2,w) for i=0,w-4,4 do line(x+i,y+h,x+i+2,y+h,12) end end
   for i=1,min(30,w*h//340+3) do
    local a,b=(i*53+i*i*7)%w,(i*37+i*i*11)%h local v=1+i%3*.4
    if up then b=floor(b-T*(q[6]>=30 and 2.6 or .9)*v)%h else a=floor(a+T*q[5]*.05*v)%w end
    local sx,sy=x+a,y+b if not sol(sx+cx,sy+cy) then if up then line(sx,sy,sx,min(sy+4+i%3*2,y+h-1),i%3==0 and 12 or 11) else line(sx,sy,sx+5+i%3*3,sy,i%3==0 and 12 or 11) end end
   end
  end
 end
end
function D.lamp(e,x,y) if e.off then rect(x+3,y+3,10,2,13) else for j=0,24,3 do for i=-j//3,j//3 do if (i+j//3)%2==0 then local px=x+8+i*3 if pix(px,y+6+j)==0 then pix(px,y+6+j,1) end end end end end end
function D.miss(e,x,y) ms("missile",x-2,y-1,e.vx<0 and 1 or 0) pix(e.vx<0 and x+14 or x-2,y+3,T%4<2 and 9 or 8) end
function D.wave(e,x,y) for i=0,3 do local h=6+(T//2+i)%3*3 line(x+i*2,y+12,x+i*2+2,y+12-h,i%2==0 and 9 or 5) line(x+i*2+1,y+12,x+i*2+1,y+14-h,8) end end
function D.item(e,x,y)
 if e.w==8 then if e.tm>330 and e.tm%6<3 then return end rect(x,y,8,8,0) rectb(x,y,8,8,14) if e.t=="d_hp" then rect(x+3,y+2,2,4,7) rect(x+2,y+3,4,2,7) else line(x+4,y+2,x+2,y+4,9) line(x+2,y+4,x+5,y+3,5) line(x+5,y+3,x+3,y+5,9) end
 else ms(e.t,x,y+(e.tm//24%2)-1) if e.tm%50<4 then line(x+3,y+1,x+12,y+1,5) end end
end
function D.boss(e,x,y)
 if not ARENA then return end
 local by=y-8+(e.st=="move" and e.k//4%2 or 0) local bx=x-10+(e.rc or 0)
 local cx,cy=bx+24,by+34
 ms("boss",bx,by)
 if e.fl>0 then white(false) end
 if e.open or e.st=="dying" then
  local p=e.st=="beam" and min(3,e.k/15) or (T//6)%3 circ(cx,cy,6,6) circ(cx,cy,5,7) circ(cx,cy,3+p*.6,8) circ(cx-1,cy-1,2,e.fl>0 and 5 or 9)
 else rect(cx-6,cy-6,13,13,0) for i=0,3 do rect(cx-6,cy-6+i*3,13,2,13) line(cx-6,cy-6+i*3,cx+6,cy-6+i*3,14) end end
 if e.st=="beam" then
  if e.k<=45 then if e.k%4<2 then line(0,cy,cx-7,cy,8) end
  elseif e.k<92 then local h=4+T%2 rect(0,cy-h,cx-6,h*2,7) rect(0,cy-h+1,cx-6,h*2-2,8) rect(0,cy-2,cx-6,4,9) rect(0,cy-1,cx-6,2,5) end
 end
 if e.rc and e.rc>2 then flash(bx-3,by+25) end
end
function haste(x,y,a,b) local h=abs(a-x)>abs(b-y) for i=-3,3 do local c=abs(i)==3 and 0 or i==-2 and 5 or i<1 and 14 or 13 if h then line(x,y+i,a,b+i,c) else line(x+i,y,a+i,b,c) end end end
function brasa(x,y,r,k) circ(x,y,r+1,6) circ(x,y,r,7) circ(x,y,r-2+k*.4,8) circ(x-1,y-1,max(1,r-3),9) end -- nucleo dos chefes
function D.lava(e,x,y) circ(x+4,y+4,4,7) circ(x+4,y+4,3,8) circ(x+3,y+3,1,9) line(x+4,y+4,x+4-e.vx*3,y+4-e.vy*3,8) end
function D.brasa(e,x,y) for i=0,12,2 do local h=(e.tm>76 and 1 or 2)+(T//4+i*3)%3 rect(x+i,y+6-h,2,h,i%4==0 and 8 or 7) if h>2 then pix(x+i,y+6-h,9) end end end
function D.sucata(e,x,y) ms("junk",x,y,e.tm//5%2) end
function D.cadinho(e,x,y)
 if not ARENA then return end
 y=y+((e.st=="walk" or e.st=="enter") and e.k//6%2 or 0) ms("cadinho",x,y)
 if e.open then brasa(x+38,y+31,5,T//5%4) for i=0,4 do line(x+31+i*4,y+25,x+31+i*4,y+37,0) end else for i=0,3 do rect(x+30,y+26+i*3,17,2,13) line(x+30,y+26+i*3,x+46,y+26+i*3,14) end end
 -- braco e martelo: e.p de -1 (erguido) a 1 (no chao)
 local p=e.p or 0 local ax,ay,hx,hy=x+(p<0 and 42-p*6 or 42-p*14),y+(p<0 and 2+p*4 or 2+p*20),x+(p<0 and 11-p*14 or 11-p*12),y+(p<0 and 14+p*20 or 14+p*36)
 haste(x+58,y+17,ax,ay) haste(ax,ay,hx+2,hy-7) circ(ax,ay,3,0) circ(ax,ay,2,14) ms("martelo",hx-10,hy-9) circ(x+58,y+18,4,0) circ(x+58,y+18,3,13) pix(x+57,y+17,14)
end
function D.turbina(e,x,y)
 if not ARENA then return end
 local cx,cy=x+22,y+25 ms("turbina",cx-30,cy-32)
 for i=0,4 do local a=e.an+i*1.2566 local c,s,c2,s2=cos(a),sin(a),cos(a+.75),sin(a+.75) tri(cx+c*6,cy+s*6,cx+c*20,cy+s*20,cx+c2*20,cy+s2*20,13) line(cx+c*6,cy+s*6,cx+c*20,cy+s*20,14) end
 ms("cubo",cx-12,cy-12) if e.fl>0 then white(false) end
 if e.open then brasa(cx,cy,5,T//5%4) else circ(cx,cy,5,13) for i=-1,1 do line(cx-4,cy+i*3,cx+4,cy+i*3,0) end end
 if BW~=0 then for i=1,14 do local b=(i*47+T*(3+i%3))%240 line(240-b,20+i*37%90,246-b+i%3*4,20+i*37%90,i%3==0 and 12 or 11) end end
 if e.st=="dash" and e.k<50 and e.k%6<3 then line(0,93,cx-26,93,8) end
end
function D.tecela(e,x,y)
 if not ARENA then return end
 local cx,sy=x+20,y-6 local px,py=e.st=="bal" and e.k>49 and 120 or cx,0 line(px,py,cx-1,sy+4,14) line(px+1,py,cx,sy+4,13)
 local ap=e.po and 1 or 0 for k=-1,1,2 do for i=0,2 do
  local a,b=cx+k*12,sy+18+i*5 local jx,jy=cx+k*(34+i*7),sy-6+i*13+sin(T*.08+i)*2 local fx,fy=cx+k*(46+i*3-i*i*3),min(111,sy+24+i*16+sin(T*.08+i+k)*2)
  if ap==1 then jx,jy,fx,fy=cx+k*(30+i*7),sy+2+i*8,cx+k*(38+i*9),111 end
  for w=-1,2 do local c=w==0 and 14 or w==1 and 13 or 0 line(a,b+w,jx,jy+w,c) line(jx+w,jy,fx+w,fy,c) end circ(jx,jy,3,0) circ(jx,jy,2,14) end end
 ms("tecela",cx-28,sy) if e.fl>0 then white(false) end
 if e.open then brasa(cx,sy+33,5,T//5%4) else rect(cx-8,sy+29,17,9,13) for i=0,2 do line(cx-8,sy+29+i*3,cx+8,sy+29+i*3,14) end end
 if e.st=="queda" and e.k>40 and not e.po and e.k%6<3 then line(cx-20,sy+46,cx-20,111,8) line(cx+20,sy+46,cx+20,111,8) end
 if e.fi then local cc=floor(CX) for _,q in ipairs(e.fi) do local a=q-cc
  if e.k<76 then if e.k%6<3 then line(a,16,a,111,4) end elseif e.k<126 then local px=a for yy=16,106,6 do local nx=yy>100 and a or a+rnd(7)-4 line(px-1,yy,nx-1,yy+6,3) line(px+1,yy,nx+1,yy+6,4) line(px,yy,nx,yy+6,5) px=nx end end end end
end
function tapa(c,x,y) map(c,L.y0+31,3,3,x,y,15) end
function D.glob(e,x,y) circ(x+4,y+4,4,0) circ(x+4,y+4,3,11) circ(x+4,y+4,2,12) pix(x+3,y+3,5) line(x+4,y+4,x+4-e.vx*3,y+4-e.vy*3,12) end
function D.draga(e,x,y)
 if not ARENA or not e.sg then return end
 local ox,oy=x-e.x,y-e.y local fl=(e.f or -1)>0 and 1 or 0 local cx,cy=e.cx+ox-(e.f or 1)*(e.rc or 0),e.cy+oy
 for i=#e.sg,1,-1 do local g=e.sg[i] if g.y+oy<150 then if i==#e.sg then ms("cauda",g.x+ox-8,g.y+oy-8,fl) else ms("gomo",g.x+ox-12,g.y+oy-12,fl) end end end
 if cy<160 then
  ms("draga",cx-(fl==1 and 28 or 20),cy-20,fl)
  local mx=cx+(fl==1 and 4 or -4) if e.fl>0 then white(false) end
  if e.open then local p=e.st=="jato" and min(3,e.k/28) or T//6%3 circ(mx,cy,5,6) circ(mx,cy,4,7) circ(mx,cy,2+p*.6,8) circ(mx-1,cy-1,1,e.fl>0 and 5 or 9) else circ(mx,cy,5,0) line(mx-5,cy,mx+5,cy,14) line(mx,cy-6,mx,cy+6,13) end
  if e.st=="jato" and e.k<126 then local a=mx+(fl==1 and 8 or -8) local b=fl==1 and 240 or 0
   if e.k>50 and e.k<84 then if e.k%4<2 then line(a,cy,b,cy,4) end
   elseif e.k>=84 then local l,w,h=min(a,b),abs(b-a),4+T%2 rect(l,cy-h,w,h*2,2) rect(l,cy-h+1,w,h*2-2,3) rect(l,cy-2,w,4,4) rect(l,cy-1,w,2,5) for i=1,6 do pix(l+(i*37+T*7)%w,cy-h-1+i%2*(h*2+2),4) end end end
 end
 -- a borda do fosso e o acido ficam na frente do corpo
 local cc,yy=floor(CX),floor(CY) for i=#L.pits-1,#L.pits do local q=L.pits[i] local a=q[1]*8-cc acid(a,(q[2]-q[1]+1)*8,q[3]-yy) tapa(q[1]-3,a-24,248-yy) tapa(q[2]+1,(q[2]+1)*8-cc,248-yy) end
end
function drawplayer()
 local p=P if p.dead or (p.inv>0 and p.inv%6<3 and mode=="play") then return end
 local n="h_idle"
 if p.dk then n="h_duck" elseif not p.gr then n="h_jump" elseif abs(p.vx)>.3 then n="h_run"..floor(p.an) end
 local cy=floor(CY) local x,y=floor(p.x)-floor(CX),floor(p.y+p.h-24)-cy
 ms(n,p.f==0 and x-4 or x-10,y+(p.dk and 0 or 0),p.f)
 if p.mz and p.mz>0 then flash(x+5+(p.f==0 and 17 or -17),(p.dk and p.y+5 or p.y+9)-cy) end
end
function acid(x,w,s) rect(x,s,w,14,10) for i=0,w-1 do local h=sin(i*.35+T*.06)+sin(i*.13-T*.04) pix(x+i,s-1+floor(h+.5),h>.6 and 12 or 11) if (i*7+T//9)%23==0 then line(x+i,s+4,x+i+3,s+4,11) end end end
function scene()
 cls(0)
 local cx,cy=floor(CX),floor(CY) local ox,oy=floor(cx*.4)%480,floor(cy*.4+EO)%136
 local tx=ox//8 local n=min(31,60-tx)
 for j=0,1 do local y=j*136-oy if y<136 then
  map(L.f0+tx,102,n,17,-(ox%8),y) if n<31 then map(L.f0,102,31-n,17,n*8-(ox%8),y) end
 end end
 -- acido no fundo dos fossos
 for _,q in ipairs(L.pits) do local x,w,s=q[1]*8-cx,(q[2]-q[1]+1)*8,q[3]-cy
  if q[4] then elseif LN==3 then if x<240 and x+w>0 and s<140 and s>-20 then rect(x,s+1,w,16,0) rotor(x,s+2,w) end
  elseif x<240 and x+w>0 and s<140 and s>-20 then acid(x,w,s)
   if T%26==0 then smoke(q[1]*8+rnd(w),q[3]-2,11) end end
 end
 if RD and RD.st==2 then drawride(RD) else map(cx//8,L.y0+cy//8,min(31,240-cx//8),min(L.rides[1] and 17 or 18,34-cy//8),-(cx%8),-(cy%8),15) end
 for _,r in ipairs(RS) do cables(r,cx) end
 -- esteiras em movimento
 if LN==2 then for _,r in ipairs{14,31} do local y=r*8-cy if y>-8 and y<136 then for i=0,30 do local tx=cx//8+i if tx<240 and fget(mget(tx,L.y0+r),2) then local x=tx*8-cx for j=0,1 do pix(x+(j*4-T//2)%8,y,5) end end end end end end
 if RD then for _,o in ipairs(RD.q) do if o.k<34 and o.k%8<5 and o[1]~="turret" then local x=o[2]+(o[1]=="junk" and 8 or 6) tri(x-4,15,x+4,15,x,20,o[1]=="junk" and 8 or 9) end end print(string.format("-%d M",(RD.i==1 and 180 or 420)+(RD.y or 0)//32),200,16,14,true,1,true) end
 for pass=1,2 do for _,e in ipairs(ES) do if (pass==1)==(not e.foe) and e.x>CX-70 and e.x<CX+260 and e.y>CY-110 and e.y<CY+150 then
  local f=e.item and D.item or D[e.t]
  if f then if e.fl>0 then white(true) end f(e,floor(e.x)-cx,floor(e.y)-cy) if e.fl>0 then white(false) end end
 end end end
 drawplayer() winds(cx,cy)
 for _,s in ipairs(SH) do local x,y=floor(s.x)-cx,floor(s.y)-cy local g=s.vx>0 and 1 or -1
  if s.k==1 then line(x-4*g,y,x+2*g,y,8) line(x-2*g,y,x+3*g,y,9) pix(x+3*g,y,5) line(x-g,y-1,x+g,y-1,9)
  elseif s.k==2 then circ(x,y,2,8) circ(x,y,1,9) pix(x,y,5)
  else line(x-14*g,y,x+4*g,y,5) line(x-12*g,y-1,x+2*g,y-1,7) line(x-12*g,y+1,x+2*g,y+1,7) end end
 for _,b in ipairs(EB) do local x,y=floor(b.x)-cx,floor(b.y)-cy circ(x,y,3,0) circ(x,y,2,b.t%6<3 and 7 or 8) pix(x,y,5) pix(x-1,y,9) end
 for _,p in ipairs(PT) do pix(p.x-cx,p.y-cy,p.l<5 and 13 or p.c) end
 for _,b in ipairs(BM) do ms("boom"..b.t//5,b.x-8-cx,b.y-8-cy) end
 -- agua rasa por cima de tudo
 for _,q in ipairs(L.water) do local a,b,s=max(0,q[1]*8-cx),min(239,q[2]*8+7-cx),q[3]-cy
  if a<b and s<136 then
   for k=q[1],q[2] do local x=k*8-cx if x>-8 and x<240 and not sol(k*8+4,q[3]+4) then
    for y=s+2,s+9,2 do line(x,y,x+7,y,10) end
    for i=x,x+7 do local w=i+cx local h=sin(w*.21+T*.05)+sin(w*.09-T*.031) pix(i,s+floor(h*.6+.5),h>.9 and 12 or 11) if (w*5+T//7)%31==0 then line(i,s+5,i+3,s+5,11) end end
   end end
  end
 end
end
function hud()
 rect(0,0,240,12,0) line(0,12,239,12,11)
 print("VIDA",3,3,14,true) for i=0,7 do local x=30+i*5 if i<P.hp then rect(x,2,4,7,P.hp<3 and T%20<10 and 6 or 7) line(x,2,x+3,2,8) line(x,8,x+3,8,6) else rect(x,2,4,7,13) end end
 local wn=WP==1 and "PULSO" or WP==2 and "DISP." or "PERF." print(wn,78,3,P.wm and 5 or 4,true)
 rectb(110,3,30,5,13) if EN>0 then rect(111,4,EN,3,9) end
 print(string.format("%06d",score),150,3,5,true)
 print("x"..max(0,lives),222,3,14,true) rect(211,2,8,7,3) rect(213,4,6,2,8) line(211,2,218,2,4)
 if ARENA and BOSS and BOSS.st~="enter" then rect(60,126,120,8,0) rectb(60,126,120,8,14) rect(62,128,floor(116*max(0,BOSS.hp)/BOSS.mx),4,7) line(62,128,62+floor(115*max(0,BOSS.hp)/BOSS.mx),128,8) end
 if MSG then MSG[2]=MSG[2]-1 if MSG[2]%8>1 or MSG[2]<80 then local w=tlen(MSG[1]) rect(116-w//2,36,w+8,11,0) ctr(MSG[1],39,9) end if MSG[2]<=0 then MSG=nil end end
end

---------------------------------------------------------------- TELAS
mode="title" MT=0
STORY={"2091. O SUBSOLO 9 PAROU","DE RESPONDER.","","AS M{AQUINAS CONTINUAM","TRABALHANDO L{A EMBAIXO.","","NINGU{EM SABE PARA QUEM."}
FIM={"A ESCAVADEIRA PAROU.","","O SUBSOLO 9 EST{A EM SIL^ENCIO.","","QUASE.","","AINDA H{A ALGO BATENDO","DO OUTRO LADO DA PAREDE."}
function typed(s,y,t)
 local n=0 for i=1,#s do local k=min(#s[i],t-n) if k>0 then txt(s[i]:sub(1,k),24,y+i*11,i==#s and 9 or 12) end n=n+#s[i]+6 end return t>=n
end
MU={} MD={}
function MU.title() if hit(4) or hit(5) then mode="story" MT=0 snd("door") end end
function MD.title()
 PN=1 cls(0) local fx=T*.25%480 fx=floor(fx) local n=min(31,60-fx//8) map(fx//8,102,n,17,-(fx%8),0) if n<31 then map(0,102,31-n,17,n*8-fx%8,0) end
 rect(0,24,240,48,0) line(0,24,239,24,11) line(0,71,239,71,10)
 big("SUBSOLO",14,33,4,{5,12,12,11,11,10}) big("9",190,28,7,{9,8,7,7,6})
 map(2,14,16,2,0,112) map(2,14,16,2,128,112) rect(0,118,240,18,0) ms("h_idle",30,88) ms("s_aim",186,88,1) ms("crawl"..T//9%2,140,97,1)
 if T%50<34 then ctr("APERTE Z PARA DESCER",84,5) end
 ctr("Z PULAR  X ATIRAR  A TROCAR",120,14) ctr("@2026 by GonzagaBrothers",129,12)
 if HI>0 then ctr("RECORDE "..string.format("%06d",HI),14,9) end
end
function MU.story() if MT%2==0 and MT<290 and rnd()<.6 then snd("key") end if MT>12 and (hit(4) or hit(5)) then newgame() end end
function MD.story() cls(0) if typed(STORY,14,MT//2) and T%50<34 then ctr("Z",122,14) end end
function MU.card() if MT==1 then snd("thud") end if MT>110 or (MT>20 and hit(4)) then mode="play" MT=0 MSG=nil FD=4 end end
function MD.card() cls(0) ctr("SETOR "..LN,52,14) big(L.name:gsub("[{~^}]",""),120-tlen(L.name),62,2,{5,12,11}) line(60,80,180,80,10) accents(L.name,120-tlen(L.name),62) end
function accents(s,x,y) for i=1,#s do local k=s:sub(i,i) if k=="{" then line(x+4,y-2,x+6,y-4,5) line(x+5,y-2,x+7,y-4,5) elseif k=="~" then line(x+1,y-2,x+3,y-4,5) line(x+3,y-4,x+6,y-2,5) line(x+6,y-2,x+8,y-4,5) elseif k=="}" then line(x+4,y+12,x+5,y+13,11) line(x+5,y+13,x+3,y+15,11) else x=x+12 end end end
function MU.play() upplayer() if mode~="play" then return end upride() upents() upcam() upfx() end
function MD.play() scene() hud() end
-- passagem para a segunda parte do setor: leva a vida e as armas
function MU.pass() P.vx=0 P.inv=0 upfx() if MT>12 then FT=4 end if MT>40 then local h=P.hp loadlv(LI+1) P.hp=h mode="play" MSG={"SETOR "..LN.." - PARTE "..L.pt,110} end end
function MD.pass() scene() hud() end
function MU.clear()
 MSG=nil
 P.vx=0 P.inv=0 upfx() for _,e in ipairs(ES) do if e.boss then U[e.t](e) end end
 if MT>90 then FT=4 end
 if MT>125 then FT=0 if LI<#LV then loadlv(LI+1) else mode="win" MT=0 FD=4 rec() end end
end
function MD.clear() scene() hud() if MT%10<8 then ctr(LI<#LV and "SETOR LIMPO" or "ALVO DESTRU{IDO",50,5) end end
function rec() if score>HI then HI=score pmem(0,HI) end end
function MU.over() if MT==1 then rec() snd("groan") end if MT>40 and (hit(4) or hit(5)) then lives=3 score=0 loadlv(LI) end end
function MD.over() cls(0) big("SINAL PERDIDO",42,46,2,{8,7,6}) ctr("PONTOS "..string.format("%06d",score),72,14) if MT>40 and T%50<34 then ctr("Z PARA VOLTAR AO SETOR "..LN,96,5) end end
function MU.win() if MT%2==0 and MT<310 and rnd()<.6 then snd("key") end if MT==330 or MT==352 or MT==374 then CX=0 snd("thud") end if MT>400 and (hit(4) or hit(5)) then maps(1) mode="title" MT=0 end end
function MD.win() cls(0) if typed(FIM,6,MT//2) then ctr("PONTOS "..string.format("%06d",score),118,14) end end

function step() T=T+1 MT=MT+1 pad() fade() MU[mode]() if SHK>0 then SHK=SHK-1 end end
function draw()
 MD[mode]() setpal()
 poke(0x3FF9,SHK>0 and rnd(3)-2 or 0) poke(0x3FFA,SHK>0 and rnd(3)-2 or 0)
end
function TIC() step() draw() sndtick() end
--@EXTRA@
