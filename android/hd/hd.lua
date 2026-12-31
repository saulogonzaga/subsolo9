-- VERSAO HD: em vez de pintar a tela do TIC-80, o jogo anota os comandos de desenho na memoria de video.
-- O app (web/hd.js) le essa lista a cada quadro e desenha em alta resolucao, com relevo, luz e brilho.
do
local N,M,E,Y,B,nl=448,false,1,0,0,0 -- posicao na lista, mudo, brilha, camada (1 = atras do cenario, 2 = heroi), sprite que brilha, luzes
local function w(v) v=v//1 poke(N,v&255) poke(N+1,v>>8&255) N=N+2 end
local function op(k,c,x,y,z,q,e) if M or N>16200 then return end poke(N,k|(e or E)<<4|Y<<5) poke(N+1,c//1&255) N=N+2 w(x) if y then w(y) end if z then w(z) end if q then w(q) end end
function map(a,b,c,d,x,y,k) op(1,k and 1 or 0,a|b<<8,c|d<<8,x,y) end
function spr(i,x,y,k,s,f) op(2,f or 0,i,x,y,nil,B) end
-- pontos vizinhos (agua, acido) viram uma fila so: um byte por ponto em vez de seis
local rx,ry,rn,rh,re=0,0,0,0,0
function pix(x,y,c)
 if not c or M then return 6 end x=x//1 y=y//1
 if N==rn and x==rx+1 and E|Y<<1==re and abs(y-ry)<8 and N-rh<250 then poke(N,(y-ry+8)<<4|c) N=N+1 poke(rh+1,N-rh-6)
 else rh=N op(15,1,x,y) if N==rh then return 6 end poke(N,8<<4|c) N=N+1 ry=y re=E|Y<<1 end
 rx=x rn=N return 6
end
function line(x,y,a,b,c) op(4,c,x,y,a,b) end
function rect(x,y,a,b,c) op(5,c,x,y,a,b) end
function rectb(x,y,a,b,c) op(6,c,x,y,a,b) end
function circ(x,y,r,c) op(7,c,x,y,r) end
function circb(x,y,r,c) op(8,c,x,y,r) end
function tri(a,b,c,d,e,f,k) op(9,k,a,b,c,d) op(10,k,e,f) end
function white(on) op(11,on and 1 or 0,0) end
function cls() end function clip() end
local function text(k,s,x,y,c,z) if M or N>16100 then return end op(k,c,x,y,z,#s) for i=1,#s do poke(N,s:byte(i)) N=N+1 end end
function print(s,x,y,c,f,z) s=tostring(s) text(12,s,x,y,c,z or 1) return #s*6*(z or 1) end
function txt(s,x,y,c) text(12,s,x,y,c,1) end
function big(s,x,y,z,c) if mode~="card" then text(13,s,x,y,c[1]<<4|c[#c],z) end end
function accents(s,x,y) text(13,s,x,y,5<<4|11,2) end
function tapa(c,x,y) op(5,255,x,y,24,24) end -- esconde o corpo da draga atras da borda do fosso
local ms0=ms function ms(n,x,y,f) B=n:sub(1,4)=="boom" and 1 or 0 ms0(n,x,y,f) B=0 end
local function quiet(t,k) local f=t[k] t[k]=function(...) local e=E E=0 f(...) E=e end end
for _,k in ipairs{"turret","press","jet","item","lamp"} do quiet(D,k) end quiet(_G,"cables")
local fan=D.fan D.fan=function(...) E=0 Y=1 fan(...) E=1 Y=0 end
local dp=drawplayer function drawplayer() Y=2 dp() Y=0 end
local hud0=hud function hud() M=true hud0() M=false if MSG and (MSG[2]%8>1 or MSG[2]<80) then text(14,MSG[1],0,0,9,1) end end
-- luzes: tipo (0 lampada, 1 comum), posicao na tela, alcance, cor, forca
local function lt(t,x,y,r,a,b,c,i) if nl>=32 or x<-r or x>240+r or y<-r or y>136+r then return end
 local p=N N=64+nl*12 w(x) w(y) poke(N,t) poke(N+1,r) poke(N+2,a) poke(N+3,b) poke(N+4,c) poke(N+5,min(255,i*100)//1) N=p nl=nl+1 end
local mz=0
local function lights()
 nl=0 local cx,cy=floor(CX),floor(CY)
 if P then mz=P.mz and P.mz>0 and 1 or mz*.8 if mz>.08 then local g=P.f==0 and 1 or -1 lt(1,P.x+5+g*17-cx,(P.dk and P.y+5 or P.y+9)-cy,46,255,190,90,1.5*mz) end end
 for _,e in ipairs(ES) do local x,y=e.x-cx,e.y-cy
  if e.t=="lamp" then if not e.off then lt(0,x+8,y+5,90,255,204,122,1.9) end
  elseif e.t=="boss" and ARENA then
   if e.st=="beam" and e.k>45 and e.k<92 then for a=0,x,38 do lt(1,a,y+26,46,255,150,90,1) end elseif e.st=="beam" then lt(1,x+14,y+26,50,255,120,50,e.k/40) elseif e.open then lt(1,x+14,y+26,34,255,110,50,.9) end
   if e.rc and e.rc>2 then lt(1,x-10,y+17,44,255,190,90,1.4) end
  elseif e.t=="draga" and ARENA and e.cy then
   local a,b,g=e.cx-cx,e.cy-cy,e.f or 1
   if e.open and b<140 then lt(1,a+g*6,b,34,255,120,50,.9) end
   if e.st=="wait" then lt(1,a,122,40,130,255,190,min(1,e.k/40)) elseif e.st=="jato" and e.k>50 and e.k<126 then for i=20,240,40 do lt(1,a+g*i,b,40,120,180,255,e.k<84 and .3 or 1.1) end end
  elseif e.t=="cadinho" and ARENA then
   if e.open then lt(1,x+38,y+31,36,255,120,50,1) end lt(1,x+36,y+2,44,255,170,80,.7)
   if e.st=="rain" and e.k>18 and e.k<62 then for _,q in ipairs(e.rn) do lt(1,q+4-cx,164-cy,26,255,140,60,.4+e.k/90) end end
  elseif e.t=="turbina" and ARENA then lt(1,x+22,y+25,e.open and 44 or 24,255,120,50,e.open and 1.1 or .5) if e.st=="dash" and e.k<50 then lt(1,x-6,y+25,46,255,90,50,e.k/40) end
  elseif e.t=="tecela" and ARENA then
   lt(1,x+20,y+14,80,150,190,230,.55)
   if e.open then lt(1,x+20,y+27,36,255,120,50,1) end
   if e.fi then for _,q in ipairs(e.fi) do if e.k<76 then lt(1,q-cx,106,26,120,180,255,e.k/90) elseif e.k<126 then for i=26,110,42 do lt(1,q-cx,i,44,110,170,255,1.1+T*7%5*.08) end end end end
  elseif e.t=="lava" then lt(1,x+4,y+4,32,255,150,60,1.1)
  elseif e.t=="brasa" then if e.tm<80 then lt(1,x+7,y+2,30,255,130,50,.8) end
  elseif e.t=="glob" then lt(1,x+4,y+4,28,130,255,190,.8)
  elseif e.t=="arc" and e.on then for a=8,e.fy-e.y,30 do lt(1,x+4,y+a,40,110,170,255,1.1+T*7%5*.08) end
  elseif e.t=="mine" and e.k and e.k%8<4 then lt(1,x+6,y+6,34,255,90,50,1)
  elseif e.t=="wave" then lt(1,x+4,y+6,34,255,190,90,1.1)
  elseif e.t=="miss" then lt(1,x+6,y+3,28,255,150,70,1)
  elseif e.mz and e.mz>0 then lt(1,x+6+e.f*17,y+9,40,255,180,90,1.3)
  elseif e.item then lt(1,x+e.w/2,y+e.h/2,18,255,220,150,.4) end
 end
 for _,b in ipairs(BM) do lt(1,b.x-cx,b.y-cy,62,255,170,80,1.7*(1-b.t/16)) end
 for _,s in ipairs(SH) do if s.k==3 then lt(1,s.x-cx,s.y-cy,36,255,120,110,1.1) elseif s.k==2 then lt(1,s.x-cx,s.y-cy,26,255,160,70,.6) else lt(1,s.x-cx,s.y-cy,28,255,190,90,.8) end end
 for _,b in ipairs(EB) do lt(1,b.x-cx,b.y-cy,28,255,80,50,.9) end
 -- os fossos tem luz propria, para nunca sumirem no escuro
 for _,q in ipairs(L.pits) do if not q[4] then for x=q[1]*8+16,q[2]*8+8,32 do if LN==3 then lt(1,x-cx,q[3]-cy,26,255,120,60,.45) else lt(1,x-cx,q[3]-cy-3,30,130,255,190,.5) end end end end
end
local MODE={title=0,story=1,card=2,play=3,pass=3,clear=4,over=5,win=6} local fr=0
local MG={0x53,0x39,0x48,0x44,0xA7,0x5C,0xE3,0x1B}
local draw0=draw
function draw()
 N=448 E=1 Y=0 M=false draw0() local n=N
 local pl=mode=="play" or mode=="clear" or mode=="pass" if pl then lights() else nl=0 end
 fr=fr+1 local b=BOSS and ARENA and BOSS.st~="enter" and max(0,BOSS.hp)*200//BOSS.mx or 255
 N=8 w(fr) w(fr>>16) w(n) poke(14,nl)
 local pp=P and pl and not P.dead
 for i,v in ipairs{MODE[mode],P and P.hp or 0,WP or 1,EN or 0,max(0,lives or 0),score and score&255 or 0,score and score>>8&255 or 0,score and score>>16&255 or 0,b,LN or 1,P and P.wm and 1 or 0,pp and 1 or 0,pp and P.f or 0} do poke(15+i,v//1) end
 N=32 w(pp and P.x+5-floor(CX) or 0) w(pp and (P.dk and P.y+P.h-15 or P.y+P.h-19)-floor(CY) or 0)
 w(P and P.x or 0)
 -- sobras da camera, do heroi e do fundo em 1/256 de pixel: o app desliza as camadas sem degraus
 local function fr8(v) return v*256//1 end local a,b,c,d,e,f=0,0,0,0,0,0
 if pl then local cx,cy=floor(CX),floor(CY) a=CX-cx b=CY-cy e=CX*.4-floor(cx*.4) f=CY*.4+EO-floor(cy*.4+EO) if pp then c=P.x-floor(P.x) if not P.gr then d=P.y+P.h-floor(P.y+P.h) end end end
 w(fr8(a)) w(fr8(b)) w(fr8(c)) w(fr8(d)) w(fr8(e)) w(fr8(f))
 poke(50,BOSS and ({draga=1,cadinho=2,turbina=3,tecela=4})[BOSS.t] or 0)
 for i=1,8 do poke(i-1,MG[i]) end
end
end
