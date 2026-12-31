-- title:  SUBSOLO 9
-- author: GonzagaBrothers
-- desc:   A dark NES-style run-and-gun.
-- script: lua
-- saveid: subsolo9
-- Setas: andar / abaixar   Z: pular   X: atirar   A: trocar arma
-- Abaixar + pular desce das plataformas.

SP={
h_idle={24,{256,0,0,257,8,0,258,0,8,259,8,8,260,16,8,261,0,16,262,8,16,}},
h_run0={24,{263,0,0,264,8,0,265,0,8,266,8,8,267,16,8,268,0,16,269,8,16,}},
h_run1={24,{263,0,0,264,8,0,265,0,8,266,8,8,267,16,8,270,0,16,271,8,16,}},
h_run2={24,{256,0,0,257,8,0,272,0,8,273,8,8,260,16,8,274,0,16,275,8,16,}},
h_run3={24,{263,0,0,264,8,0,265,0,8,266,8,8,267,16,8,276,0,16,277,8,16,}},
h_run4={24,{263,0,0,264,8,0,265,0,8,266,8,8,267,16,8,278,0,16,279,8,16,}},
h_run5={24,{256,0,0,257,8,0,280,0,8,281,8,8,260,16,8,282,0,16,283,8,16,}},
h_jump={24,{256,0,0,257,8,0,280,0,8,284,8,8,260,16,8,285,0,16,286,8,16,}},
h_duck={24,{287,0,0,288,8,0,289,0,8,290,8,8,291,0,16,292,8,16,293,16,16,}},
s_walk0={24,{294,0,0,295,8,0,296,0,8,297,8,8,298,16,8,299,0,16,300,8,16,}},
s_walk1={24,{301,0,0,302,8,0,303,0,8,304,8,8,305,16,8,306,0,16,307,8,16,}},
s_walk2={24,{294,0,0,295,8,0,296,0,8,297,8,8,298,16,8,308,0,16,309,8,16,}},
s_walk3={24,{301,0,0,302,8,0,310,0,8,311,8,8,305,16,8,312,0,16,313,8,16,}},
s_aim={24,{301,0,0,302,8,0,314,0,8,315,8,8,305,16,8,316,0,16,317,8,16,}},
crawl0={16,{318,0,0,319,8,0,320,0,8,321,8,8,}},
crawl1={16,{318,0,0,319,8,0,322,0,8,323,8,8,}},
stalk0={16,{324,0,0,325,8,0,326,0,8,327,8,8,}},
stalk1={16,{328,0,0,329,8,0,330,0,8,331,8,8,}},
stalkh={16,{332,0,0,333,8,0,334,0,8,335,8,8,}},
drone0={16,{336,0,0,337,8,0,338,0,8,339,8,8,}},
drone1={16,{340,0,0,341,8,0,342,0,8,343,8,8,}},
turret={16,{344,0,0,345,8,0,346,0,8,347,8,8,}},
mine0={16,{348,0,0,349,8,0,350,0,8,351,8,8,}},
mine1={16,{352,0,0,353,8,0,354,0,8,355,8,8,}},
shield={8,{356,0,0,357,0,8,358,0,16,}},
junk={16,{359,0,0,360,8,0,361,0,8,362,8,8,}},
boom0={16,{363,0,0,364,8,0,365,0,8,366,8,8,}},
boom1={16,{367,0,0,368,8,0,369,0,8,370,8,8,}},
boom2={16,{371,0,0,372,8,0,373,0,8,374,8,8,}},
i_hp={16,{375,0,0,376,8,0,377,0,8,378,8,8,}},
i_en={16,{379,0,0,380,8,0,381,0,8,382,8,8,}},
i_w2={16,{383,0,0,384,8,0,385,0,8,386,8,8,}},
i_w3={16,{387,0,0,388,8,0,389,0,8,390,8,8,}},
missile={16,{391,0,0,392,8,0,}},
draga={48,{393,8,0,394,16,0,395,24,0,396,32,0,397,40,0,398,0,8,399,8,8,400,16,8,401,24,8,402,32,8,403,40,8,404,0,16,405,8,16,406,16,16,407,24,16,408,32,16,409,40,16,410,0,24,411,8,24,412,16,24,413,24,24,414,32,24,415,40,24,416,8,32,417,16,32,418,24,32,419,32,32,420,40,32,}},
gomo={24,{421,0,0,422,8,0,423,16,0,424,0,8,425,8,8,426,16,8,427,0,16,428,8,16,429,16,16,}},
cauda={16,{430,0,0,431,8,0,432,0,8,433,8,8,}},
cadinho={72,{393,16,8,394,24,8,395,32,8,396,40,8,397,48,8,398,56,8,399,16,16,400,24,16,401,32,16,402,40,16,403,48,16,404,56,16,405,16,24,406,24,24,407,32,24,408,40,24,409,48,24,410,56,24,411,24,32,412,32,32,413,40,32,414,48,32,415,16,40,416,24,40,417,32,40,418,40,40,419,48,40,420,56,40,421,16,48,422,24,48,423,40,48,424,48,48,425,56,48,426,16,56,427,24,56,428,32,56,429,40,56,430,48,56,431,56,56,}},
martelo={24,{432,0,0,433,8,0,434,16,0,435,0,8,436,8,8,437,16,8,438,0,16,439,8,16,440,16,16,}},
turbina={64,{393,8,0,394,16,0,395,24,0,396,32,0,397,40,0,398,48,0,399,56,0,400,0,8,401,8,8,402,16,8,403,24,8,404,32,8,405,40,8,406,48,8,407,56,8,408,0,16,409,8,16,410,16,16,410,24,16,410,32,16,411,40,16,412,48,16,413,56,16,414,0,24,415,8,24,410,16,24,410,24,24,410,32,24,410,40,24,416,48,24,417,56,24,418,0,32,419,8,32,410,16,32,410,24,32,410,32,32,410,40,32,420,48,32,421,56,32,422,0,40,423,8,40,410,16,40,410,24,40,410,32,40,424,40,40,425,48,40,426,56,40,427,0,48,428,8,48,429,16,48,430,24,48,431,32,48,432,40,48,433,48,48,434,56,48,435,8,56,436,16,56,437,24,56,438,32,56,439,40,56,440,48,56,441,56,56,}},
cubo={24,{442,0,0,443,8,0,444,16,0,445,0,8,446,8,8,447,16,8,448,0,16,449,8,16,450,16,16,}},
tecela={56,{393,16,0,394,24,0,395,32,0,396,8,8,397,16,8,398,24,8,399,32,8,400,40,8,401,8,16,402,16,16,403,24,16,404,32,16,405,40,16,406,8,24,407,16,24,408,24,24,409,32,24,410,40,24,411,8,32,412,16,32,413,24,32,414,32,32,415,40,32,416,16,40,417,24,40,418,32,40,}},
boss={64,{393,40,0,394,48,0,395,8,8,396,16,8,397,24,8,398,32,8,399,40,8,400,48,8,401,56,8,402,0,16,403,8,16,404,16,16,405,24,16,406,32,16,407,40,16,408,48,16,409,56,16,410,0,24,411,8,24,412,16,24,413,24,24,414,32,24,415,40,24,416,48,24,417,56,24,418,8,32,419,16,32,420,24,32,421,32,32,422,40,32,423,48,32,424,56,32,425,0,40,426,8,40,427,16,40,428,24,40,429,32,40,430,40,40,431,48,40,432,56,40,433,0,48,434,8,48,435,16,48,436,24,48,437,32,48,438,40,48,439,48,48,440,56,48,}},
}
LV={
{n=1,pt=1,wind={},rides={},w=200,y0=0,f0=0,name="DRENAGEM",cps={{3,14},{62,14},{109,31},{134,31},{164,14},},pits={{129,132,260},{176,185,132},},water={{42,99,238},},zones={{150,161},{100,107},},e={
{"lamp",14,3,0},{"lamp",30,3,0},{"lamp",36,3,0},{"lamp",56,3,0},{"lamp",56,20,0},{"lamp",66,3,0},{"lamp",66,20,0},{"lamp",80,3,0},{"lamp",80,20,0},{"lamp",94,3,0},{"lamp",94,20,0},{"lamp",112,20,0},{"lamp",126,20,0},{"lamp",134,20,0},{"lamp",154,3,0},{"lamp",166,3,0},{"lamp",180,3,0},{"lamp",192,3,0},{"crawler",29,14,0},{"drone",56,6,0},{"i_hp",72,8,0},{"turret",77,3,0},{"sent",80,14,0},{"crawler",94,14,0},{"i_hp",43,31,0},{"sent",68,28,0},{"drone",74,23,0},{"i_w2",79,29,0},{"crawler",90,31,0},{"jet",114,31,0},{"jet",118,31,70},{"sent",125,31,0},{"crawler",136,31,0},{"crawler",145,31,0},{"drone",157,9,0},{"sent",171,14,0},{"drone",181,5,0},{"i_hp",187,14,0},{"sent",192,14,0},{"door",195,14,0},}},
{n=1,pt=2,wind={},rides={},w=240,y0=34,f0=0,name="DRENAGEM",cps={{3,14},{39,14},{74,31},{113,31},{149,14},{166,14},{200,31},},pits={{44,47,132},{53,56,132},{88,97,260},{160,163,132},{178,181,132},{217,221,260},{229,233,260},},water={{9,34,102},},zones={{62,71},{134,145},{188,197},},e={
{"lamp",4,3,0},{"lamp",14,3,0},{"lamp",24,3,0},{"lamp",36,3,0},{"lamp",50,3,0},{"lamp",58,3,0},{"lamp",76,20,0},{"lamp",90,20,0},{"lamp",102,20,0},{"lamp",116,20,0},{"lamp",128,20,0},{"lamp",148,3,0},{"lamp",158,3,0},{"lamp",166,3,0},{"lamp",178,3,0},{"lamp",200,20,0},{"lamp",212,20,0},{"lamp",224,20,0},{"lamp",235,20,0},{"i_hp",6,14,0},{"crawler",14,14,0},{"drone",23,5,0},{"crawler",29,11,0},{"sent",41,14,0},{"drone",50,5,0},{"turret",59,3,0},{"crawler",77,31,0},{"turret",86,20,0},{"i_en",102,28,0},{"sent",109,27,0},{"jet",115,31,0},{"jet",119,31,47},{"jet",123,31,94},{"sent",130,31,0},{"i_hp",126,31,0},{"drone",140,12,0},{"sent",156,14,0},{"drone",166,5,0},{"crawler",170,14,0},{"jet",176,14,0},{"turret",184,3,0},{"i_hp",208,31,0},{"i_en",211,31,0},{"draga",231,31,0},}},
{n=2,pt=1,wind={},rides={},w=220,y0=0,f0=0,name="FUNDI}C~AO",cps={{3,31},{64,31},{87,14},{133,14},{165,31},{188,31},},pits={{54,57,260},{168,185,260},},water={},zones={{66,84},{151,162},},e={
{"lamp",10,20,0},{"lamp",32,20,0},{"lamp",47,20,0},{"lamp",62,20,0},{"lamp",90,3,0},{"lamp",106,3,0},{"lamp",106,20,0},{"lamp",120,3,0},{"lamp",120,20,0},{"lamp",138,3,0},{"lamp",148,3,0},{"lamp",166,20,0},{"lamp",176,20,0},{"lamp",186,20,0},{"lamp",206,20,0},{"lamp",216,20,0},{"crawler",24,31,0},{"crawler",29,31,0},{"press",36,20,0},{"press",43,20,50},{"press",50,20,100},{"sent",62,31,0},{"jet",71,22,0},{"turret",81,3,0},{"press",97,3,0},{"sent",108,14,0},{"drone",119,6,0},{"crawler",121,14,0},{"i_hp",90,14,0},{"i_w3",102,31,0},{"crawler",110,31,0},{"crawler",118,31,0},{"i_en",122,31,0},{"sent",141,14,0},{"press",146,3,0},{"jet",154,24,40},{"drone",178,23,0},{"i_hp",187,31,0},{"turret",196,25,0},{"crawler",197,31,0},{"sent",208,31,0},{"door",213,31,0},}},
{n=2,pt=2,wind={},rides={},w=240,y0=34,f0=0,name="FUNDI}C~AO",cps={{3,31},{34,31},{56,31},{73,14},{103,14},{147,31},{169,31},{202,31},},pits={{36,45,260},{97,100,132},{152,165,260},},water={},zones={{59,70},{133,144},},e={
{"lamp",6,20,0},{"lamp",18,20,0},{"lamp",32,20,0},{"lamp",46,20,0},{"lamp",56,20,0},{"lamp",74,3,0},{"lamp",86,3,0},{"lamp",102,3,0},{"lamp",116,3,0},{"lamp",128,3,0},{"lamp",148,20,0},{"lamp",158,20,0},{"lamp",170,20,0},{"lamp",182,20,0},{"lamp",196,20,0},{"lamp",212,20,0},{"lamp",224,20,0},{"lamp",234,20,0},{"i_hp",7,31,0},{"press",13,20,0},{"press",19,20,50},{"press",25,20,100},{"crawler",31,31,0},{"drone",48,23,0},{"sent",52,31,0},{"jet",66,22,30},{"turret",68,3,0},{"crawler",84,14,0},{"press",89,3,0},{"drone",99,5,0},{"sent",107,14,0},{"press",111,3,0},{"press",115,3,60},{"i_en",120,12,0},{"sent",128,14,0},{"turret",141,3,0},{"drone",157,22,0},{"i_hp",160,27,0},{"press",174,20,0},{"press",180,20,75},{"crawler",178,31,0},{"sent",191,31,0},{"turret",199,20,0},{"i_hp",206,31,0},{"i_en",208,31,0},{"cadinho",232,31,0},}},
{n=3,pt=1,wind={{12,26,3,13,-55,0},{32,35,6,13,0,34},{56,67,8,17,0,34},{84,93,12,28,0,11},{101,116,20,33,60,0},{124,140,20,33,-50,0},{152,155,19,30,0,34},{160,163,7,21,0,34},{172,185,10,17,0,34},},rides={},w=200,y0=0,f0=0,name="VENTILA}C~AO",cps={{3,14},{49,14},{70,14},{96,31},{118,31},{144,31},{166,14},},pits={{56,67,132},{106,113,260},{130,132,260},{172,185,132},},water={},zones={{84,93},{152,163},},e={
{"lamp",8,3,0},{"lamp",28,3,0},{"lamp",40,3,0},{"lamp",52,3,0},{"lamp",72,3,0},{"lamp",72,20,0},{"lamp",80,3,0},{"lamp",80,20,0},{"lamp",98,20,0},{"lamp",118,20,0},{"lamp",122,20,0},{"lamp",146,20,0},{"lamp",166,3,0},{"lamp",190,3,0},{"fan",20,9,22},{"fan",50,9,20},{"fan",88,10,26},{"fan",109,26,22},{"fan",136,26,22},{"fan",157,15,26},{"crawler",17,14,0},{"sent",28,14,0},{"crawler",43,8,0},{"mine",50,6,0},{"mine",63,5,0},{"sent",79,14,0},{"i_hp",76,8,0},{"turret",86,3,0},{"i_en",74,26,0},{"crawler",79,26,0},{"crawler",99,31,0},{"mine",116,25,0},{"sent",121,31,0},{"turret",127,20,0},{"sent",138,31,0},{"i_hp",145,31,0},{"crawler",149,31,0},{"mine",157,16,0},{"mine",161,9,0},{"mine",176,7,0},{"mine",184,8,0},{"i_en",168,14,0},{"sent",191,14,0},{"door",195,14,0},}},
{n=3,pt=2,wind={{14,23,8,17,0,34},{30,42,3,13,50,0},{51,60,12,28,0,11},{66,80,20,33,-30,0},{100,103,22,30,0,34},{117,129,20,33,45,0},{141,144,19,30,0,34},{149,152,7,21,0,34},{163,176,10,17,0,34},{184,196,3,13,-50,0},},rides={},w=240,y0=34,f0=0,name="VENTILA}C~AO",cps={{3,14},{26,14},{48,14},{63,31},{83,31},{117,31},{138,31},{156,14},{179,14},{202,14},},pits={{14,23,132},{72,75,260},{121,125,260},{163,176,132},},water={},zones={{51,60},{141,152},},e={
{"lamp",8,3,0},{"lamp",26,3,0},{"lamp",34,3,0},{"lamp",46,3,0},{"lamp",64,20,0},{"lamp",84,20,0},{"lamp",96,20,0},{"lamp",118,20,0},{"lamp",132,20,0},{"lamp",158,3,0},{"lamp",180,3,0},{"lamp",198,3,0},{"lamp",212,3,0},{"lamp",224,3,0},{"lamp",236,3,0},{"fan",18,8,22},{"fan",56,14,26},{"fan",83,26,22},{"fan",112,22,16},{"fan",146,15,26},{"fan",172,8,20},{"i_hp",7,14,0},{"crawler",10,14,0},{"mine",19,5,0},{"sent",28,14,0},{"mine",40,6,0},{"crawler",46,14,0},{"turret",54,3,0},{"mine",58,14,0},{"sent",79,31,0},{"mine",90,25,0},{"crawler",95,31,0},{"i_en",98,31,0},{"sent",111,25,0},{"turret",118,20,0},{"mine",123,24,0},{"i_hp",131,31,0},{"sent",136,31,0},{"mine",146,15,0},{"mine",151,8,0},{"mine",167,7,0},{"mine",174,8,0},{"sent",181,14,0},{"crawler",194,14,0},{"mine",199,7,0},{"i_hp",206,14,0},{"i_en",208,14,0},{"turbina",230,8,0},}},
{n=4,pt=1,wind={},rides={50,120,},w=176,y0=0,f0=0,name="ELEVADOR",cps={{3,14},{46,14},{82,14},{116,14},{152,14},},pits={{91,94,132},{50,79,138,1},{120,149,138,1},},water={},zones={},e={
{"lamp",9,3,0},{"lamp",20,3,0},{"lamp",32,3,0},{"lamp",42,3,0},{"lamp",84,3,0},{"lamp",98,3,0},{"lamp",112,3,0},{"lamp",154,3,0},{"lamp",168,3,0},{"crawler",12,14,0},{"sent",19,14,0},{"crawler",29,14,0},{"i_en",24,10,0},{"guard",37,14,0},{"i_hp",44,14,0},{"drone",95,6,0},{"guard",101,14,0},{"sent",105,12,0},{"turret",110,3,0},{"i_hp",116,14,0},{"i_en",153,14,0},{"crawler",160,14,0},{"sent",165,14,0},{"door",170,14,0},}},
{n=4,pt=2,wind={},rides={90,},w=240,y0=34,f0=0,name="ELEVADOR",cps={{3,14},{33,14},{63,14},{84,14},{123,14},{147,14},{177,14},{200,14},},pits={{27,30,132},{56,60,132},{151,154,132},{170,174,132},{90,119,138,1},},water={},zones={},e={
{"lamp",9,3,0},{"lamp",24,3,0},{"lamp",36,3,0},{"lamp",52,3,0},{"lamp",66,3,0},{"lamp",82,3,0},{"lamp",122,3,0},{"lamp",138,3,0},{"lamp",148,3,0},{"lamp",166,3,0},{"lamp",180,3,0},{"lamp",198,3,0},{"i_hp",6,14,0},{"crawler",13,14,0},{"guard",23,14,0},{"drone",32,6,0},{"sent",38,14,0},{"turret",50,3,0},{"i_en",45,10,0},{"drone",58,5,0},{"guard",66,14,0},{"sent",74,14,0},{"i_hp",82,14,0},{"i_en",124,14,0},{"crawler",133,14,0},{"guard",141,14,0},{"drone",153,5,0},{"sent",161,12,0},{"turret",167,3,0},{"drone",172,6,0},{"crawler",180,14,0},{"guard",192,14,0},{"i_hp",205,14,0},{"i_en",208,14,0},{"tecela",228,6,0},}},
{n=5,pt=1,wind={},rides={},w=182,y0=0,f0=0,name="N{UCLEO",cps={{3,14},{36,12},{58,14},{76,31},{120,31},{147,31},},pits={{15,19,132},{31,34,132},{43,56,132},{104,117,260},},water={},zones={{65,74},},e={
{"lamp",8,3,0},{"lamp",26,3,0},{"lamp",38,3,0},{"lamp",60,3,0},{"lamp",78,20,0},{"lamp",92,20,0},{"lamp",120,20,0},{"lamp",128,20,0},{"lamp",142,20,0},{"lamp",160,20,0},{"lamp",172,20,0},{"arc",11,3,0},{"arc",24,3,60},{"stalk",28,3,0},{"sent",40,12,0},{"drone",50,5,0},{"turret",61,3,0},{"i_hp",59,14,0},{"press",82,20,0},{"stalk",89,20,0},{"arc",94,20,0},{"sent",99,31,0},{"drone",111,22,0},{"i_hp",119,31,0},{"arc",123,20,40},{"stalk",132,20,0},{"turret",139,20,0},{"sent",143,31,0},{"i_hp",148,31,0},{"stalk",156,20,0},{"sent",163,31,0},{"arc",169,20,0},{"door",175,31,0},}},
{n=5,pt=2,wind={},rides={},w=240,y0=34,f0=0,name="N{UCLEO",cps={{3,14},{27,14},{42,14},{59,14},{92,31},{112,31},{132,31},{150,31},{174,31},{201,31},},pits={{33,36,132},{44,57,132},{103,106,260},{134,147,260},{182,185,260},},water={},zones={{80,89},},e={
{"lamp",6,3,0},{"lamp",22,3,0},{"lamp",38,3,0},{"lamp",60,3,0},{"lamp",76,3,0},{"lamp",94,20,0},{"lamp",110,20,0},{"lamp",126,20,0},{"lamp",142,20,0},{"lamp",156,20,0},{"lamp",176,20,0},{"lamp",194,20,0},{"lamp",210,20,0},{"lamp",222,20,0},{"lamp",234,20,0},{"i_hp",6,14,0},{"arc",12,3,0},{"arc",17,3,65},{"sent",23,12,0},{"arc",40,3,30},{"drone",51,5,0},{"stalk",61,3,0},{"turret",67,3,0},{"sent",72,14,0},{"i_en",76,14,0},{"stalk",95,20,0},{"arc",100,20,0},{"sent",110,31,0},{"turret",119,20,0},{"arc",126,20,0},{"arc",130,20,65},{"drone",141,22,0},{"i_hp",142,27,0},{"press",153,20,0},{"press",158,20,50},{"press",163,20,100},{"crawler",169,31,0},{"stalk",178,20,0},{"guard",192,31,0},{"arc",197,20,0},{"i_hp",203,31,0},{"i_en",205,31,0},{"boss",230,31,0},}},
}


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


-- <TILES>
-- 000:ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 001:bbbbbbbbbaaaaaaabaaaaaaabaaa1aaabaaaaaaabaaaaaaabaaaaaaa00000000
-- 002:bbbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaa1aaa0aaaaaaa000000000
-- 003:bbbbbbbbbaaaaaaabaaaaaaabaaa1aaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 004:bbbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 005:01abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa1
-- 006:a1101010a1101010a1101010a1101010a1101010a1101010a1101010a1101010
-- 007:aaaaaaaa11111111111111111111111111111111111111111111111100000000
-- 008:aaaaaaa011111110111111101111111011111110111111101111111000000000
-- 009:0eeeeeee0ddddddd000000001119555511199999111111111111111100000000
-- 010:eeeeeee0ddddddd0000000005555911099999110111111101111111000000000
-- 011:0eeeeeee0ddddddd00000000a1195555a1199999a1101010a1101010a1101010
-- 012:eeeeeee0ddddddd00000000055559fff99999fffffffffffffffffffffffffff
-- 013:0eeeeeee0ddddddd00000000fff95555fff99999ffffffffffffffffffffffff
-- 014:cb0bbbb0cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaa0cb01aaa0cb0aaaa0cb000000
-- 015:bbbbbb0abaaaaa0abaaaaa0abaaa1a0abaaaaa0abaaaaa0abaaaaa0a0000000a
-- 016:00000000aaaaaaaabbbbbbbbaaaaaaaa11111111111111110000000000000000
-- 017:0abaaa100bbbbb100abaaa100abaaa100abaaa100abaaa100abaaa1001111110
-- 018:cb0bbbbbcb0aaaaacb0aaaaacb0a1aaacb0aaaaacb0aaaaacb0aaaaacb000000
-- 019:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaa1aa0aaaaaaa0a0000000a
-- 020:00000000bbbbbbbb1abbbaaa1abbbaaa1ab0baaa1abbbaaa1111111100000000
-- 021:00000000bbbbb111aa111010aa111010aa101010aa1110101111111100000000
-- 022:000000000aaaaaaa0a1111110a1b11110a1111110a1111110a11111c0a11111c
-- 023:00000000aaaaaaaa11111111111111111111111111111111cccccccccccccccc
-- 024:00000000aaaaaaa0111111101111b1101111111011111110cc111110cc111110
-- 025:000000000aaaaaaa0a1111110a1b11110a1111110a1aaaaa0a1000000a1aaaaa
-- 026:00000000aaaaaaa0111111101111b11011111110aaaaa11000000110aaaaa110
-- 027:0a11111c0a11111c0a1111110a11111c0a11111c0a11111c0a11111c0a11111c
-- 028:cccccccccc11111c1111111ccc11111ccc11111ccc11111ccccccccccccccccc
-- 029:cc111110cc111110cc111110cc111110cc111110cc111110cc111110cc111110
-- 030:ccccccccc0bbbbbbc0000000c0bbbbbbc0aa0000c0aaaaaac0000000ffffffff
-- 031:ccccccccbbbbbbbb00000000bbbbbbbb0000aaaaaaaaaaaa00000000ffffffff
-- 032:ccccccccbbbbbbbb00000000bbbbbbbbaaaa0000aaaaaaaa00000000ffffffff
-- 033:cccccccabbbbbb0a0000000abbbbbb0a0000aa0aaaaaaa0a0000000affffffff
-- 034:0a1000000a1aaaaa0a1000000a1000000a1b11110a1111110a11111100000000
-- 035:00000110aaaaa11000000110000001101111b110111111101111111000000000
-- 036:0a11111c0a1111110a1111110a1111110a1111110a1111110a1111110a11111c
-- 037:cccccccc111111cc111111cc111111cc11111111111111cc111111cccccccccc
-- 038:cc111110cc111110cc111110cc11111011111110cc111110cc111110cc111110
-- 039:000000000e5555550edddddd0edddddd0edddddd0edddddd0edddddd0edddddd
-- 040:0000000055555555dddddddddddd0000dddd0999dddd0000dddddddddddddddd
-- 041:0000000055555555dddddddd0000dddd9990dddd0000dddddddddddddddddddd
-- 042:0000000055555550ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0
-- 043:0a11111c0a11111c0a1111110a1111110a1b11110a1111110a11111100000000
-- 044:cccccccccccccccc111111111111111111111111111111111111111100000000
-- 045:cc111110cc11111011111110111111101111b110111111101111111000000000
-- 046:cccccccccccccccccbbbbbbbc0000000c0a0b0a0c0a0b0a0c0000000aaaaaaaa
-- 047:ccccccccccccccccbbbbbbbb00000000b0a0b0a0b0a0b0a000000000aaaaaaaa
-- 048:cccccccacccccccabbbbbbba0000000ab0a0b0aab0a0b0aa0000000aaaaaaaaa
-- 049:0eddd0000eddd0440eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 050:0000000044444440222222202222222022222220222222202222222000000020
-- 051:0000000004444444032222220322222203222222032222220322222203000000
-- 052:000dddd0440dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 053:000000000abbbbbb0a1111110a1111110a1100000a1104440a1103330a110000
-- 054:00000000bbbbbbbb111111111111111100000011000000113330001100000011
-- 055:00000000bbbbbbb0111111101111111017191110111111101111111013171110
-- 056:cccccccabbbbbb0a0000000abbbbbb0aaaaa000aaaaaaa0a0000000affffffff
-- 057:0eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 058:3333332022222220222222202222222022222220222222202222222000000020
-- 059:0333333303222222032222220322222203222222032222220322222203000000
-- 060:220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 061:0a1102220a1100000a1100000a1111110a1111110a111111000000000aaaaaaa
-- 062:22222011000000110000001111111111111111111111111100000000aaaaaaaa
-- 063:1111111011111110aaaaa11011111110111111101111111000000000aaaaaaa0
-- 064:0111111101111111011111110111111101111111011111110111111101111111
-- 065:1110a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111
-- 066:1111111011111110111111101111111011111110111111101111111011111110
-- 067:3333332022222220222222202222222022222220222222202222222022222220
-- 068:0333333303222222032222220322222203222222032222220322222203222222
-- 069:bbbbbb0abaaaaa0abaaaaa0abaaa1a0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 070:cb0bbbb0cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 071:ccccccccc0bbbbbbc0000000c0bbbbbbc000aaaac0aaaaaac0000000ffffffff
-- 073:011a1111011a1111011a1111011a1111011a1111011a1111011a1111011a1111
-- 074:1110101011101010111010101110101011101010111010101110101011101010
-- 075:0000000011111111aaaaaaaa1111111111111111111111110000000000000000
-- 076:1111111100000000000000000000000000000000000000000000000000000000
-- 077:111111110000000000000000000000000000000000000000000000000aaaaaaa
-- 078:11111111000000000000000000000000000000000000000000000000aaaaaaa0
-- 079:1111111100000000000000000000000a000000aa00000aa00000aa00000aa000
-- 080:11111aaa000aaaaa0aaaa000aaa00000a0000000000000000000000000000000
-- 081:aaa11111aaaaa000000aaaa000000aaa0000000a000000000000000000000000
-- 082:111111110000000000000000a0000000aa0000000aa0000000aa0000000aa000
-- 083:aaaaaaaaa0000000000000000000000000000000000000000000000000000000
-- 084:aaaaaaaa0000000a000000000000000000000000000000000000000000000000
-- 085:11aa100000a000000a0000000a000000a0000000a00000000000000000000000
-- 086:0001aa1100000a00000000a0000000a00000000a0000000a0000000000000000
-- 087:1111111100000000000000a0000000a0000000a0000000a0000000a0000000a0
-- 088:1111111100000000010000000100000001000000010000000100000001000000
-- 089:111111a1000000a0000000a0000000a0000000a0000000a0000000a0000000a0
-- 090:00000000aaaaaaaa11aaa11111aaa11111a0a11111aaa1111111111100000000
-- 091:00000000aaaaa111111110101111101011101010111110101111111100000000
-- 092:1111111101000000010000000100000001000000010000000100000001000000
-- 093:0eeeeeee0ddddddd0000000001a9555501a9999901abaaa101abaaa101abaaa1
-- 094:eeeeeee0ddddddd0000000005555901099999010a1101010a1101010a1101010
-- 095:cb0bbbbbcb0aaaaacb0aaaaacb0a1aaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 096:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 097:eeeeeee0ddddddd00000000055559aa199999aa101abaaa101abaaa101abaaa1
-- </TILES>

-- <SPRITES>
-- 000:ffffff00ffff0034fff02334fff02334fff02330fff02307fff02230ffff0223
-- 001:000fffff45500fff445550ff444440ff000000ff88995f0f000000ff33440fff
-- 002:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0303
-- 003:222000ff3333430023444430234434430223330278803003222332004330ffff
-- 004:ffffffffffffffff00000fff4445500f2222000f3000ffff000fffffffffffff
-- 005:ffff0303ffff0330fff03330fff03320fff03320fff02222fff02222fff02220
-- 006:3330ffff3440ffff44320fff34320fff34320fff35550fff33330fff0320ffff
-- 007:ffffffffffffff00ffff0034fff02334fff02334fff02330fff02307fff02230
-- 008:ffffffff000fffff45500fff445550ff444440ff000000ff88995f0f000000ff
-- 009:ffff0223fff00022ff034402f0344550f0334430f0233320ff022200fff00002
-- 010:33440fff222000ff333343002344443023443443022333027880300322233200
-- 011:ffffffffffffffffffffffff00000fff4445500f2222000f3000ffff000fffff
-- 012:fff03302fff03320ff033322ff033220f033220f022220ff022220fff0200fff
-- 013:334430ff234440ff0234320ff034320ff024320fff035550ff033330fff0220f
-- 014:ffff0302f000033002233330022332320222222202200000f00ffff0ffffffff
-- 015:34320fff33430fff24430fff04430fff04320fff35550fff33330fff0330ffff
-- 016:fff00022ff034402f0344550f0334430f0233320ff022200fff00002fffff004
-- 017:222000ff3333430023444430234434430223330278803003222332004320ffff
-- 018:ffffff04ffffff04ffffff04ffffff04fffff024fffff023ffffff03ffffff02
-- 019:4320ffff4420ffff4320ffff430fffff430fffff5550ffff3330ffff200fffff
-- 020:fffff044fffff044ffff0444fff04432ff044422ff035550ff033330fff0000f
-- 021:3220ffff32020fff20320fff20220fff02320fff022220ff022220fff0220fff
-- 022:fffff004fff00004ff053444ff033443ff033222ff033000fff00f02ffffff02
-- 023:4320ffff4320ffff430fffff420fffff220fffff0020ffff2220ffff220fffff
-- 024:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0202
-- 025:222000ff333343002344443023443443022333027880300322233200334430ff
-- 026:ffff0230ffff0233fffff033ffff0232ffff0233ffff0223ffff0222fffff022
-- 027:234440ff0444320f444220ff44220fff5550ffff3330ffff200fffff0fffffff
-- 028:222000ff3333430023444430234434430223330278803003222332003334440f
-- 029:fffff030fffff033ffff0333fff03332ff033322ff022220ff022220fff0000f
-- 030:222443200004420f2004320f2004320f0035550ff033330fff0000ffffffffff
-- 031:ffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff0034
-- 032:ffffffffffffffffffffffffffffffffffffffffffffffff000fffff45500fff
-- 033:fff02334fff02334fff02330fff02307fff02230ffff0223fff00022ff034402
-- 034:445550ff444440ff000000ff88995f0f000000ff33440fff222000ff33334300
-- 035:f0344550f0334430f0233320ff022200ff000002ff022002ff022330ff022223
-- 036:234444302344344302233302788030032223320022235550000333302204320f
-- 037:00000fff4445500f2222000f3000ffff000fffffffffffffffffffffffffffff
-- 038:ffffffffffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0dd
-- 039:ffffffff0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fff
-- 040:fff0000dff067780f0677888f0677780f0667700ff00000dffff0e0dffff00dd
-- 041:d0000fff0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fff
-- 042:ffffffffffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffff
-- 043:ffff0ee0ffff0ed0ffff0eddfff0eed0ff00ed0ff0dddd0ff0dddd0fff0dd0ff
-- 044:eee0ffffeee0ffff0e5e0fff0d5e0ffff0ee00fff0e5550ff0eeee0ff0ee00ff
-- 045:ffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0ddfff0000d
-- 046:0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fffd0000fff
-- 047:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffffff0e
-- 048:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffee0fffff
-- 049:ffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffffffffffff
-- 050:fffff0d0fffff0d0fffff0e0fffff0e0fff00eddff0ddddeff0ddddefff00000
-- 051:ee0fffffe50fffff550fffff5e0fffff5e0fffff5550ffffeee0ffffdd0fffff
-- 052:ffffff05ffffff05fffff055fffff055ffff055dfff0e555fff0eeeefff0ee00
-- 053:ed0fffffed0fffffd0ffffffd00fffff0dd0ffffdddd0fffdddd0fff0ed0ffff
-- 054:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddfffff0e0
-- 055:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeed0ffff
-- 056:fffff0e0fffff0d0fffff0e0fffff0e5fffff055ffff0e55ffff0eeefffff0dd
-- 057:eed0ffffe5e0ffff55e0ffff5ed0ffffd00fffff5d0fffffed0fffff00ffffff
-- 058:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffff0ee0
-- 059:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeee0ffff
-- 060:ffff0ee0ffff0ed0ffff0ed0fff0ded0fff0eed0ff0dddd0ff0dddd0fff0dd0f
-- 061:eee0ffffde50ffff055d0fff0eed0fff0eed0fff0e5550ff0eeee0fff0d00fff
-- 062:fffffffffffffffffff00000ff0deeeef0de55e0f0d0eee00dd0dee00ddd0de0
-- 063:ffffffffffffffffffffffff000fffffdee00fffdd5ee0ffdeeeee0fddd00000
-- 064:0ddd0dd006770770f0000000f0e0ff0d0e0fff0e0e0fff0e0e0ff0e00e0ff0e0
-- 065:ddd07795677000000000de0f0ff0e0ff0fff050f0fff050ffff050fffff050ff
-- 066:0ddd0dd006770770f0000000f0e0f0d0f0e0f0e0f0e0ff0eff0e0f0eff0e0ff0
-- 067:ddd07795677000000000de0ffff0e0fffff050ff0ff050ff0fff050fe0ff050f
-- 068:fffffffffffffffffffffffffffffffffffff000ffff0deefff0dd0eff0d00dd
-- 069:ffffffffffffffffffffffffffffffff00ffffffe50fffffeee0ffffd0ee50ff
-- 070:f0d0f0ddf0e0f00d0e50f0d00e0ff0e00e0f0e0f050f0e0f050f050f00ff00ff
-- 071:06778870d0000000d0d0f0e00e0ff0e50e0ff0e0f0e0f0e0f050f050f00ff00f
-- 072:fffffffffffffffffffffffffffff000ffff0deefff0dd0e000d00dd0ed0f0dd
-- 073:ffffffffffffffffffffffff00ffffffe50fffffeee0000fd0ee50e006778870
-- 074:0e0f0edd050f0e0d050f0e0f00ff050fffff050fffff00ffffffffffffffffff
-- 075:000000e00d0d0fe00ee0f0e0f0e0f050f050f00ff050fffff00fffffffffffff
-- 076:00ff00ff050f050f050f0e0f0e0f0e0f0e0ff0e00e50f0d0f0e0f00df0d0f0dd
-- 077:f00ff00ff050f050f0e0f0e00e0ff0e00e0ff0e5d0d0f0e0d000000006778870
-- 078:ff0d00ddfff0dd0effff0deefffff000ffffffffffffffffffffffffffffffff
-- 079:d0ee50ffeee0ffffe50fffff00ffffffffffffffffffffffffffffffffffffff
-- 080:ffffffff000000ffe55eee0f000e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 081:ffffffffff000000f0ee55ee0000e00055e0e0ffeeeee0ff55eddd0f00000d0f
-- 082:f0e06779f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 083:97660d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 084:ffffffffff000ffff0ddd0ffff0e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 085:fffffffffff000ffff0ddd0f0000e0ff55e0e0ffeeeee0ff55eddd0f00000d0f
-- 086:f0e06677f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 087:99760d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 088:0ddddddd0e5eeeee0dddddddf000ded5fff0d555fff05555ff0e5555ff0e5500
-- 089:ddddddd0eeeee5e0ddddddd05ddd000f55ed0fff55ee0fff55edd0ff00edd0ff
-- 090:ff0eee08ff0ddd00fff0ddddffff0dddfffff00dfffffff0ffffffffffffffff
-- 091:80ddd0ff00ddd0ffdddd0fffddd0ffffd00fffff0fffffffffffffffffffffff
-- 092:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5506
-- 093:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff60edd000
-- 094:eee00006000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 095:60000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 096:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5509
-- 097:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff80edd000
-- 098:eee00008000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 099:80000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 100:f00000ff0eeeee0f0ddde50f0dd5e5e00ddde5e00d0009e00d0000e00ddde5e0
-- 101:0ddde5e00ddde5e00ddde5e0088888e0077777e00ddde5e00ddde5e00ddde5e0
-- 102:0ddde5e0f00000e00ddde5e00ddde5e00dd5e5e00ddde50f0ddde50ff00000ff
-- 103:ffffffffffffffffff0ffffff0e00ffff0dee000f05dde55f0d55eddff0dded0
-- 104:fffffffffff00fffff0ed0fff0ed80ff00ed0fff5550ffffddd0ffff00d00fff
-- 105:fff00ed0ffff0eddffff0eddfff00ed0ff080ed0fff0ed0fffff00ffffffffff
-- 106:00dee0ffddddde0fddd55d0f000dd50ffff00d0ffffff0ffffffffffffffffff
-- 107:ffffffffffffffffffffffffffffffffffffffffffffff99fffff995fffff955
-- 108:ffffffffffffffffffffffffffffffffffffffff99ffffff599fffff5599ffff
-- 109:fffff955fffff955fffff999ffffff99ffffffffffffffffffffffffffffffff
-- 110:5599ffff5599ffff999fffffffffffffffffffffffffffffffffffffffffffff
-- 111:ffffffffffffffffffffff77fffff788ffff7889fff78899ff788995f7889955
-- 112:ffffffff7fffffff8777ffff88877fff99887fff999887ff5599887f5599887f
-- 113:f7889955ff788995fff78999ffff8888ffff7888fffff77fffffffffffffffff
-- 114:5599887f5999887f9998877f888877ff77ffffffffffffffffffffffffffffff
-- 115:ffffffffffffffffffff6f6ffff6f868ffff86fffff66fffff668ffff6f8ffff
-- 116:ffffffffffffffff6fffffff66f6ffff868f6fffff68f6fffff68fffffff66ff
-- 117:ff66fffffff86fffff6f8ffffff668f8ffff6686fffff6f6ffff6fffffffffff
-- 118:ffff8f6fffff66fffff68f6fff6866ff86866ffff6f6ffffff6fffffffffffff
-- 119:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0007f0ed0067f0ed0788
-- 120:ffffffff00000fff555550ffeeeeee0fdddddd0f7000dd0f7600dd0f8770dd0f
-- 121:f0ed0777f0ed0777f0ed0067f0ed0007f0edddddf0edddddff000000ffffffff
-- 122:7770dd0f7770dd0f7600dd0f7000dd0fdddddd0fdddddd0f000000ffffffffff
-- 123:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0000f0ed0000f0ed0009
-- 124:ffffffff00000fff555550ffeeeeee0fdddddd0f0900dd0f9000dd0f0000dd0f
-- 125:f0ed0055f0ed0000f0ed0008f0ed0080f0edddddf0edddddff000000ffffffff
-- 126:5800dd0f8000dd0f0000dd0f0000dd0fdddddd0fdddddd0f000000ffffffffff
-- 127:ffffffffff000000f04444440333333303222222032000000320000003200099
-- 128:ffffffff000000ff4444440f3333333022222220000002200099022099000220
-- 129:032099550320009903200000032000000322222203222222f0000000ffffffff
-- 130:5555022099000220009902200000022022222220222222200000000fffffffff
-- 131:ffffffffff000000f04444440333333303222222032000000320000003207777
-- 132:ffffffff000000ff4444440f3333333022222220000002200000022077770220
-- 133:032055550320777703200000032000000322222203222222f0000000ffffffff
-- 134:5555922077770220000002200000022022222220222222200000000fffffffff
-- 135:ffffffffff000000f0775556f0775556f077eee6f077ddd6f0770000ff00ffff
-- 136:ffffffff000fffff55500fff555550ffeeeed80fddd000ff000fffffffffffff
-- 137:fffffffffffffffffffffffffffffffffffffffffffffffffffff000ffff0555
-- 138:ffffffffffffffffffff0000fff08888fff08888fff07777000066665555e006
-- 139:ffffffffffffffff00ffffff8800000088888888788888886777778866666677
-- 140:ffffffffffffffffffffffff0fffffff8000000f888888808888888777788887
-- 141:ffffffffffffffffffffffffffffffffffffffffffffffff0fffffff60ffffff
-- 142:fffffffffffffffffffffffffffffffffffffff0ffffff0effffff05ffffff05
-- 143:ff005555f0555ee5055eeeee05e500005eee50005e000500e000005050000000
-- 144:55555e50eee555ee5eee55ee500e5dee50005dde05005dde050500dd000500d5
-- 145:0000566655550000e5555550e0000000e0997770e0777770e0000000eee55550
-- 146:6667777606666666d0000660d5555000d5555550d5555555d5500005d55dddd5
-- 147:60ffffff0e0fffff0ee0ffff55ee0fff55eee0ff0eeeee0f0eeeeed00eeeeed0
-- 148:fffff0eefffff0edfffff0edfffff0edfffff0edfffff0edfffff0e5fffff0de
-- 149:e55500000000000000000000005000000500000050000000e000000000050000
-- 150:0005005e0000005d000005ed0000050d0000500d0000000d0000055500055eee
-- 151:dedd5550dedd5555deddeee5ddddeeeeddddeeeeddddeeeeddddeeeeddddeeee
-- 152:d555555e0d50000e0d5dddde0deeeeee0de0000e0deeeeee0deeeeeee0deeeee
-- 153:0eeeeed00eeeeedd0eeeeedd0eeeeddde0eedddde0eedddde0dddddde0ddddd0
-- 154:ffffff0effffff0dffffff0dfffffff0ffffffffffffffffffffffffffffffff
-- 155:d0050000d05e0500dd500e50dd5000500ded00500dddddd5f0dddddeff00dddd
-- 156:000000dd500000dd05550ddd000e5ddd000dedddddddddddddddddddddddddd0
-- 157:dddeeeeedddeeeeedddddddddddd5ddddddddddddddddddddddd000000008888
-- 158:e0deeeede0dee5ddd0ddddddd0ddddddd5ddd00dd00008800888888788888887
-- 159:d0ddddd0d0ddddd0d0dddd0fdd0dd0ffdd0d0fff0d00ffff0d0fffff60ffffff
-- 160:ffff0dddfffff000ffffffffffffffffffffffffffffffffffffffffffffffff
-- 161:ddddd00800008888fff08888fff07777fff06666ffff0000ffffffffffffffff
-- 162:888888888888887787777766666666666600000000ffffffffffffffffffffff
-- 163:8887777677766666666666606000000f0fffffffffffffffffffffffffffffff
-- 164:60ffffff0fffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 165:fffffffffffffff0ffffff05fffff055ffff0555fff05555ff055555f0e5055e
-- 166:fff00fff00055000555555555550555555555555555ee555eeeeeeedeeeeeeee
-- 167:ffffffff0fffffffe0ffffff5e0fffff5ee0ffff5eee0fff5eeee0ffdee05d0f
-- 168:f0e555eef0e555eef0e555ee0eeeedee0eeeedddf0eeeeddf0eeeeddf0eeeedd
-- 169:e000000e007776000777776007777660066666600666666000666600d000000d
-- 170:ddeeed0fddeeed0fddeeed0fdddeddd0ddddddd0dddddd0fdddddd0fdddddd0f
-- 171:f0dd05edff0dddeefff0ddddffff0dddfffff0ddffffff0dfffffff0ffffffff
-- 172:dddddddddddddddddddddddddddddddddddd05dddddddddd000dd000fff00fff
-- 173:ddd05d0fddddd0ffdddd0fffddd0ffffdd0fffffd0ffffff0fffffffffffffff
-- 174:fffffff0ffff0005fff05555ff055555f0555555f0555588f05558880ee55888
-- 175:0fffffff5000ffff555e0fff555ee0ff555eee0f88eeee0f887eee0f877eedd0
-- 176:0eeee777f0eee676f0eeee66f0dddeddff0dddddfff0ddddffff000dfffffff0
-- 177:776eddd0666ddd0f66dddd0fdddddd0fddddd0ffdddd0fffd000ffff0fffffff
-- </SPRITES>

-- <MAP>
-- 000:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 001:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 002:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040102010201020102010201020102010201020102010201020102010201020102010201020102010201020304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 003:000000506000708070807080708090a00000000000000000000000000050b0c000000000d0c0000000000000000000000000000000000000d0c0708070805060708090a0000000000000000000000000d0c0000000000000506000000000d0c0000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000d0c000000000000000000000d0c0708070807080506070800000d0c000000000000000000000d0c000005060000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 004:010101010101010101010101110101010101010101010101110101010101010101010101010101011101010101010101010101011101010101010101010101010101010101010101010101011101010101010101010101010101010101010101110101010101010101010101212010201020102010201020102010201020102010201020102010201020102010201020102010201031010101010101010101010101010101010101010111010101010101010101010101010101010101011101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 005:000000415100708070807080708070800000000000000000000000000041510000000000000000000000000000000000000000000000000000007080708041517080708000000000000000000000000000000000000000004151000000000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000000000000708070807080415170800000000000000000000000000000000000004151000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 006:000000506000807080708070807080700000000000000000000000000050600000000000000000000000000000000000000000000000000000008070807050608070807000000000000000000000000000000000000000005060000000000000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000000000000000807080708070506080700000000000000000000000000000000000005060000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 007:000000506000708070807061718170800000000000000000000000000050600000000000000000000000000000000000000000000000000000007080708050607080708000000000000000000000000000000000000000005060000000000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000000000000708061718180506070800000000000000000000000000000000000005060000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 008:000000506000807091a180b1c1d1807000000000000000000000000000506000000000000000000000000000000000000000000000000000000080708070506091a180700000e1f10212000000000000000000000000000050600000000000000000000000000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000000000000000008070b1c1d1a1506080700000000000000000000000000000000000005060000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 009:000000506000708022327042526270800000000000000000000000000050600000000000000000000000000000000000000000000000000000007080708050602232708000000000000000000000000000000000000000005060000000000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000000000000708042526232506070800000000000000000000000000000000000728292a20000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 010:0000005060008070807080b2c2d28070000000000000000000000000005060000000000000000000e2f2f2f2f20300000000000000000000000080708070506080708070000000000000000000000000000000000000000050600000000000000000000000000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000000000000000008070b2c2d270506080700000000000000000000000000000000000132333430000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 011:00000050600070807080708070807080000053637300000000000000005060000000000000000000e010201020f0000000000000000000000000708070805060e1f1021200000000000000000000000000000000000000005060000053637300000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f00000000000000000000000000000000000007080708070805060708000000000e1f1830000005363730000000093a3b3c30000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 012:000000415100807080708070807080700000d3e3f300e20300000000004151000000e2f2f2f2f2f210201020103100000000e2f2f2f2f2f2f2f2f2f20370415180708070000000000000000000000000000000000000000041510000d3e3f30000000000000000000000000021201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000000000000080708070807041518070e1f18300000000000000d3e3f30000000093a3b3c30000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 013:00000050600070807080708070807080000004142400e0f000000000005060000000e010201020102010201020f000000000e0102010201020102010318050607080708000000000000000000000000000000000000000005060000004142400000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000000000000708070807080506070800000000000000000000004142400000000933444c30000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 014:f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f21020f2f2f2f2f2f2f2f2f2f2102010201020102010201031000000002120102010201020102010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f20300000000e2f2f2f2f2f2f2f2f2f2f2030000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000e2f2f2f2f2f2f2f2f2f2f2f2f20300000000000000000000e2f2f2f2f2f2f2f2f2f2f2f2f2f200000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 015:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000e01020102010201020102010201020102010201020102010201020102010201020f000000000e010201020102010201020f00000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000e0102010201020102010201020f000000000000000000000e01020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 016:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000021201020102010201020102010201020102010201020102010201020102010201031000000002120102010201020102010310000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000e1f102f18300212010201020102010201020103100000000000000000000212010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 017:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000e01020102010201020102010201020102010201020102010201020102010201020f000000000e010201020102010201020f0e1f1830000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000e0102010201020102010201020f000000000000000000000e01020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 018:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000212010201020102010201020102010201020102010201020102010201020102010310000000021201020102010201020103100000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000002120102010201020102010201020f2f2f2f2f2f2f2f2f2f2102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 019:201020102010201020102010201020102010201020102010201020102010201020102010201020102010403040540000000064304030403040304030403040304030403040304030403040304030403040304054000000006430403040304030403040540000000000000000643040304030403040304030403040304030403040304030403040304030401020102010201020102054007402f18300000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 020:1020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000000000d0c0708070805060708090a0000000000000000000000000d0c0000000000000506000000000d0c000000000000000000000000000000000d0c000000000708070805060708090a0000000000000d0c0506000e01020102010201020f000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 021:2010201020102010201020102010201020102010201020102010201020102010201020102010201020f0010101010101010101011101010101010101010101010101010101010101010101011101010101010101010101010101010101010101110101010101010101010101010101011101010101010101010101010101010101010101010101010101012120102010201020103101010101010101010101010101e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 022:10201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000000000708070804151708070800000000000000000000000000000000000000000415100000000000000000000000000000000000000000000000000000000708070804151708070800000000000000000415100e01020102010201020f000000000000000e1f102120000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 023:2010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000000008070807050608070807000000000000000000000000000000000000000005060000000000000000000000000000000000000000000000000000000008070807050608070807000000000000000005060002120102010201020103100000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 024:1020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000000000000070807080506070807080000000000000000000000000000000000000000050600000000000000000000000000000e1f10212000000000000000000007080708050606171818000000000000000005060006430403040304030405400000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 025:2010201020102010201020102010201020102010201020102010201020102010201020102010201020f00000000000000000000000000000000080708070506091a180700000000000000000000000000000000000000000506000000000000000000000000000000000000000000000000000000000807091a15060b1c1d17000000000000000005060000000000000000000000000007402f18300000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 026:102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000000000007080708050602232708000000000000000000000000000000000000000005060000000000000000000000000000000000000000000000000000000007080223250604252628000000000000000005060000000000000000000000000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 027:2010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000000000000807080705060807080700000000000000000000000000000000000000000506000000000000000000000000000000000000000000000000000000000807080705060b2c2d27000000000000000005060000000000000000000000000000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 028:102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000000000007080708050607080e2f2f203000000000000000000000000000000000000506000005363730000000000000000000000000000005363730000000000708070805060708070800000000000000000506000000000000000000000000000000000007402f183000000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 029:2010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000e2f2f2038070807041518070e01020f00000000000000000e2f2f20300000000000041510000d3e3f30000000000e2030000000000000000d3e3f300000000008070807041518070807000000000000000004151000000000000000000000000000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 030:102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000212010317080708050607080212010310000000000000000212010310000000000005060000004142400000000002131000000000000000004142400000000007080708050607080708000000000000000005060000000000000000000000000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 031:201020102010201020102010201020102010201020102010201020102010201020102010201020102010f2f2f2f2f2f2f2f2f2f2f2f220102010f2f2f2f2f2f2f2f220102010f2f2f2f2f2f2f2f220102010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f22010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f20300000000e2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2201020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 032:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 033:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 034:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 035:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 036:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102030403040304030403040304030403040304030403040304030403040304030403040102010201020102030403040304030403040304030403040304030403040102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 037:00000000d0c0506000000000708090a07080708070800000d0c000000000000000005060d0c0000000000000000000000000d0c0000000000000d5e5000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000090a07080708070805060d0c0000000000000d0c0e0102010201020f00000d0c0000000005060000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 038:010101010101010101011101010101010101010101010101010101010101110101010101010101010101010101010101110101010101010101010101010101010101010101010101212010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103101010101010101010101110101010101010101010101010101010101010101010101212010201020103101010101010101010101010101010101010101011101212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 039:000000000000415100000000708070807080708070800000000000000000000000004151000000000000000000000000000000000000000000004151000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000000007080708070807080415100000000000000000000e0102010201020f000000000000000004151000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 040:000000000000506000000000807080708070807080700000000000000000000000005060000000000000000000000000000000000000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000008070807080708070506000000000000000000000212010201020103100000000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 041:000000000000506000000000708070807080708070800000000000000000000000005060000000000000000000000000000000000000000000005060000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000000007080617181807080506000000000000000000000e0102010201020f000000000000000005060000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 042:0000000000005060000000008070807080708070807091a1000000000000000000005060000000000000000000000000000091a10000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000008070b1c1d17080705060000000000000000091a1f54030403040300600000000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 043:000000000000506000000000708070807080708070802232000000000000000000005060000000000000000000000000000022320000000000005060000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000000007080425262807080506000000000000000002232000000000000000000000000000000005060000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 044:000000000000506000000000807080708070807080700000000000000000000000005060000000000000000000000000000000000000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000008070b2c2d2708070506000000000000000000000000000000000000000000000000000005060000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 045:000000000053637300000000708070807080708070800000000000e2f2f2f20300005060000000000000000000000000000000000000000000005060000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000000007080708070807080536373000000000000000000000000000000000000000000000000005060000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 046:0000000000d3e3f3000000008070807080e2f2f203700000000000e010201031000041e2f203000000000000000000000000000000000000000041510000000000000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000000080708070e2038070d3e3f3000000000000000000000000000000000000000000000000004151000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 047:00000000000414240000000070807080702120103180000000000021201020f00000502120f000000000000000000000000000000000000000005060000000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000070807080e0f07080041424000000000000000000000000000000000000000000000000005060000000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 048:f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f220102010f2f2f2f2f2f22010201020f2f2f2201020f2f2f2f2f20300000000e2f2f2f20300000000e2f2f2f203000000000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000e2f2f2f2f2f21020f2f2f2f2f20300000000e2f2f2f2f2f2f2f2f2f2f2f2f20300000000e2f2f2f2f20300000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 049:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000e0102010310000000021201020f000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000e0102010201020102010201020f000000000e0102010201020102010201020f000000000e010201020f000000000000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 050:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000021201020f000000000e010201031000000000000000000002120102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000e1f102f1021221201020102010201020102010310000000021201020102010201020102010310000000021201020103100000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 051:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000e0102010310000000021201020f0e1f10212000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000e0102010201020102010201020f000000000e0102010201020102010201020f000000000e010201020f0e1f10212000000000000e01020102010201020102010201020102010201020102010201020102010201020102010201020102010
-- 052:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f2f2f2f21020102010f2f2f2f220102010310000000000000000000021201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000000002120102010201020102010201020f2f2f2f21020102010201020102010201020f2f2f2f210201020103100000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 053:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000006430403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304054007402f18300000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000643040304030403040304030403040304030403040304030403040304030403040304030403040304030
-- 054:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000e1f1021200000000d5e5708070807080708070800000d0c000000000000000005060d0c0000000000000000000000000d0c000000000000000000000d5e500000000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000e1f10212000090a070807080506070800000d0c000000000000000000000d0c0000000000000000000d016600000
-- 055:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0010101010101010101010101110101010101010101010101010101010101110101010101010101010101010101010101010101010101110101010101010101010101010101010101010101010101010101011101e010201020102010201020102010201020102010201020102010201020102010201020102010201020f001010101010101011101010101010101010101010101010101011101010101010101010101010101110101010101010101010101
-- 056:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000000041517080708070807080708000000000000000000000000041510000000000000000000000000000000000000000000000000000415100000000000000000000e1f10212000021201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000070807080708041517080000000000000000000000000000000000000000000000000000041510000
-- 057:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000050608070807080708070807000000000000000000000000050600000000000000000000000000000000000000000000000000000506000000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000000080708070807050608070000000000000000000000000000000000000000000000000000050600000
-- 058:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031e1f102120000000000000000000050607080617181807080708000000000000000000000000050600000000000000000000000000000000000000000000000000000506000000000000000000000000000000000212010201020102010201020102010201020102010201020102010201020102010201020102010201031e1f10212000000000000000070806171818050607080000000000000000000000000000000000000000000000000000050600000
-- 059:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000000050608070b1c1d1708070807000000000000000000000000050600000000000000000000000000000000000000000000091a10000506000000000007402f18300000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f00000000000000000000000008070b1c1d17050608070000000000000000000000000000000000000000000000000000050600000
-- 060:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000000005060708042526280708070800000000000000000000000005060000000000000000000000000000000000000000000002232000050600000000000000000000000000000000021201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000070804252628050607080000000000000000000000000000000000000000000000000000050600000
-- 061:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000e1f102120000000050608070b2c2d2708070807000000000000000000000000050600000000000e2f2f2f20300000000000000000000000000000000506000000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000e1f1021200008070b2c2d27050608070000000000000000000000000000000000000000000000000000050600000
-- 062:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201031000000000000000000000000536373607080708070807080708000000000000000000000000050740212000000e0102010310000000000000000000000000000000050600000000000000000007402f18300000021201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000070807080708053637380000000000000000000000000000000000000000000000000000050600000
-- 063:20102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000d3e3f3518070e2f2f203807080700000e1f1830000748300000041510000e2f2f210201020f000000000000000000000000000000000415100000000000000000000000000000000e010201020102010201020102010201020102010201020102010201020102010201020102010201020f0000000000000000000000000807080708070d3e3f370000000000000000000000000000000000000000000000000000041510000
-- 064:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000004142460708021201031708070800000000000000000000000005060000021201020102010310000000000000000000000000000000050600000000000000000000000000000000021201020102010201020102010201020102010201020102010201020102010201020102010201020103100000000000000000000000070807080708004142480000000000000000000000000000000000000000000000000000050600000
-- 065:2010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f220102010f2f2f20300000000000000000000e2f2f2f2f2f22010201020102010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2201020102010201020102010201020102010201020102010201020102010201020102010201020102010f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2030000000000e2f2f2f2f2f2030000000000e2f2f2f2f2f2
-- 066:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000000000000021201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f00000000000212010201020f00000000000212010201020
-- 067:201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020f000000000000000000000e0102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010310000000000e01020102010310000000000e01020102010
-- 102:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a484848484848484848484848484000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a484848484848484848484848484000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a484848484848484848484848484000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:c4c4c4c494a4c4c4c4c4c4c4c4c4d4e4c4c4c4c4c4c4c4c494a494a4c4c4c4c4c4c4d4e4c4c4c4c4c4c4c4c4d494a4c4c4c4c4c4c4c4d4e4c4c4c4c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:c4c4f40594a41525c4c4c4c4f40535451525c4c4c4c4f40594a494a4c4c4c4c4f40535451525c4c4c4c4f4053594a425c4c4c4c4f40535451525c4c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:c4c4558494a48465c4c4c4c4558484848465c4c4c4c4558494a494a4c4c4c4c4558484848465c4c4c4c455848494a465c4c4c4c4558484848465c4c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:c475848494a4848485c4c47584848484848485c4c475848494a494a485c4c47584848484848485c4c47584848494a48485c4c47584848484848485c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:c4958484a5b58484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:c495848494a48484c5c4c495848484848484c5c4c4958484a5b5a5b5c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP>

-- <FLAGS>
-- 000:00101010100000000000000000001010000010100000000000000000000020202020000000000000000000000000101010000000000000002000000000000000000000000010102000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </FLAGS>

-- <TILES1>
-- 000:ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 001:bbbbbbbbbaaaaaaabaaaaaaabaacaaaabaaa0aaabaaaaaaabaaaaa00baaaaa11
-- 002:bbbbbbb0aaaaaaa0aaaaaaa0aaaacaa0aaaaa0a0aaaaaaa000aaaaa011aaaaa0
-- 003:baaaaa11baaaaa11baaaaaaabaaaaaaabaacaaaabaaa0aaabaaaaaaa00000000
-- 004:11aaaaa011aaaaa0aaaaaaa0aaaaaaa0aaaacaa0aaaaa0a0aaaaaaa000000000
-- 005:bbbbbbbbbaaaaaaabaaaaaaabaacaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 006:bbbbbbb0aaaaaaa0aaaaaaa0aaaacaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 007:11aaaa0a11aaaa0aaaaaaa0aaaaaaa0aaaaaca0aaaaaa00aaaaaaa0a0000000a
-- 008:00000000aaaaaaaa111111111111111111111111111111111111111111111111
-- 009:00000000aaaaaaa0111111101111b11011111110111111101111111011111110
-- 010:000000000aaaaaaa0a1111110a1b11110a1111110a1111110a1111110a111111
-- 011:faaaaaaafb1faffffb1faffffb1ffafffb1ffafffb1fffaffb1ffffafb1ffffb
-- 012:aaaaaaaffff1fa1ffff1fa1fff1ffa1fff1ffa1ff1fffa1f1ffffa1fbffffa1f
-- 013:0eeeeeee0ddddddd00000000fff95555fff99999ffffffffffffffffffffffff
-- 014:eeeeeee0ddddddd00000000055559fff99999fffffffffffffffffffffffffff
-- 015:01abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa1
-- 016:a1101010a1101010a1101010a1101010a1101010a1101010a1101010a1101010
-- 017:0eeeeeee0ddddddd000000001119555511199999111111111111111111111111
-- 018:eeeeeee0ddddddd0000000005555911099999110111111101111111011111110
-- 019:cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaa0cb0acaa0cb0aa0a0cb0aaaa0cb000000
-- 020:bbbbbb0aaaaaaa0aaaaaaa0aaaaaca0aaaaaa00aaaaaaa0a00aaaa0a11aaaa0a
-- 021:00000000aaaaaaaabbbbbbbbaaaaaaaa11111111111111110000000000000000
-- 022:0abaaa100bbbbb100abaaa100abaaa100abaaa100abaaa100abaaa1001111110
-- 023:cb0bbbb0cb0aaaa0cb0aaaa0cb0acaa0cb0aa0a0cb0aaaa0cb0aaaa0cb0aaaa0
-- 024:1111111111111111111111111111111111111111111111111111111111111111
-- 025:1111111011111110111111101111111011111110111111101111111011111110
-- 026:0a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111111
-- 027:1111111111111111111111111111111111111111111111111111111100000000
-- 028:111111101111111011111110111111101111b110111111101111111000000000
-- 029:0a1111110a1111110a1111110a1111110a1b11110a1111110a11111100000000
-- 030:fb1ffff1fb1ffff1fb1fff1ffb1ff1fffb1ff1fffb1f1ffffb1f1ffffb11ffff
-- 031:affffa1faffffa1ffafffa1fffaffa1fffaffa1ffffafa1ffffafa1fffffaa1f
-- 032:00000000bbbbbbbb1abbbaaa1abbbaaa1ab0baaa1abbbaaa1111111100000000
-- 033:00000000bbbbb111aa111010aa111010aa101010aa1110101111111100000000
-- 034:000000000aaaaaaa0a1111110a1b11110a1111110a11111b0a1111b00a111b00
-- 035:00000000aaaaaaaa1111bbbb11bbb000bb0000aab0000aaa000000aa0000000a
-- 036:00000000aaaaaaaabbbb1111000bbb11aa0000bbaaaa000baaaa0000aaaa0000
-- 037:00000000aaaaaaa0111111101111b11011111110b11111100b11111000b11110
-- 038:fffffffffffffbbbffbbbbbbff1aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 039:ffffffffbbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 040:0a111111bbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 041:0a11bb001111b0aa011111aa011010aa01101011011010100110101001101010
-- 042:0000000aa0000000aaa00000aaaaa000aaaaaa00aaaaaabb00000bbb00000bbb
-- 043:aaaa0000aaaa0000aaaa0000aaa000000aa0000abb00000abbb00aaabbbaaaaa
-- 044:00bb11100a0b11100a00b110aaa0b110aaa0bb10aaa00b10aaaa0b10aaaa0b10
-- 045:ffffffffbbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 046:ffffffff111fffff011111ff011010ff01101011011010100110101001101010
-- 047:011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb00000000bbbbbbbb
-- 048:aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a00000000bbbbbbbb
-- 049:a1a11111a1a11111a1a11111a1a11111a1a11111a1a1111100000000bbbbbbbb
-- 050:01101010011010100110101001101010011010100110101000000000bbbbbbb0
-- 051:00000bbb000aabbb0aaaaabb0aaaa00aaaaaa000aaaa0000aaaa0000aaaa0000
-- 052:bbbaaaaabbbaaaaabb000000aa000000aaa00000aaaaa000aaaaaaa00aaaaaaa
-- 053:aaa00b1000000b1000000b100000bb100000b1100000b110000b1110a0bb1110
-- 054:1111111100000000011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb
-- 055:1111111100000000aaaaaa1aaaaaaa1aaaa00000aaa0aaaaaaa0aaaaaaa0aaa7
-- 056:1111111100000000a1a11111a1a1111100011111aa0111117a011111aa011111
-- 057:1111111000000000011010100110101001101010011010100110101001101010
-- 058:aaaa00000aaa0000b00a0000bb00000011bbb0001111bbbb1111111100000000
-- 059:0aaaaaaa00aaaaa0000aa00b000000bb000bbb11bbbb11111111111100000000
-- 060:00b111100b111110b1111110111111101111b110111111101111111000000000
-- 061:000000000abbbbbb0a1111110a1111110a1100000a1104440a1103330a110000
-- 062:00000000bbbbbbbb111111111111111100000011000000113330001100000011
-- 063:00000000bbbbbbb0111111101111111017191110111111101111111013171110
-- 064:011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb
-- 065:aaa0aa7aaaa0a7aaaaa0aaaaaaa00000aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 066:aa011111aa011111aa01111100011111a1a11111a1a11111a1a11111a1a11111
-- 067:0110101001101010011010100110101001101010011010100110101001101010
-- 068:0a1102220a1100000a1100000a1111110a1111110a111111000000000aaaaaaa
-- 069:22222011000000110000001111111111111111111111111100000000aaaaaaaa
-- 070:1111111011111110aaaaa11011111110111111101111111000000000aaaaaaa0
-- 071:011aabbb011aabbb00000000bbbbbbbb1111111100000000011aabbb011aabbb
-- 072:aaaaaa1aaaaaaa1a00000000bbbbbbbb1111111100000000aaaaaa1aaaaaaa1a
-- 073:a1a11111a1a1111100000000bbbbbbbb1111111100000000a1a11111a1a11111
-- 074:011010100110101000000000bbbbbbb011111110000000000110101001101010
-- 075:ccccccccc0bbbbbbc0000000c0bbbbbbc0aa0000c0aaaaaac0000000ffffffff
-- 076:ccccccccbbbbbbbb00000000bbbbbbbb0000aaaaaaaaaaaa00000000ffffffff
-- 077:ccccccccbbbbbbbb00000000bbbbbbbbaaaa0000aaaaaaaa00000000ffffffff
-- 078:cccccccabbbbbb0a0000000abbbbbb0aaaaa000aaaaaaa0a0000000affffffff
-- 079:0111111101111111011111110111111101111111011111110111111101111111
-- 080:1110a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111
-- 081:aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 082:a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 083:cccccccccccccccccbbbbbbbc0000000c0a0b0a0c0a0b0a0c0000000aaaaaaaa
-- 084:ccccccccccccccccbbbbbbbb00000000b0a0b0a0b0a0b0a000000000aaaaaaaa
-- 085:eeeeeeeedddddddd0000000000eeee0000dddd0000dddd0000000000bbbbbbbb
-- 086:cccccccacccccccabbbbbbba0000000ab0a0b0aab0a0b0aa0000000aaaaaaaaa
-- 087:ccccccccc0bbbbbbc0000000c0bbbbbbc000aaaac0aaaaaac0000000ffffffff
-- 088:cccccccabbbbbb0a0000000abbbbbb0a0000aa0aaaaaaa0a0000000affffffff
-- 089:cb0aaa11cb0aaa11cb0aaaaacb0aaaaacb0caaaacb0a0aaacb0aaaaacb000000
-- 090:baaaaa0abaaaaa0abaaaaa0abaaaaa0abaacaa0abaaa0a0abaaaaa0a0000000a
-- 091:cb0bbbbbcb0aaaaacb0aaaaacb0caaaacb0a0aaacb0aaaaacb0aaa00cb0aaa11
-- 092:bbbbbb0abaaaaa0abaaaaa0abaacaa0abaaa0a0abaaaaa0abaaaaa0abaaaaa0a
-- 093:baaaaa11baaaaa11baaaaaaabaaaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 094:11aaaaa011aaaaa0aaaaaaa0aaaaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 095:11aaaa0a11aaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 096:cb0aaa11cb0aaa11cb0aaaaacb0aaaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 097:cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 098:0eeeeeee0ddddddd000000000a1955550a1999990a1111110a1111110a111111
-- 099:eeeeeee0ddddddd0000000005555911199999111111111111111111111111111
-- 100:cb0bbbbbcb0aaaaacb0aaaaacb0caaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 101:bbbbbb0abaaaaa0abaaaaa0abaacaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 102:0a11bb000a11b0aa0a1b00aa0a1b0aaa0abb0aaa0ab00aaa0ab0aaaa0ab0a000
-- 103:1111111111111bbb11bbbbbb111aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 104:11111110bbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 105:00bb11100a0b1bbb0abbbbbbaa1aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 106:11111111bbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 107:11111111bbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 108:1111111011111110011111100110101001101011011010100110101001101010
-- 109:0ab000000ab000000ab000000abb00000a1b00000a1b000a0a11b00a0a11bb0a
-- 110:000000000e5555550edddddd0edddddd0edddddd0edddddd0edddddd0edddddd
-- 111:0000000055555555dddddddddddd0000dddd0999dddd0000dddddddddddddddd
-- 112:0000000055555555dddddddd0000dddd9990dddd0000dddddddddddddddddddd
-- 113:0000000055555550ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0
-- 114:0a111b000a1111b00a11111b0a1111110a1b11110a1111110a11111100000000
-- 115:0eddd0000eddd0440eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 116:0000000044444440222222202222222022222220222222202222222000000020
-- 117:0000000004444444032222220322222203222222032222220322222203000000
-- 118:000dddd0440dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 119:0eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 120:3333332022222220222222202222222022222220222222202222222000000020
-- 121:0333333303222222032222220322222203222222032222220322222203000000
-- 122:220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 123:3333332022222220222222202222222022222220222222202222222022222220
-- 124:0333333303222222032222220322222203222222032222220322222203222222
-- 126:011a1111011a1111011a1111011a1111011a1111011a1111011a1111011a1111
-- 127:1110101011101010111010101110101011101010111010101110101011101010
-- 128:011111110a1010000a1010000a1001000a1001000a1000100a1000010a10000a
-- 129:11111110000101100001011000100110001001100100011010000110a0000110
-- 130:0a1000010a1000010a1000100a1001000a1001000a1010000a1010000a110000
-- 131:1000011010000110010001100010011000100110000101100001011000001110
-- 132:0000000011111111aaaaaaaa1111111111111111111111110000000000000000
-- 133:111111110a100001aaaaaaaa0a1011000a110100011010001a10100011111111
-- 134:1111111110000110aaaaaaaa0010111000110110010101101001011011111111
-- 135:1111111100000000aaaaaaaa0000100000110000010000001000000011111111
-- 136:000000000111111101111111011a1111011111110111111a011111a001111a00
-- 137:00000000111111111111aaaa11aaa000aa000011a00001110000001100000001
-- 138:0000000011111111aaaa1111000aaa11110000aa1111000a1111000011110000
-- 139:0000000011111110111111101111a11011111110a11111100a11111000a11110
-- 140:00000000aaaaaaaa11aaa11111aaa11111a0a11111aaa1111111111100000000
-- 141:00000000aaaaa111111110101111101011101010111110101111111100000000
-- 142:0111aa000111a011011a0011011a011101aa011101a0011101a0111101a01000
-- 143:0000000110000000111000001111100011111100111111aa00000aaa00000aaa
-- 144:1111000011110000111100001110000001100001aa000001aaa00111aaa11111
-- 145:00aa1110010a11100100a1101110a1101110aa1011100a1011110a1011110a10
-- 146:0000000000000aaa00aaaaaa00111aaaaa111aaa01111aaa01111aaa01111aaa
-- 147:0000000011100000011111000110100001101011011010100110101001101010
-- 148:01a0000001a0000001a0000001aa0000011a0000011a00010111a0010111aa01
-- 149:00000aaa00011aaa011111aa0111100111111000111100001111000011110000
-- 150:aaa11111aaa11111aa0000001100000011100000111110001111111001111111
-- 151:11100a1000000a1000000a100000aa100000a1100000a110000a111010aa1110
-- 152:01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa00000000aaaaaaaa
-- 153:11111111111111111111111111111111111111111111111100000000aaaaaaaa
-- 154:01101010011010100110101001101010011010100110101000000000aaaaaaa0
-- 155:01111a00011111a00111111a01111111011a1111011111110111111100000000
-- 156:1111000001110000a0010000aa00000011aaa0001111aaaa1111111100000000
-- 157:01111111001111100001100a000000aa000aaa11aaaa11111111111100000000
-- 158:00a111100a111110a1111110111111101111a110111111101111111000000000
-- 159:111111110000000001111aaa01111aaa01111aaa01111aaa01111aaa01111aaa
-- 160:1111111100000000111111111111111111100000111011111110111111101117
-- 161:1111111100000000111111111111111100011111110111117101111111011111
-- 162:01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa
-- 163:1110117111101711111011111110000011111111111111111111111111111111
-- 164:1101111111011111110111110001111111111111111111111111111111111111
-- 165:01111aaa01111aaa00000000aaaaaaaa111111110000000001111aaa01111aaa
-- 166:111111111111111100000000aaaaaaaa11111111000000001111111111111111
-- 167:011010100110101000000000aaaaaaa011111110000000000110101001101010
-- 168:fb1ffff1fb1ffbbbfbbbbbbbfb1aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 169:affffa1fbbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 170:baaaaa0abaaaaa0abaaaaa0abaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 171:01abaaa101ababbb01bbbbbb011aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 172:a1101010bbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 173:1111111111111111011111110110101101101011011010100110101001101010
-- </TILES1>

-- <SPRITES1>
-- 000:ffffff00ffff0034fff02334fff02334fff02330fff02307fff02230ffff0223
-- 001:000fffff45500fff445550ff444440ff000000ff88995f0f000000ff33440fff
-- 002:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0303
-- 003:222000ff3333430023444430234434430223330278803003222332004330ffff
-- 004:ffffffffffffffff00000fff4445500f2222000f3000ffff000fffffffffffff
-- 005:ffff0303ffff0330fff03330fff03320fff03320fff02222fff02222fff02220
-- 006:3330ffff3440ffff44320fff34320fff34320fff35550fff33330fff0320ffff
-- 007:ffffffffffffff00ffff0034fff02334fff02334fff02330fff02307fff02230
-- 008:ffffffff000fffff45500fff445550ff444440ff000000ff88995f0f000000ff
-- 009:ffff0223fff00022ff034402f0344550f0334430f0233320ff022200fff00002
-- 010:33440fff222000ff333343002344443023443443022333027880300322233200
-- 011:ffffffffffffffffffffffff00000fff4445500f2222000f3000ffff000fffff
-- 012:fff03302fff03320ff033322ff033220f033220f022220ff022220fff0200fff
-- 013:334430ff234440ff0234320ff034320ff024320fff035550ff033330fff0220f
-- 014:ffff0302f000033002233330022332320222222202200000f00ffff0ffffffff
-- 015:34320fff33430fff24430fff04430fff04320fff35550fff33330fff0330ffff
-- 016:fff00022ff034402f0344550f0334430f0233320ff022200fff00002fffff004
-- 017:222000ff3333430023444430234434430223330278803003222332004320ffff
-- 018:ffffff04ffffff04ffffff04ffffff04fffff024fffff023ffffff03ffffff02
-- 019:4320ffff4420ffff4320ffff430fffff430fffff5550ffff3330ffff200fffff
-- 020:fffff044fffff044ffff0444fff04432ff044422ff035550ff033330fff0000f
-- 021:3220ffff32020fff20320fff20220fff02320fff022220ff022220fff0220fff
-- 022:fffff004fff00004ff053444ff033443ff033222ff033000fff00f02ffffff02
-- 023:4320ffff4320ffff430fffff420fffff220fffff0020ffff2220ffff220fffff
-- 024:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0202
-- 025:222000ff333343002344443023443443022333027880300322233200334430ff
-- 026:ffff0230ffff0233fffff033ffff0232ffff0233ffff0223ffff0222fffff022
-- 027:234440ff0444320f444220ff44220fff5550ffff3330ffff200fffff0fffffff
-- 028:222000ff3333430023444430234434430223330278803003222332003334440f
-- 029:fffff030fffff033ffff0333fff03332ff033322ff022220ff022220fff0000f
-- 030:222443200004420f2004320f2004320f0035550ff033330fff0000ffffffffff
-- 031:ffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff0034
-- 032:ffffffffffffffffffffffffffffffffffffffffffffffff000fffff45500fff
-- 033:fff02334fff02334fff02330fff02307fff02230ffff0223fff00022ff034402
-- 034:445550ff444440ff000000ff88995f0f000000ff33440fff222000ff33334300
-- 035:f0344550f0334430f0233320ff022200ff000002ff022002ff022330ff022223
-- 036:234444302344344302233302788030032223320022235550000333302204320f
-- 037:00000fff4445500f2222000f3000ffff000fffffffffffffffffffffffffffff
-- 038:ffffffffffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0dd
-- 039:ffffffff0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fff
-- 040:fff0000dff067780f0677888f0677780f0667700ff00000dffff0e0dffff00dd
-- 041:d0000fff0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fff
-- 042:ffffffffffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffff
-- 043:ffff0ee0ffff0ed0ffff0eddfff0eed0ff00ed0ff0dddd0ff0dddd0fff0dd0ff
-- 044:eee0ffffeee0ffff0e5e0fff0d5e0ffff0ee00fff0e5550ff0eeee0ff0ee00ff
-- 045:ffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0ddfff0000d
-- 046:0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fffd0000fff
-- 047:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffffff0e
-- 048:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffee0fffff
-- 049:ffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffffffffffff
-- 050:fffff0d0fffff0d0fffff0e0fffff0e0fff00eddff0ddddeff0ddddefff00000
-- 051:ee0fffffe50fffff550fffff5e0fffff5e0fffff5550ffffeee0ffffdd0fffff
-- 052:ffffff05ffffff05fffff055fffff055ffff055dfff0e555fff0eeeefff0ee00
-- 053:ed0fffffed0fffffd0ffffffd00fffff0dd0ffffdddd0fffdddd0fff0ed0ffff
-- 054:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddfffff0e0
-- 055:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeed0ffff
-- 056:fffff0e0fffff0d0fffff0e0fffff0e5fffff055ffff0e55ffff0eeefffff0dd
-- 057:eed0ffffe5e0ffff55e0ffff5ed0ffffd00fffff5d0fffffed0fffff00ffffff
-- 058:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffff0ee0
-- 059:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeee0ffff
-- 060:ffff0ee0ffff0ed0ffff0ed0fff0ded0fff0eed0ff0dddd0ff0dddd0fff0dd0f
-- 061:eee0ffffde50ffff055d0fff0eed0fff0eed0fff0e5550ff0eeee0fff0d00fff
-- 062:fffffffffffffffffff00000ff0deeeef0de55e0f0d0eee00dd0dee00ddd0de0
-- 063:ffffffffffffffffffffffff000fffffdee00fffdd5ee0ffdeeeee0fddd00000
-- 064:0ddd0dd006770770f0000000f0e0ff0d0e0fff0e0e0fff0e0e0ff0e00e0ff0e0
-- 065:ddd07795677000000000de0f0ff0e0ff0fff050f0fff050ffff050fffff050ff
-- 066:0ddd0dd006770770f0000000f0e0f0d0f0e0f0e0f0e0ff0eff0e0f0eff0e0ff0
-- 067:ddd07795677000000000de0ffff0e0fffff050ff0ff050ff0fff050fe0ff050f
-- 068:fffffffffffffffffffffffffffffffffffff000ffff0deefff0dd0eff0d00dd
-- 069:ffffffffffffffffffffffffffffffff00ffffffe50fffffeee0ffffd0ee50ff
-- 070:f0d0f0ddf0e0f00d0e50f0d00e0ff0e00e0f0e0f050f0e0f050f050f00ff00ff
-- 071:06778870d0000000d0d0f0e00e0ff0e50e0ff0e0f0e0f0e0f050f050f00ff00f
-- 072:fffffffffffffffffffffffffffff000ffff0deefff0dd0e000d00dd0ed0f0dd
-- 073:ffffffffffffffffffffffff00ffffffe50fffffeee0000fd0ee50e006778870
-- 074:0e0f0edd050f0e0d050f0e0f00ff050fffff050fffff00ffffffffffffffffff
-- 075:000000e00d0d0fe00ee0f0e0f0e0f050f050f00ff050fffff00fffffffffffff
-- 076:00ff00ff050f050f050f0e0f0e0f0e0f0e0ff0e00e50f0d0f0e0f00df0d0f0dd
-- 077:f00ff00ff050f050f0e0f0e00e0ff0e00e0ff0e5d0d0f0e0d000000006778870
-- 078:ff0d00ddfff0dd0effff0deefffff000ffffffffffffffffffffffffffffffff
-- 079:d0ee50ffeee0ffffe50fffff00ffffffffffffffffffffffffffffffffffffff
-- 080:ffffffff000000ffe55eee0f000e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 081:ffffffffff000000f0ee55ee0000e00055e0e0ffeeeee0ff55eddd0f00000d0f
-- 082:f0e06779f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 083:97660d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 084:ffffffffff000ffff0ddd0ffff0e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 085:fffffffffff000ffff0ddd0f0000e0ff55e0e0ffeeeee0ff55eddd0f00000d0f
-- 086:f0e06677f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 087:99760d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 088:0ddddddd0e5eeeee0dddddddf000ded5fff0d555fff05555ff0e5555ff0e5500
-- 089:ddddddd0eeeee5e0ddddddd05ddd000f55ed0fff55ee0fff55edd0ff00edd0ff
-- 090:ff0eee08ff0ddd00fff0ddddffff0dddfffff00dfffffff0ffffffffffffffff
-- 091:80ddd0ff00ddd0ffdddd0fffddd0ffffd00fffff0fffffffffffffffffffffff
-- 092:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5506
-- 093:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff60edd000
-- 094:eee00006000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 095:60000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 096:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5509
-- 097:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff80edd000
-- 098:eee00008000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 099:80000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 100:f00000ff0eeeee0f0ddde50f0dd5e5e00ddde5e00d0009e00d0000e00ddde5e0
-- 101:0ddde5e00ddde5e00ddde5e0088888e0077777e00ddde5e00ddde5e00ddde5e0
-- 102:0ddde5e0f00000e00ddde5e00ddde5e00dd5e5e00ddde50f0ddde50ff00000ff
-- 103:ffffffffffffffffff0ffffff0e00ffff0dee000f05dde55f0d55eddff0dded0
-- 104:fffffffffff00fffff0ed0fff0ed80ff00ed0fff5550ffffddd0ffff00d00fff
-- 105:fff00ed0ffff0eddffff0eddfff00ed0ff080ed0fff0ed0fffff00ffffffffff
-- 106:00dee0ffddddde0fddd55d0f000dd50ffff00d0ffffff0ffffffffffffffffff
-- 107:ffffffffffffffffffffffffffffffffffffffffffffff99fffff995fffff955
-- 108:ffffffffffffffffffffffffffffffffffffffff99ffffff599fffff5599ffff
-- 109:fffff955fffff955fffff999ffffff99ffffffffffffffffffffffffffffffff
-- 110:5599ffff5599ffff999fffffffffffffffffffffffffffffffffffffffffffff
-- 111:ffffffffffffffffffffff77fffff788ffff7889fff78899ff788995f7889955
-- 112:ffffffff7fffffff8777ffff88877fff99887fff999887ff5599887f5599887f
-- 113:f7889955ff788995fff78999ffff8888ffff7888fffff77fffffffffffffffff
-- 114:5599887f5999887f9998877f888877ff77ffffffffffffffffffffffffffffff
-- 115:ffffffffffffffffffff6f6ffff6f868ffff86fffff66fffff668ffff6f8ffff
-- 116:ffffffffffffffff6fffffff66f6ffff868f6fffff68f6fffff68fffffff66ff
-- 117:ff66fffffff86fffff6f8ffffff668f8ffff6686fffff6f6ffff6fffffffffff
-- 118:ffff8f6fffff66fffff68f6fff6866ff86866ffff6f6ffffff6fffffffffffff
-- 119:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0007f0ed0067f0ed0788
-- 120:ffffffff00000fff555550ffeeeeee0fdddddd0f7000dd0f7600dd0f8770dd0f
-- 121:f0ed0777f0ed0777f0ed0067f0ed0007f0edddddf0edddddff000000ffffffff
-- 122:7770dd0f7770dd0f7600dd0f7000dd0fdddddd0fdddddd0f000000ffffffffff
-- 123:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0000f0ed0000f0ed0009
-- 124:ffffffff00000fff555550ffeeeeee0fdddddd0f0900dd0f9000dd0f0000dd0f
-- 125:f0ed0055f0ed0000f0ed0008f0ed0080f0edddddf0edddddff000000ffffffff
-- 126:5800dd0f8000dd0f0000dd0f0000dd0fdddddd0fdddddd0f000000ffffffffff
-- 127:ffffffffff000000f04444440333333303222222032000000320000003200099
-- 128:ffffffff000000ff4444440f3333333022222220000002200099022099000220
-- 129:032099550320009903200000032000000322222203222222f0000000ffffffff
-- 130:5555022099000220009902200000022022222220222222200000000fffffffff
-- 131:ffffffffff000000f04444440333333303222222032000000320000003207777
-- 132:ffffffff000000ff4444440f3333333022222220000002200000022077770220
-- 133:032055550320777703200000032000000322222203222222f0000000ffffffff
-- 134:5555922077770220000002200000022022222220222222200000000fffffffff
-- 135:ffffffffff000000f0775556f0775556f077eee6f077ddd6f0770000ff00ffff
-- 136:ffffffff000fffff55500fff555550ffeeeed80fddd000ff000fffffffffffff
-- 137:ffffffffffffffffffffffffffffffffffffff00fff00099ff055555ff0eeeee
-- 138:ffffffffffffffffff00000000555555999999999999998855555555eee89eee
-- 139:ffffffffffffffff0000000055555555999999998888888855555555eeeeeeee
-- 140:ffffffffffffffff000000ff55555500999999998888888855555555eeeeeeee
-- 141:ffffffffffffffffffffffff0000ffff999900008888888855555555ee87eeee
-- 142:ffffffffffffffffffffffffffffffff0fffffff8000ffff55550fffeeee0fff
-- 143:ff0dddddff0dddd5ff0dddddfff00000fffff0eefffff0eeffffff0effffff0e
-- 144:ddd89dddddd89d5dddd89ddd0008900055589555e5585555ee585555eee8e555
-- 145:ddddddddddddd5dddddddddd0000000050000000507999775066666650000000
-- 146:dddddddddddd5ddddddddddd000000000000eeee7770eeee6660eeee0000eeee
-- 147:dd87dddddd87dddddd87dddd00870000ee87eeddee87edddee87edd0ee87ddd0
-- 148:dddd0fffdd5d0fffdddd0fff0000ffff0fffffff0fffffffffffffffffffffff
-- 149:ffffff0efffff0e0ffffff00fffffff0fffffff0ffffffffffffffffffffffff
-- 150:eeeeeeeeeeeee000eeeee060eeeee060eeeee0600eeee06000eee06000eee060
-- 151:eeeeeeee00000000666066607770777077707770788088807890999078808880
-- 152:eeeeeeee00000000666066607770776077707760888077609980776088807760
-- 153:ee8eddd0ee8ddd0dee8ddd00eedddd0feedddd0fedddd00feddd00ffdddd00ff
-- 154:ffffffff0fffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 155:00eee06000eee060f0dee060f00de060f00dd060f050d00005500ddd05550ddd
-- 156:788088807880888077707770777077706660666000000000dddddddddddddddd
-- 157:888077608880776077707760777077606660666000000000dddddddddddddddd
-- 158:dddd00ffdddd00ffdddd0fffddd00fffddd00fffdd0d0fffd00dd0ffd0ddd0ff
-- 159:fffffff0fffffff0ffffff0effffff05ffffff05fffff055fffff055ffff0558
-- 160:5555500d5555ee005555eedd555eeddd555eeddd555edddd555edddd887eddd0
-- 161:dddddddddddddddd00dddddddd000000d0ffffff0fffffff0fffffffffffffff
-- 162:ddddddd0dddddd00dddd00dd0000ddddffff0dddffff0dddfffff0ddffffff0d
-- 163:0dddd0ffeddddd0fdedddd0fdedddd0fddedddd0ddeeeed0deeeeed0ee8887dd
-- 164:ffffffffffffffffffffffffffffffffffffffffffffffffffffffff0fffffff
-- 165:ffff0e58ffff0ee7ffff0dd6fffff0defffff0deffffff0dffffff0dfffffff0
-- 166:887edd0f776ed0ff666edd0feeeeed0feeeeed0feeeeed0feeeeedd0deeeeed0
-- 167:ffffff0dfffffff0ffffff0dffffff0effffff0effffff0efffff0eefffff0ee
-- 168:ee8887ddee7776ddee6666ddeeedddd0eeedddd0eedddd0feedddd0feeddd0ff
-- 169:0fffffff0fffffff0fffffffffffffffffffffffffffffffffffffffffffffff
-- 170:fffff000ffff0555ffff0eeeffff0dddffff0dd0ffff0dd0fffff00fffffffff
-- 171:deeeeed055555555eeeeeeeedddddddd000ddd00000ddd00fff000ffffffffff
-- 172:000000ff5555550feeeeee0fdddddd0f00dddd0f00dddd0fff0000ffffffffff
-- 173:ff0000eef0555555f0eeeeeef0ddddddf0dd0000f0dd0000ff00ffffffffffff
-- 174:edddd00055555555eeeeeeeeddddddddddd0000dddd0000d000ffff0ffffffff
-- 175:000fffff5550ffffeee0ffffddd0ffffddd0ffffddd0ffff000fffffffffffff
-- 176:ffffffffffffffffffffffffff000000f0e55555f0e55555f0eeeeeef0eeeeee
-- 177:f00000ff05eeee0f05eeee0f05eeee0055eeee5555555555eeeeeeeeeeeeeeee
-- 178:ffffffffffffffffffffffff00ffffff550fffff550fffffee0fffffee0fffff
-- 179:f0eeeeeef0edddddf0edddddf0ed0000f0ed7777f0edddddf0edddddf0eddddd
-- 180:eeeeeeeedddddddddddddddd0000000077777777dddddddddddddddddddddddd
-- 181:ee0fffffdd0fffffdd0fffffdd0fffffdd0fffffdd0fffffdd0fffffdd0fffff
-- 182:f0edddddf0888000f0880008f0800088ff000888ff008880ffff000fffffffff
-- 183:dddddddd8880008888000888800088800008880000888000ff000fffffffffff
-- 184:dd0fffff800fffff000fffff0080ffff0880ffff8880ffff000fffffffffffff
-- </SPRITES1>

-- <MAP1>
-- 000:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 001:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 002:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060502010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 003:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708090a0808090000000000000b0c000000000000000000000d0e0000000000000000000000000b0c0d0e0f0010000000000000000a0801121a0808090a080809000000000b0c00000d0e00000000000000000d0e0b0c00000a0808090a0808090a03130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 004:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201041515151516151515151515151515151515151515151515151515151515151515151515151515151515151515151516151515151515151515151515151515151515151515151515151515151515151515161515151515151515151515151515151517110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 005:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708191a1818191000000000000b0c0000000000000000000000000000000000000000000000000b0c00000f0010000000000000000a1818191a1818191a181819100000000b0c00000000000000000000000000000b0c00000a1818191a1818191a13130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 006:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201041b1c1d1b1b1c1000000000000e1f1000000000000000000000000000000000000000000000000e1f10000f0010000000000000000d1b1b1c1d1b1b1c1d1b1b1c100000000e1f10000000000000000000000000000e1f10000d1b1b1c1d1b1b1c1d17110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 007:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708090a0808090000000000000b0c0000000000000000000000000000000000000000000000000b0c0000002120000000000000000a022324252808090a080809000000000b0c00000000000000000000000000000b0c00000a0808090a0808090a03130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 008:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010418191a1818191000000000000e1f1000000000000000000000000000000000000000000000000e1f10000f00100000000000062728292a2b2c2818191a181819100000000e1f16272d2e200000000000000000000e1f10000a1818191a1818191a17110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 009:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708191a1818191000000000000b0c0000000000000000000000000000000000000000000000000b0c00000f001000000000000f2031323334353818191a181819100000000b0c0f203132300000000000000000000b0c00000a1818191a1818191a13130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 010:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201041b1c1d1b1b1c1000000000000e1f1000000000000000000000000000000000000000000000000e1f10000f00100000000000063738393a3b3c3b1b1c1d1b1b1c100000000e1f16373839300000000000000000000e1f10000d1b1b1c1d1b1b1c1d17110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 011:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708090a0808090000000000000b0c00000000000000000d3e3f300000000000000000000000000b0c00000f001000000000000041424348090a0808090a080809000000000b0c00414243400000000000000000000b0c00000a0808090a0808090a03130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 012:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010418191a1818191000000000000e1f1000000000000000044546400000000000000000000000000e1f10000f001000000000000748494a48191a1818191a181819100000000e1f1748494a400000000000000000000e1f10000a1818191a1818191a17110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 013:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030708191a181819100000000b4c4d4c4e400000000000000f4059100000000000000000000000000b0c00000f001000000000000041525348191a1818191a181819100000000b0c00415253400000000000000000000b0c00000a1818191a1818191a13130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 014:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201041b1c1d1b1b1c1000000000000e1f10000000000354545454545455555555555555555555555454545454545454565000000003545454545454565b1c1d175d485003545454545454545454545454545454545454565f10000d1b1b1c1d1b1b1c1d17110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 015:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403070000000000000000000000000b0c000000000003130403040304030403040304030403040304030403040304030700000000095403040304030700000000000000031304030403040304030403040304030403040a5c000000000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 016:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010410000b4c4d4c4e40000000000e1f1000000000071102010201020102010201020102010201020102010201020104100000000b520102010201041b4c4e40000000071102010201020102010201020102010201020c5f100000000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 017:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403070000000000000000000000000000000000000003130403040304030403040304030403040304030403040304030700000000095403040304030700000000000000031304030403040304030403040304030403040a500b4c4d485000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 018:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010410000000000000000000000000000000000000071102010201020102010201020102010201020102010201020104100000000b5201020102010410000000000000071102010201020102010201020102010201020c50000000000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 019:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5f500000000000000000075d4c4d4850000000000313040304030403040304030403040d5e5d5e5d5e5d5e5d5e5d5f50000000006e5d5e5d5e5d5f500000000b4c4e416304030403040304030403040304030403040a500000000000000000000000016d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e530403040304030403040304030e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 020:0000a0808090a080809026368090000000000000b0c00000f001000000000000d0e00000b0c0000000000000000000d0e000000000000000b0c00000a0801121a0808090a0808090000000000000b0c0000000000071102010201020102010201020104100000000b0c0d0e0f0010000000000000000a0801121a0808090a08080900000b52010201020102010201020102010201020c5c00000a0808090b4c4d485a0808090d0e000000000f0010000d0e0000000000000b0c0d0e00000b52010201020102010201020c500a0801121a0808090a0808090d0e000000000000000000000000000000000000000000000
-- 021:515151515151515151515151515151515151515151515151515151515151615151515151515151515151515151515151615151515151515151515151515151515151515151516151515151515151515151515151513130403040304030403040304030705151515151515151515151516151515151515151515151515151515151515151954030403040304030403040304030403040a5515151515151515151515151515151515151515151515151515151515151515151515151515151954030403040304030403040a551515161515151515151515151515151510000000000000000000000000000000000000000
-- 022:0000a1818191a1818191a1818191000000000000b0c00000f00100000000000000000000b0c0000000000000000000000000000000000000b0c00000a1818191a1818191b4c4d4c4e40000000000b0c0000000000071102010201020102010201020104100000000b0c00000f0010000000000000000a1818191a181b4c4e48181910000b52010201020102010201020102010201020c5c00000a1818191a1818191a1818191000000000000f00100000000000000000000b0c000000000b52010201020102010201020c500a1818191a1818191a1818191000000000000000000000000000000000000000000000000
-- 023:0000d1b1b1c1d1b1b1c1d1b1b1c1000000000000e1f10000f00100000000000000000000e1f1000000000000000000000000000000000000e1f10000d1b1b1c1d1b1b1c1d1b1b1c1000000000000e1f1000000000031304030403040304030403040307000000000e1f10000f0010000000000000000d1b1b1c1d1b1b1c1d1b1b1c10000954030403040304030403040304030403040a5f10000d1b1b1c1d1b1b1c1d1b1b1c1000000000000f00100000000000000000000e1f100000000954030403040304030403040a500d1b1b1c1d1b1b1c1d1b1b1c1000000000000000000000000000000000000000000000000
-- 024:0000a022324252808090a0808090000000000000b0c00000021200000000000000000000b0c0000000000000000000000000000000000000b0c00000a0808090a0808090a0808090000000000000b0c0000000000071102010201020102010201020104100000000b0c0000002120000000000000000a022324252808090a08080900000b52010201020102010201020102010201020c5c0b4c4d4858090a0808090a0808090000000000000021200000000000000000000b0c0000000004660506050605060506050605600a022324252808090a0808090000000000000000000000000000000000000000000000000
-- 025:0000a166a2b2c2818191a1817686d2e200000000e1f10000f00100000000000000000000e1f1000000000000000000000000000000000000e1f10000a1818191a1818191a181819100000075d4c4d485000000000031304030403040304030403040307000000000e1f10000f00100000000000062728292a2b2c2818191a181b4c4e400954030403040304030403040304030403040a5f10000a1818191a1818191a1818191000000000000f00100000000000000000000e1f10000000000000000000000000000f0010000a166a2b296a6b6c6a1818191000000000000000000000000000000000000000000000000
-- 026:0000a1d6334353818191a181f203132300000000b0c00000f00100000000000000000000b0c0000000000000000000000000000000000000b0c00000a1818191a1818191a1818191000000000000b0c0000000000071102010201020102010201020104100000000b0c00000f001000000000000f2031323334353818191a18181910000b52010201020102010201020102010201020c5c00000a1818191a1818191a1818191000000000000f00100000000000000000000b0c00000000000000000000000000000f0010000a1d63343f2031323a1e6f607170000000000000000000000000000000000000000000000
-- 027:0000d127a3b3c3b1b1c1d1b16373839300000000e1f10000f00100000000000000000000e1f1000000000000000000000000000000000000e1f10000d1b1b1c1d1b1b1c1d1b1b1c1000000000000e1f1000000000031304030403040304030403040307000000000e1f10000f00100000000000063738393a3b3c3b1b1c1d1b1b1c10000954030403040304030403040304030403040a5f10000d1b1b1c1b4c4d485d1b1b1c1000000000000f0010000b4c4d48500000000e1f10000000000000000000000000000f0010000d127a3b363738393d1374757670000000000000000000000000000000000000000000000
-- 028:0000a0808090a080d3e3f3800414243400000000b0c00000f00100000000000000000000b0c0000000000000000000000000000000000000b0c00000d3e3f390a0808090b4c4d4c4e40000000000b0c0000000000071102010201020102010201020104100000000b0c00000f001000000000000041424348090a080b4c4e48080900000b52010201020102010201020102010201020c5c00000a0808090a0808090a080d3e3f30000000000f00100000000000000000000b0c00000000000000000000000000000f0010000a080809004142434a0778797a70000000000000000000000000000000000000000000000
-- 029:0000a1818191a18144546481748494a400000000e1f10000f00100000000000000000000e1f1000000000000000000000000000000000000e1f1000044546491a1818191a1818191000000000000e1f1000000000031304030403040304030403040307000000000e1f10000f001000000000000748494a48191a1818191a18181910000954030403040304030403040304030403040a5f10000a1818191a1818191a181445464000000b4c4d4850000000000000000b4c4e4f10000000000000000000000000000f0010000a1818191748494a4a1778797a70000000000000000000000000000000000000000000000
-- 030:0000a1818191a181f40591810415253400000000b0c00000f00100000000000000000000b0c0000000000000000000000000000000000000b0c00000f4059191a1818191a1818191000000000000b0c0000000000071102010201020102010201020104100000000b0c00000f001000000000000041525348191a1818191a18181910000b52010201020102010201020102010201020c5c00000a1818191a1818191a181f405910000000000f00100000000000000000000b0c00000000000000000000000000000f0010000a181819104152534a177b7c7a70000000000000000000000000000000000000000000000
-- 031:4545454545454545454545454545454545454545555555555555555555555545454545454545454545454545454545454545454545650000e1f1354545454545454545454545454545454545454545454545454545403040304030403040304030403040454545454545454545454545454545454545454545454545454545454545454530403040304030403040304030403040304030454545454545454545454545454545456500000000f00100000000000000000000e1f1354545454545555555555555555545454545454545454545454545454545454545450000000000000000000000000000000000000000
-- 032:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010410000b0c0b52010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020104100000000f00100000000000000000000b0c0b52010201020102010201020102010201020102010201020102010201020102010200000000000000000000000000000000000000000
-- 033:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030700000e1f1954030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040307000000000f00100000000000000000000e1f1954030403040304030403040304030403040304030403040304030403040304030400000000000000000000000000000000000000000
-- 034:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 035:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 036:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060502010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 037:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000000f001d0e0a0808090a0808090a080112100000000b0c00000000000000000d0e0b0c0000000000000f0010000d0e0a0808090a0808090a080112100000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 038:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c551515151515151515151516151515151515151515151515151515151515151515151515151615151515151515151515151515151515151515151515151515151515151515151516151515151515151515151515151517110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 039:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000000f0010000a1818191a1818191a181819100000000b0c000000000000000000000b0c0000000000000f00100000000a1818191a1818191a181819100000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 040:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f100000000000000000000f0010000d1b1b1c1d1b1b1c1d1b1b1c100000000e1f100000000000000000000e1f1000000000000f00100000000d1b1b1c1d1b1b1c1d1b1b1c100000000e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 041:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c00000000000000000000002120000a0808090a0808090a080809000000000b0c000000000000000000000b0c0000000000000021200000000a022324252808090a080809000000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 042:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f100000000000000000000f0010000a1818191a1818191a181819100000000e1f1000000000000000000008a9ad2e200000000f00100000000a166a2b2c2818191a181819100000000e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 043:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000000f0010000a1818191a1818191a181819100000000b0c000000000000000000000f203132300000000f00100000000a1d6334353818191a181819100000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 044:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f100000000000000000000f0010000d1b1b1c1d1b1b1c1d1b1b1c100000000e1f1000000000000000000006373839300000000f00100000000d127a3b3c3b1b1c1d1b1b1c100000000e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 045:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000000f001d3e3f3808090a0808090a080809000000000b0c0000000000000000000000414243400000000f00100000000a0808090a0808090a080809000000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 046:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f100000000000000000000f001445464818191a1818191a181819100000000e1f100000000000000000000748494a400000000f0010000000035454565a1818191a181819100000000e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 047:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000000f001f40591818191a1818191a181819100000000b0c0000000000000000000000415253400000000f0010000000095403070a1818191a181819100000000b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 048:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f1000000000000000000354545454545455555555555555555555555555555454545456500000000354545454545454545454545454545454510201020454545454545454545456500e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 049:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500b0c000000000000000000031304030403040304030403040304030403040304030403040a50000000031304030403040304030403040304030403040304030403040304030403040a500b0c00000000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 050:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500e1f100000075d4c4d4c4e471102010201020102010201020102010201020102010201020c50000000071102010201020102010201020102010201020102010201020102010201020c500e1f10000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 051:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500000000000000000000000031304030403040304030403040304030403040304030403040a50000000031304030403040304030403040304030403040304030403040304030403040a500b4c4d485000000000000003130403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 052:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500000000000000000000000071102010201020102010201020102010201020102010201020104545454520102010201020102010201020102010201020102010201020102010201020c50000000000000000000000007110201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 053:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5aa00b4c4d4c4e400000000000031304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500000000000000000000000016d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5
-- 054:0000a080809026368090a080809000000000d0e0b0c0000000000000f0010000d0e00000b0c0000000000000000026368090a0808090a08011210000b0c000000000000000000071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b0c000000000b4c4d4850000a0801121a0808090a0808090d0e000000000b0c000000000d0e0f0010000000000000000d0e0b0c000000000000000000000d0e0b0c0000000000000a0808090a0801121a080809000000000b0c0d0e000000000f0010000d0e000000000
-- 055:515151515151515151515151515161515151515151515151515151515151515151515151515151516151515151515151515151515151515151515151515151515151515151516131304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a55151515151515151515151515151515151515151515151515151516151515151515151515151515151515151515151515151515151515151515151515161515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151
-- 056:0000a1818191a1818191a1818191000000000000b0c0000000000000f001000000000000b0c00000000000000000a1818191a1818191a18181910000b0c000000075d4c4d4850071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b0c000000000000000000000a1818191a1818191a1818191000000000000b0c0000000000000f00100000000000000000000b0c0000000000000000000000000b0c0000000000000a1818191a1818191a181819100000000b0c0000000000000f0010000000000000000
-- 057:0000d1b1b1c1d1b1b1c1d1b1b1c1000000000000e1f1000000000000f001000000000000e1f10000000000000000d1b1b1c1d1b1b1c1d1b1b1c10000e1f100000000000000000031304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500e1f100000000000000000000d1b1b1c1d1b1b1c1d1b1b1c1000000000000e1f1000000000000f00100000000000000000000e1f1000000000000000000000000e1f1000000000000d1b1b1c1d1b1b1c1d1b1b1c100000000e1f1000000000000f0010000000000000000
-- 058:0000a022324252808090a0808090000000000000b0c00000000000000212000000000000b0c00000000000000000a0808090a0808090a08080900000b0c000000000000000000071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b4c4d4850000000000000000a0808090a0808090a0808090000000000000b0c0000000000000021200000000000000000000b0c0000000000000000000000000b0c0000000000000a022324252808090a080809000000000b0c000000000000002120000000000000000
-- 059:0000a166a2b2c2818191a1818191000000000000e1f1000000000000bacad2e200000000e1f10000000000000000a1818191a1818191a18181910000b4c4d4c4e400000000000031304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500e1f100000000000000000000a181768682da8191a1818191000000000000e1f1000000000000f00100000000000000000000e1f1000000000000000000000000e1f16272d2e20000a166a2b2c2818191a181819100000000e1f1000000000000f0010000000000000000
-- 060:0000a1d6334353818191a1818191000000000000b0c0000000000000f203132300000000b0c00000000000000000a1818191a1818191a18181910000b0c000000000000000000071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b0c000000000000000000000a181f20313238191a1818191000000000000b0c0000000000000f00100000000000000000000b0c0000000000000000000000000b0c0f20313230000a1d6334353818191a181819100000000b0c0000000000000f0010000000000000000
-- 061:0000d127a3b3c3b1b1c1d1b1b1c1000000000000e1f10000000000006373839300000000e1f10000000000000000d1b1b1c1d1b1b1c1d1b1b1c10000e1f100000000000000000031304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500e1f100000000b4c4d4850000d1b163738393b1c1d1b1b1c10075d4850000e1f1000000000000f00100000000000000000000e1f1000000000000000000000000e1f1637383930000d127a3b3c3b1b1c1d1b1b1c100000000e1f1000000000000f0010000000000000000
-- 062:0000a08080d3e3f38090a0808090000000000000b0c00000000000000414243400000000b0c00000000000000000a0808090a080d3e3f38080900000b0c000000075d4c4d4850071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b0c000000000000000000000a080041424348090a0808090000000000000b0c00000d3e3f300f00100000000000000000000b0c0000000000000000000000000b0c0041424340000a0808090a0808075d4c4e4900075d485b0c0000000000000f0010000000000000000
-- 063:0000a181814454648191a1818191000000000000e1f1000000000000748494a400000000e1f1b4c4e4000075e400a1818191a1814454648181910000e1f100000000000000000031304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040a500e1f100000000000000000000a181748494a48191b4c4e491000000000075e4f1000044546400f00100000000000000000000e1f1000000000000000000000000e1f1748494a40000a1818191a1818191a181819100000000e1f1000000000000f0010000000000000000
-- 064:0000a18181f405918191a1818191000000000000b0c00000000000000415253400000000b0c00000000000000000a1818191a181f405918181910000b0c000000000000000000071102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c500b0c000000000000000000000a181041525348191a1818191000000000000b0c00000f4059100f00100000000000000000000b0c0000000000000000000000000b0c0041525340000a1818191a1818191a181819100000000b0c0000000000000f0010000000000000000
-- 065:454545454545454545455555555555555555555555555555555545454545454545454565e1f1000000000000000035454545454545454545454545454545454545454545454545403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403045454545454545454545454545454545454565b1c1d1b1b1c1000000000000e1f13545454545455555555555555555555555555555555545454545454545454545454545454545454545454545454545454545454545454545454545454545454545454545454545454545
-- 066:102010201020102010201020102010201020102010201020102010201020102010201041b0c00000000000000000b5201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201041000000000000000000000000b0c0b520102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 067:304030403040304030403040304030403040304030403040304030403040304030403070e1f1000000000000000095403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403070000000000000000000000000e1f19540304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 102:d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7e7f7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:0818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7e7f7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:2838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7e7f7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:2838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7e7f7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:0818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7e7f7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:5868787878787878787878785868787878787878787878785868787878787878e7f7787858687878787878787878787858687878787878e7f7787878000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:0818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7d7e7f7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:2838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7d7e7f7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:0818d7d7d7d7d7d7d7d7d7d70818d7d78898a8b8d7d7d7d70818d7d7d7d7d7d7e7f7d7d708188898a8b8d7d7d7d7d7d70818d7d7d7d7d7c8d8d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:2838d7d7d7d7d7d7d7d7d7d72838d7d7e8f80919d7d7d7d72838d7d7d7d7d7d7e7f7d7d72838e8f80919d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:0818d72980803929808039d70818d7d749596979d7d7d7d70818d729808039d7e7f7d7d7081849596979d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:2838d7899999a9899999a9d72838d7d7b9c9d9e9d7d7d7d72838d7899999a9d7e7f7d7d72838b9c9d9e9d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:0818d7f90a1a93f90a1a93d70818d7d7d7d7d7d7d7d7d7d70818d7f90a1a93d7e7f7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:2838d72a3a4a342a3a4a34d72838d7d7d7d7d7d7d7d7d7d72838d72a3a4a34d7e7f7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:0818d75a6a6a7a5a6a6a7ad70818d7d7d7d7d7d7d7d7d7d70818d75a6a6a7ad7e7f7d7d70818d7d7d7d7d7d7d7d7d7d70818d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:2838d72a8181342a818134d72838d7d7d7d7d7d7d7d7d7d72838d72a818134d7e7f7d7d72838d7d7d7d7d7d7d7d7d7d72838d7d7d7d7d7e7f7d7d7d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP1>

-- <FLAGS1>
-- 000:00101010101010100000000000000000000000101000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020202020000000001010501020201010101010101010100000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </FLAGS1>

-- <TILES2>
-- 000:ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 001:bbbbbbbbbaaaaaaabacabbaabaaaaabbbaaaaaaabaaaaaaabaaaaaaabaaaaaaa
-- 002:bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaaabbaaaaaaaabbaaaaaaaabbaaaaaaaabb
-- 003:bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa11aaaa11aaaa11aaaa11aaaaaa
-- 004:bbbbbbb0aaaaaaa0aa11caa011aaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0
-- 005:baaaaaaabaaaaaaabaaaaaaabaaaaaaabacaaa11baaa11aabaaaaaaa00000000
-- 006:aaaaaa11aaaa11aaaa11aaaa11aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000
-- 007:bbaaaaaaaabbaaaaaaaabbaaaaaaaabbaaaaaaaaaaaaaaaaaaaaaaaa00000000
-- 008:aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0bbaacaa0aabbaaa0aaaaaaa000000000
-- 009:bbbbbbbbbaaaaaaabacabbaabaaaaabbaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 010:bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 011:bbbbbbb0aaaaaaa0aa11caa011aaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 012:01abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa1
-- 013:a1101010a1101010a1101010a1101010a1101010a1101010a1101010a1101010
-- 014:0eeeeeee0ddddddd00000000fff95555fff99999ffffffffffffffffffffffff
-- 015:eeeeeee0ddddddd00000000055559fff99999fffffffffffffffffffffffffff
-- 016:cb0aaaaacb0baaaacb0abbaacb0aaabbcb0aaaaacb0aaaaacb0aaaaacb000000
-- 017:aaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0abbaaca0aaabbaa0aaaaaaa0a0000000a
-- 018:baaaaa0abaaaaa0abaaaaa0abaaaaa0abacaaa0abaaa110abaaaaa0a0000000a
-- 019:00000000bbbbbbbb1abbbaaa1abbbaaa1ab0baaa1abbbaaa1111111100000000
-- 020:00000000bbbbb111aa111010aa111010aa101010aa1110101111111100000000
-- 021:cb0bbbbbcb0aaaaacb0aaaaacb0aaaaacb0aaa11cb0a11aacb01aaaacb0aaaaa
-- 022:bbbbbb0aaaaaaa0aaa11ca0a11aaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0a
-- 023:bbbbbb0abaaaaa0abacabb0abaaaaa0abaaaaa0abaaaaa0abaaaaa0abaaaaa0a
-- 024:0b0000000ba011110ba0aaaa0ba0bbbb0ba0bbbb0ba0aaaa0ba0aaaa0ba0aaaa
-- 025:0000000011111111aaaaaaaabbbbbbbbbbbbbbbbaaaaaaaaaaaaaaaaaaaaaaaa
-- 026:cb0aaaaacb0baaaacb0abbaacb0aaabbcb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 027:aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 028:baaaaa0abaaaaa0abaaaaa0abaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 029:0ba0aaaa0ba011110ba011110ba0aaaa0ba011110ba011110ba011110ba01111
-- 030:aaaaaaaa1111111111111111aaaaaaaa11111111111111111111111111111111
-- 031:0ba000000ba011110ba011110ba000000ba011110ba000000ba0111100000000
-- 032:0000000011111111111111110000000011111111000000001111111100000000
-- 033:cccccccccccccccccbbbbbbbc0000000c0a0b0a0c0a0b0a0c0000000aaaaaaaa
-- 034:ccccccccccccccccbbbbbbbb00000000b0a0b0a0b0a0b0a000000000aaaaaaaa
-- 035:cccccccacccccccabbbbbbba0000000ab0a0b0aab0a0b0aa0000000aaaaaaaaa
-- 036:ccccccccc0bbbbbbc0000000c0bbbbbbc000aaaac0aaaaaac0000000ffffffff
-- 037:ccccccccbbbbbbbb00000000bbbbbbbbaaaa0000aaaaaaaa00000000ffffffff
-- 038:ccccccccbbbbbbbb00000000bbbbbbbb0000aaaaaaaaaaaa00000000ffffffff
-- 039:cccccccabbbbbb0a0000000abbbbbb0aaaaa000aaaaaaa0a0000000affffffff
-- 040:000000000aaaaaaa0a1111110a1b11110a11bbbb0a11aaaa0a1100000a110000
-- 041:00000000aaaaaaaa1111111111111111bbbbbbbbaaaaaaaa0000000000000000
-- 042:00000000aaaaaaa0111111101111b110bbbb1110aaaa11100000111000001110
-- 043:cb0aaaaacb0aaaaacb0aaaaacb0aaaaacb0aaa11cb0a11aacb0aaaaacb000000
-- 044:bbaaaa0aaabbaa0aaaaabb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000a
-- 045:000000000e5555550edddddd0edddddd0edddddd0edddddd0edddddd0edddddd
-- 046:0000000055555555dddddddddddd0000dddd0999dddd0000dddddddddddddddd
-- 047:0000000055555555dddddddd0000dddd9990dddd0000dddddddddddddddddddd
-- 048:0000000055555550ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0
-- 049:0a11bbbb0a11aaaa0a1100000a1100000a11bbbb0a11aaaa0a1100000a110000
-- 050:bbbbbbbbaaaaaaaa0000000000000000bbbbbbbbaaaaaaaa0000000000000000
-- 051:bbbb1110aaaa11100000111000001110bbbb1110aaaa11100000111000001110
-- 052:cb0bbbbbcb0aaaaacb0abbaacb0aaabbcb0aaaaacb0aaaaacb0aaaaacb0aaaaa
-- 053:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaaa110aaa11aa0a11aaaa0a
-- 054:0eddd0000eddd0440eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 055:0000000044444440222222202222222022222220222222202222222000000020
-- 056:0000000004444444032222220322222203222222032222220322222203000000
-- 057:000dddd0440dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 058:000000000abbbbbb0a1111110a1111110a1100000a1104440a1103330a110000
-- 059:00000000bbbbbbbb111111111111111100000011000000113330001100000011
-- 060:00000000bbbbbbb0111111101111111017191110111111101111111013171110
-- 061:cccccccabbbbbb0a0000000abbbbbb0a0000aa0aaaaaaa0a0000000affffffff
-- 062:0eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 063:3333332022222220222222202222222022222220222222202222222000000020
-- 064:0333333303222222032222220322222203222222032222220322222203000000
-- 065:220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 066:0a1102220a1100000a1100000a1111110a1111110a111111000000000aaaaaaa
-- 067:22222011000000110000001111111111111111111111111100000000aaaaaaaa
-- 068:1111111011111110aaaaa11011111110111111101111111000000000aaaaaaa0
-- 069:bbbbbbbbaaaaaaaa000000000000000011111111111111111111111100000000
-- 070:bbbb1110aaaa111000001110000011101111b110111111101111111000000000
-- 071:0a11bbbb0a11aaaa0a1100000a1100000a1b11110a1111110a11111100000000
-- 072:0111111101111111011111110111111101111111011111110111111101111111
-- 073:1110a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111
-- 074:1111111011111110111111101111111011111110111111101111111011111110
-- 075:3333332022222220222222202222222022222220222222202222222022222220
-- 076:0333333303222222032222220322222203222222032222220322222203222222
-- 077:ccccccccc0bbbbbbc0000000c0bbbbbbc0aa0000c0aaaaaac0000000ffffffff
-- 078:baaaaaaabaaaaaaabaaaaaaabaaaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 079:aaaaaa11aaaa11aaaa11aaaa11aaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 080:bbaaaaaaaabbaaaaaaaabbaaaaaaaabbaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 081:aaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 082:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0abbaaaa0aaabbaa0aaaaabb0aaaaaaa0a
-- 083:cb0bbbbbcb0aaaaacb0aaaaacb0aaaaacb0aaaaacb0baaaacb0abbaacb0aaabb
-- 084:aaaaaa0aaaaa110aaa11aa0a11aaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000a
-- 085:cb0aaa11cb0a11aacb01aaaacb0aaaaacb0aaaaacb0aaaaacb0aaaaacb000000
-- 086:0000000000000000111111110000000000000000000000001111111100000000
-- 088:011a1111011a1111011a1111011a1111011a1111011a1111011a1111011a1111
-- 089:1110101011101010111010101110101011101010111010101110101011101010
-- 090:0000000011111111aaaaaaaa1111111111111111111111110000000000000000
-- 091:000000000000000000000000000000000000000a00000aaa000aaa0000aaa000
-- 092:00000000000000000000aaaa0aaaaa00aaa00000000000000000011100111111
-- 093:00000000aaaaaaaaaa0000000000000000000000111111111000000011000000
-- 094:a0000000aaaaaaaa0000000a0000000010000000011111110000000000000000
-- 095:00000000a0000000aaaaa111000aaaaa000000aa100000000111000000011110
-- 096:00000000000000001111111100000000aa0000000aaa0000000aaa110000aaa0
-- 097:000000000000000a000000aa00000aa00000aa00000aa00000aa00000aa00001
-- 098:aaa00000aa000011000001110001111100111111011111111111111100011111
-- 099:1111111111111111111111111111111111111111111111111111111111111111
-- 100:1110000011110000111100001111100011111100111111101111111011111111
-- 101:0001111100011111000011110000111100001111000011110000111100001111
-- 102:100000aa1110000a111100001111110011111110111111111111111111111111
-- 103:a0000000aa0000000aa1111100aa0000000aa0000000aa0010000aa1110000aa
-- 104:00000000000000000000000a000000aa000000aa00000aa000000a000000aa00
-- 105:aa000010aa000100a00010000001000000010000001000000100000001000000
-- 106:0000001100000000000000000000000000000000000000000000000000000000
-- 107:1111111111111111001111110000111100000111000000010000000000000000
-- 108:1111111111111111111111111111111111111111111111111111111101111111
-- 109:0000000010000000100000001100000011000000110000001100000011100000
-- 110:0000111100001111000011110000111100001111000011110000111100001111
-- 111:1110000a1101000a110010001000010010000100100000100000000100000001
-- 112:a0000000a0000000aa0000000aa000000aa0000000aa0000000a0000000aa000
-- 113:0000a000000aa000000aa001000a000100aa000100aa001000a0001100a00011
-- 114:1000000010000000000000000000000000000000001111111111111111111111
-- 115:0000000000000000000000000000000000000000111111111111111111111111
-- 116:0000000000000000000000000000000000000000100000001111000011111100
-- 117:0011111100011111000111110000111100000111000001110000001100000011
-- 118:1110000011100000111000001110000011100000111000001110000011100000
-- 119:0000111100011111000111110001111100111111001111110111111101111111
-- 120:1111111011111110111111001111110011111000111100001111000011100000
-- 121:1000a0001000aa000100aa0001000a0001000aa000100aa0001000a0001000a0
-- 122:0aa001110aa001110a0001110a0001110a0001110a0001110a0001110a000111
-- 123:1111111111111111111111111111111111111111111111111111111011100000
-- 124:1111111111111111111111111111111111111111111111110000000000000000
-- 125:00000001110000011110000111110aaa1111aaaa111aaaaa000aaaaa000aaaaa
-- 126:111000001110000011100001aaaa0011aaaaa111aaaaaa11aaaaaa11aaaaaa00
-- 127:1111111111111111111111111111110011111000111000001000000000000000
-- 128:1100000010000000000000000000000000000000000000000000000000000000
-- 129:0000000000000000000000000000000000000011000001110000111100111111
-- 130:000100aa001100aa0111000a1111000a1111000a1111000a1111000a1111000a
-- 131:aa0011110a0001110a0001110a0001110a0001110a0001110a0001110aa00110
-- 132:1111111111111110111110001111000011100000100000000000000000000000
-- 133:1000000000000000000000000000000000000000000000000000000000000000
-- 134:0000000000000000000000000000001100001111000111110111111111111111
-- 135:000aaaaa000aaaaa111aaaaa111aaaaa1111aaaa11100aaa1100001110000011
-- 136:aaaaaa00aaaaaa00aaaaaa00aaaaaa11aaaaa111aaaa01111100001111000001
-- 137:0000000000000000000000001111111111111111111111111111111111111111
-- 138:0000000000000011001111111111111111111111111111111111111111111111
-- 139:1111100a1111000a1111000a1111000a1111000a1111000a1111000a111100aa
-- 140:a000000000000000000000000000000000000000000000000000000000000000
-- 141:0aa0010000a0001000a0001000aa001000aa0001000a0001000aa001000aa000
-- 142:0000000000000000000000000000000000000000000000000000000010000000
-- 143:0000000100000011000001110000011100001111000111110001111100111111
-- 144:1111111111111111111111111111111011111110111111001111110011111100
-- 145:1000001100000011000000110000001100000011000000110000001100000011
-- 146:1100000011100000111000001111000011110000111110001111110011111100
-- 147:0111111100011111000001110000000000000000000000000000000000000000
-- 148:1111111111111111111111111111111100000000000000000000000000000000
-- 149:1111111111111111111111111111111000000000000000000000000000000000
-- 150:111100aa111000a0111000a000100aa001000aa001000a000100aa001000aa00
-- 151:0000a0000000aa0000000a0000000aa0000000aa000000aa0000000a00000000
-- 152:100000000100000001000000001000000001000000010000a0001001aa000101
-- 153:0011111101111111011111111111111111111111111111111111111111111111
-- 154:1111100011111000111110001111100011111000111110001111100011111000
-- 155:0000001100000011000000010000000100000001000000010000000000000000
-- 156:1111111011111111111111111111111111111111111111111111111111111111
-- 157:0000000000000000100000001100000011110000111110001111111011111111
-- 158:000000000000000100000001000000100000010000000100000010000001000a
-- 159:1000a000000aa000000a000000aa00000aa000000aa00000aa000000a0000000
-- 160:aa0000110aa0000100aa0000000aa0000000aa0000000aa0000000aa0000000a
-- 161:11111111111111111111111101111111001111110001111100000111aa000011
-- 162:1111100011111000111110001111100011111000111110001111100011111100
-- 163:0111111101111111001111110011111100011111000011110000011100000111
-- 164:111000001111110011111111111111111111111011111100111100001110000a
-- 165:0010000a010000aa10000aa10000aa00000aa00000aa00000aa11111aa000000
-- 166:aaa0000000aaa000000aaa0000000aaa0000000a000000000000000000000000
-- 167:11111100001111000000011100000000aaa000000aaaaa000000aaaa00000000
-- 168:000000000000000000000000111111110000000000000000aa000000aaaaaaaa
-- 169:0000001100000001000000000111111110000000000000000000000aaaaaaaaa
-- 170:11111111111111101111000010000000000000aa000aaaaaaaaaa111a0000000
-- 171:100000aa0000aaa0000aaa110aaa0000aa000000000000001111111100000000
-- 172:a000000000000000111111110000000000000000000000001111111100000000
-- 173:0eeeeeee0ddddddd0000000001a9555501a9999901abaaa101abaaa101abaaa1
-- 174:eeeeeee0ddddddd0000000005555901099999010a1101010a1101010a1101010
-- 175:cb0aaa11cb0a11aacb01aaaacb0aaaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- </TILES2>

-- <SPRITES2>
-- 000:ffffff00ffff0034fff02334fff02334fff02330fff02307fff02230ffff0223
-- 001:000fffff45500fff445550ff444440ff000000ff88995f0f000000ff33440fff
-- 002:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0303
-- 003:222000ff3333430023444430234434430223330278803003222332004330ffff
-- 004:ffffffffffffffff00000fff4445500f2222000f3000ffff000fffffffffffff
-- 005:ffff0303ffff0330fff03330fff03320fff03320fff02222fff02222fff02220
-- 006:3330ffff3440ffff44320fff34320fff34320fff35550fff33330fff0320ffff
-- 007:ffffffffffffff00ffff0034fff02334fff02334fff02330fff02307fff02230
-- 008:ffffffff000fffff45500fff445550ff444440ff000000ff88995f0f000000ff
-- 009:ffff0223fff00022ff034402f0344550f0334430f0233320ff022200fff00002
-- 010:33440fff222000ff333343002344443023443443022333027880300322233200
-- 011:ffffffffffffffffffffffff00000fff4445500f2222000f3000ffff000fffff
-- 012:fff03302fff03320ff033322ff033220f033220f022220ff022220fff0200fff
-- 013:334430ff234440ff0234320ff034320ff024320fff035550ff033330fff0220f
-- 014:ffff0302f000033002233330022332320222222202200000f00ffff0ffffffff
-- 015:34320fff33430fff24430fff04430fff04320fff35550fff33330fff0330ffff
-- 016:fff00022ff034402f0344550f0334430f0233320ff022200fff00002fffff004
-- 017:222000ff3333430023444430234434430223330278803003222332004320ffff
-- 018:ffffff04ffffff04ffffff04ffffff04fffff024fffff023ffffff03ffffff02
-- 019:4320ffff4420ffff4320ffff430fffff430fffff5550ffff3330ffff200fffff
-- 020:fffff044fffff044ffff0444fff04432ff044422ff035550ff033330fff0000f
-- 021:3220ffff32020fff20320fff20220fff02320fff022220ff022220fff0220fff
-- 022:fffff004fff00004ff053444ff033443ff033222ff033000fff00f02ffffff02
-- 023:4320ffff4320ffff430fffff420fffff220fffff0020ffff2220ffff220fffff
-- 024:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0202
-- 025:222000ff333343002344443023443443022333027880300322233200334430ff
-- 026:ffff0230ffff0233fffff033ffff0232ffff0233ffff0223ffff0222fffff022
-- 027:234440ff0444320f444220ff44220fff5550ffff3330ffff200fffff0fffffff
-- 028:222000ff3333430023444430234434430223330278803003222332003334440f
-- 029:fffff030fffff033ffff0333fff03332ff033322ff022220ff022220fff0000f
-- 030:222443200004420f2004320f2004320f0035550ff033330fff0000ffffffffff
-- 031:ffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff0034
-- 032:ffffffffffffffffffffffffffffffffffffffffffffffff000fffff45500fff
-- 033:fff02334fff02334fff02330fff02307fff02230ffff0223fff00022ff034402
-- 034:445550ff444440ff000000ff88995f0f000000ff33440fff222000ff33334300
-- 035:f0344550f0334430f0233320ff022200ff000002ff022002ff022330ff022223
-- 036:234444302344344302233302788030032223320022235550000333302204320f
-- 037:00000fff4445500f2222000f3000ffff000fffffffffffffffffffffffffffff
-- 038:ffffffffffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0dd
-- 039:ffffffff0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fff
-- 040:fff0000dff067780f0677888f0677780f0667700ff00000dffff0e0dffff00dd
-- 041:d0000fff0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fff
-- 042:ffffffffffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffff
-- 043:ffff0ee0ffff0ed0ffff0eddfff0eed0ff00ed0ff0dddd0ff0dddd0fff0dd0ff
-- 044:eee0ffffeee0ffff0e5e0fff0d5e0ffff0ee00fff0e5550ff0eeee0ff0ee00ff
-- 045:ffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0ddfff0000d
-- 046:0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fffd0000fff
-- 047:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffffff0e
-- 048:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffee0fffff
-- 049:ffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffffffffffff
-- 050:fffff0d0fffff0d0fffff0e0fffff0e0fff00eddff0ddddeff0ddddefff00000
-- 051:ee0fffffe50fffff550fffff5e0fffff5e0fffff5550ffffeee0ffffdd0fffff
-- 052:ffffff05ffffff05fffff055fffff055ffff055dfff0e555fff0eeeefff0ee00
-- 053:ed0fffffed0fffffd0ffffffd00fffff0dd0ffffdddd0fffdddd0fff0ed0ffff
-- 054:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddfffff0e0
-- 055:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeed0ffff
-- 056:fffff0e0fffff0d0fffff0e0fffff0e5fffff055ffff0e55ffff0eeefffff0dd
-- 057:eed0ffffe5e0ffff55e0ffff5ed0ffffd00fffff5d0fffffed0fffff00ffffff
-- 058:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffff0ee0
-- 059:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeee0ffff
-- 060:ffff0ee0ffff0ed0ffff0ed0fff0ded0fff0eed0ff0dddd0ff0dddd0fff0dd0f
-- 061:eee0ffffde50ffff055d0fff0eed0fff0eed0fff0e5550ff0eeee0fff0d00fff
-- 062:fffffffffffffffffff00000ff0deeeef0de55e0f0d0eee00dd0dee00ddd0de0
-- 063:ffffffffffffffffffffffff000fffffdee00fffdd5ee0ffdeeeee0fddd00000
-- 064:0ddd0dd006770770f0000000f0e0ff0d0e0fff0e0e0fff0e0e0ff0e00e0ff0e0
-- 065:ddd07795677000000000de0f0ff0e0ff0fff050f0fff050ffff050fffff050ff
-- 066:0ddd0dd006770770f0000000f0e0f0d0f0e0f0e0f0e0ff0eff0e0f0eff0e0ff0
-- 067:ddd07795677000000000de0ffff0e0fffff050ff0ff050ff0fff050fe0ff050f
-- 068:fffffffffffffffffffffffffffffffffffff000ffff0deefff0dd0eff0d00dd
-- 069:ffffffffffffffffffffffffffffffff00ffffffe50fffffeee0ffffd0ee50ff
-- 070:f0d0f0ddf0e0f00d0e50f0d00e0ff0e00e0f0e0f050f0e0f050f050f00ff00ff
-- 071:06778870d0000000d0d0f0e00e0ff0e50e0ff0e0f0e0f0e0f050f050f00ff00f
-- 072:fffffffffffffffffffffffffffff000ffff0deefff0dd0e000d00dd0ed0f0dd
-- 073:ffffffffffffffffffffffff00ffffffe50fffffeee0000fd0ee50e006778870
-- 074:0e0f0edd050f0e0d050f0e0f00ff050fffff050fffff00ffffffffffffffffff
-- 075:000000e00d0d0fe00ee0f0e0f0e0f050f050f00ff050fffff00fffffffffffff
-- 076:00ff00ff050f050f050f0e0f0e0f0e0f0e0ff0e00e50f0d0f0e0f00df0d0f0dd
-- 077:f00ff00ff050f050f0e0f0e00e0ff0e00e0ff0e5d0d0f0e0d000000006778870
-- 078:ff0d00ddfff0dd0effff0deefffff000ffffffffffffffffffffffffffffffff
-- 079:d0ee50ffeee0ffffe50fffff00ffffffffffffffffffffffffffffffffffffff
-- 080:ffffffff000000ffe55eee0f000e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 081:ffffffffff000000f0ee55ee0000e00055e0e0ffeeeee0ff55eddd0f00000d0f
-- 082:f0e06779f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 083:97660d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 084:ffffffffff000ffff0ddd0ffff0e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 085:fffffffffff000ffff0ddd0f0000e0ff55e0e0ffeeeee0ff55eddd0f00000d0f
-- 086:f0e06677f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 087:99760d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 088:0ddddddd0e5eeeee0dddddddf000ded5fff0d555fff05555ff0e5555ff0e5500
-- 089:ddddddd0eeeee5e0ddddddd05ddd000f55ed0fff55ee0fff55edd0ff00edd0ff
-- 090:ff0eee08ff0ddd00fff0ddddffff0dddfffff00dfffffff0ffffffffffffffff
-- 091:80ddd0ff00ddd0ffdddd0fffddd0ffffd00fffff0fffffffffffffffffffffff
-- 092:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5506
-- 093:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff60edd000
-- 094:eee00006000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 095:60000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 096:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5509
-- 097:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff80edd000
-- 098:eee00008000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 099:80000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 100:f00000ff0eeeee0f0ddde50f0dd5e5e00ddde5e00d0009e00d0000e00ddde5e0
-- 101:0ddde5e00ddde5e00ddde5e0088888e0077777e00ddde5e00ddde5e00ddde5e0
-- 102:0ddde5e0f00000e00ddde5e00ddde5e00dd5e5e00ddde50f0ddde50ff00000ff
-- 103:ffffffffffffffffff0ffffff0e00ffff0dee000f05dde55f0d55eddff0dded0
-- 104:fffffffffff00fffff0ed0fff0ed80ff00ed0fff5550ffffddd0ffff00d00fff
-- 105:fff00ed0ffff0eddffff0eddfff00ed0ff080ed0fff0ed0fffff00ffffffffff
-- 106:00dee0ffddddde0fddd55d0f000dd50ffff00d0ffffff0ffffffffffffffffff
-- 107:ffffffffffffffffffffffffffffffffffffffffffffff99fffff995fffff955
-- 108:ffffffffffffffffffffffffffffffffffffffff99ffffff599fffff5599ffff
-- 109:fffff955fffff955fffff999ffffff99ffffffffffffffffffffffffffffffff
-- 110:5599ffff5599ffff999fffffffffffffffffffffffffffffffffffffffffffff
-- 111:ffffffffffffffffffffff77fffff788ffff7889fff78899ff788995f7889955
-- 112:ffffffff7fffffff8777ffff88877fff99887fff999887ff5599887f5599887f
-- 113:f7889955ff788995fff78999ffff8888ffff7888fffff77fffffffffffffffff
-- 114:5599887f5999887f9998877f888877ff77ffffffffffffffffffffffffffffff
-- 115:ffffffffffffffffffff6f6ffff6f868ffff86fffff66fffff668ffff6f8ffff
-- 116:ffffffffffffffff6fffffff66f6ffff868f6fffff68f6fffff68fffffff66ff
-- 117:ff66fffffff86fffff6f8ffffff668f8ffff6686fffff6f6ffff6fffffffffff
-- 118:ffff8f6fffff66fffff68f6fff6866ff86866ffff6f6ffffff6fffffffffffff
-- 119:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0007f0ed0067f0ed0788
-- 120:ffffffff00000fff555550ffeeeeee0fdddddd0f7000dd0f7600dd0f8770dd0f
-- 121:f0ed0777f0ed0777f0ed0067f0ed0007f0edddddf0edddddff000000ffffffff
-- 122:7770dd0f7770dd0f7600dd0f7000dd0fdddddd0fdddddd0f000000ffffffffff
-- 123:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0000f0ed0000f0ed0009
-- 124:ffffffff00000fff555550ffeeeeee0fdddddd0f0900dd0f9000dd0f0000dd0f
-- 125:f0ed0055f0ed0000f0ed0008f0ed0080f0edddddf0edddddff000000ffffffff
-- 126:5800dd0f8000dd0f0000dd0f0000dd0fdddddd0fdddddd0f000000ffffffffff
-- 127:ffffffffff000000f04444440333333303222222032000000320000003200099
-- 128:ffffffff000000ff4444440f3333333022222220000002200099022099000220
-- 129:032099550320009903200000032000000322222203222222f0000000ffffffff
-- 130:5555022099000220009902200000022022222220222222200000000fffffffff
-- 131:ffffffffff000000f04444440333333303222222032000000320000003207777
-- 132:ffffffff000000ff4444440f3333333022222220000002200000022077770220
-- 133:032055550320777703200000032000000322222203222222f0000000ffffffff
-- 134:5555922077770220000002200000022022222220222222200000000fffffffff
-- 135:ffffffffff000000f0775556f0775556f077eee6f077ddd6f0770000ff00ffff
-- 136:ffffffff000fffff55500fff555550ffeeeed80fddd000ff000fffffffffffff
-- 137:fffffffffffffffffffffffffffffffffffffffffffffffffffffff0ffffff05
-- 138:fff00000f005555505ee555500ee555500eeeeee00eedddd05eedddd55500000
-- 139:00000000555555555555555555555555eeeeeeeeddddeeeedddddddd00000000
-- 140:00ffffff550fffff5ee0ffffeee00fffeed05000ddd0555edd00505500050055
-- 141:ffffffffffffffffffffffffffffffffffffffff000fffffeee00ff05eeee008
-- 142:fffffffffffffffffffffffffffffff0ffff0008ff0088880088888888888888
-- 143:fffffffffffffffff0000fff088870ff8888860f8888760f8877660f8776660f
-- 144:ffffffffffffffffffffffffffffffffffffffffffffff00ffffff07ffffff07
-- 145:fffff055fff00555ff055555f05555550555555e000005ee88880eee66660ee0
-- 146:5555555e5555eeee55eeeee05eeee000eee00111e00111110011111111111111
-- 147:eeeeeeeeeeeeeeee000000001111111111111111111111111111111111111111
-- 148:eeeee555eeeeeeed00000eee1111000e11111110111111111111111111111111
-- 149:55eeee88555eeee8ed5eeeeeeedeeeee0eeddeee100ddde01100ddd011110dd0
-- 150:8888888788888777e8887766ee777666eee76666000000607888800f766660ff
-- 151:766660ff66600fff660fffff60ffffff0fffffffffffffffffffffffffffffff
-- 152:fffff007ffff0e07ffff0507fff0e500fff0e555fff0e555ff0ee55dff0ee55e
-- 153:66660e01666600116666011100000111eee01111ee011111ee011111e0111111
-- 154:1111111111111111111111111111111111111111111111111111111111111111
-- 155:111110d011111100111111101111111011111111111111111111111111111111
-- 156:7666600f766660d0766660e0000000ed0dddeeed10ddeeed10dddeed110ddeed
-- 157:ffffffffffffffffffffffff0fffffff0fffffff0fffffffd0ffffffd0f000ff
-- 158:ff0ee55ef0ee50def0ee00def0eeeedef0eeeeddf0eeeeddf0eeeeddf0eeeedd
-- 159:e011111100111111011111110111111101111111011111110111111101111111
-- 160:110ddeed1100ddd51110ddd01110dddd1110dddd1110dddd1110dddd1110dddd
-- 161:dd0ddd0f0d05550f0d05780fdd05780fdd0e780fdd0e780fdd0e780fdd0e780f
-- 162:f0eeeeddf0eeeeddf0eeeeddf0eeeeddf0eeeeddf0eeeeddf0ee50ddff0e00ed
-- 163:01111111011111110111111101111111011111110111111100111111d0111111
-- 164:1110dddd1110dddd1110dddd1110dddd1110dddd1110dddd1100ddd5110dddd0
-- 165:dd0d780fdd0d780fdd0d780fdd0d780fdd0d780fdd0d780f0d0ddd0f0d0ddd0f
-- 166:ff0deeedff0deeedfff0deeefff0ddeefff0dd00ffff0d07ffff0d07fffff007
-- 167:d0111111dd011111dd011111ddd0111100000111888801116666001166660d01
-- 168:11111111111111111111111111111111111111101111111011111100111110d0
-- 169:110ddddd10dddddd10dddddd0ddddddd000000dd788880d0766660d07666600f
-- 170:d0f000ffd0ffffff0fffffff0fffffff0fffffffffffffffffffffffffffffff
-- 171:ffffff07ffffff07ffffff00ffffffffffffffffffffffffffffffffffffffff
-- 172:66660dd066660ddd00000ddd0dd00dddf0ddddddff0dddddfff00dddfffff0dd
-- 173:1111111100111111d0011111ddd00111ddddd000ddddddd0ddd00000d0055555
-- 174:1111111111111111111111111111111111111111000000000000000055555555
-- 175:111111111111111111111111111111101111000d00000ddd000ddddd5500dddd
-- 176:11110dd01100ddd0100dddd00dddddddddddddddddddddddddddddd6dddddd66
-- 177:766660ff7666600f0000008000d88888dd888888d77888887777788866777778
-- 178:ffffffffffffffffffffffff0fffffff80ffffff880fffff88800fff888870ff
-- 179:ffffff0dfffffff0ffffffffffffffffffffffffffffffffffffffffffffffff
-- 180:d5ee555500ee555500eeeeee00eedddd05eeddddf0000000ffffffffffffffff
-- 181:5555555555555555eeeeeeeeddddeeeedddddddd00000000ffffffffffffffff
-- 182:5ee0ddddeee050ddeed000ddddd0d000dd0f0fff00ffffffffffffffffffffff
-- 183:ddddd006ddd00ff0000fffffffffffffffffffffffffffffffffffffffffffff
-- 184:6666777700666677ff006666ffff0006fffffff0ffffffffffffffffffffffff
-- 185:8888860f7788760f7777660f6666660f066660fff0000fffffffffffffffffff
-- 186:ffffffffffffffffffffff00fffff055ffff0555fff05555ff055550ff055500
-- 187:ffffffff000000005555555e55555555555555550000000000eeee00eeeeeeee
-- 188:ffffffffffffffff00ffffffee0fffff5ee0ffff5eee0fff0eeee0ff00eee0ff
-- 189:f0e55000f0e5500ef0ee5000f0eee0eef0eee000f0eee0eef0eee000f0dee00d
-- 190:00000000eeeeeeee00000000eeeeeeee00000000eeeeeedd00000000dddddddd
-- 191:000eed0fe00eed0f000eed0fdd0edd0f000ddd0fdd0ddd0f000ddd0fd00ddd0f
-- 192:ff0dee00ff0dddd0fff0ddddffff0dddfffff0ddffffff00ffffffffffffffff
-- 193:dddddddd00dddd0000000000dddddddddddddddddddddddd00000000ffffffff
-- 194:00ddd0ff0dddd0ffdddd0fffddd0ffffdd0fffff00ffffffffffffffffffffff
-- </SPRITES2>

-- <MAP2>
-- 000:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 001:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 002:90a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a03040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0304010a0a0b090a0a0b090a0a0b090a0a0b090a0a0b000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 003:0000c0d000000000e0f0000000000000000000000000000000000000e0f0c0d00000000000000000e0f000000000000000000000e0f000000000000000000000000000000000c0d0e0f0000000000000e0f0000000000000000000000000018050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070110000000000000000000000000000e0f0c0d00000000000000000018021000000000000000000e0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 004:000031410000000000000000000000000000000000000000000000000000314100000000000000000000000000000000000000000000000000000000000000000000000000003141000000000000000000000000000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000000000000314100000000000000005140710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 005:8191c0d09191819191919191819191919191819191919191819191919191c0d09191919181919191919181919191919181919191919181919191919181919191919181919191c0d0819191919191819191919191819191919191819191910180506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701191919191819191919191819191919191c0d09191919181919191a1b1c19191919191819191919191819191919191819100000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 006:d1e1c0d0e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e151401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203061e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e100000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 007:f102c0d00202f10202020202f10202020202f10202020202f10202020202c0d002020202f10202020202f10202020202f10202020202f10202020202f10202020202f1020202c0d0f10202020202f10202020202f10202020202f10202020180506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701102020202f10202020202f10202020202c0d002020202f10202020202f10202020202f10202020202f10202020202f10200000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 008:000031410000000000000000000000000000000000000000000000000000314100000000122222222222222222223200000000000000000000000000000000000000000000003141000000425262720000000000000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000000000000314100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 009:0000c0d000008292929292a28292929292a2000000000000000000000000c0d000000000b2607080506070805060c2008292929292a28292929292a200000000000000000000c0d00000000000000000000000000000000000000000000001805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011929292a2000000000000000000000000c0d0000000000000000000000000000000008292929292a2829292d2e2f2030000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 010:0000c0d00000132323232333132323232333000000000000000000000000c0d00000000043203040102030401020530013232323233313232323233300000000000000000000c0d0000000000000000000000000000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306123232333000000000000000000000000c0d000000000000000000000000000000000132323232333132323637383930000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 011:0000c0d000a3b3c323232333132323232333000000000000000000000000c0d000000000b2607080506070805060c2001323232323331323232323330000000000000000a3b3c34252d300000000000000000000000000000000000000000180506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701123232333000000000000000000000000c0d0000000000000000000000000000000001323a3b3c333132323e3f304140000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 012:0000c0d00024344454545464745454545464000000000000000000000000c0d0000000004320304010203040102053007454545454647454545454640000000000000000243444d0000000000000000000000000000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306154545464000000000000000000000000c0d000000000000000000000000000000000745424344464745454e3f304140000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 013:0000c0d0008494a400000000000000000000000000000000000000000000c0d000000000b2607080506070805060c20000000000000000000000000000000000000000008494a4d0000000000000000000000000000000000000000000000180506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701100000000000000000000000000000000c0d00000000000000000000000000000000000008494a400000000e3b4c4140000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 014:222222222222222222222222222222222222222222222222222222222222222222222222102030401020304010203022222222222222223200000000000000000000000012222222222222222222222222222232000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000012222222222222320000000000000000000000000000122222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 015:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011000000000000000000000000b26070805060708050607080506070110000000000000000000001805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011000000000000000000000000b2607080506070110000000000000000000000000000018050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 016:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000043203040102030401020304010203061000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000043203040102030610000000000000000000000000000514010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 017:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011000000000000000000000000b2607080506070805060708050607011d46252d300000000000001805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011000000000000000000000000b2607080506070110000000000000000000000000000018050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 018:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304022222222222222222222222210203040102030401020304010203061000000000000000000005140102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000000043203040102030402222222222222222222222222222304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 019:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080e4f405b1e4f405b1e4f4051500000000000000000000a1b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f40515000000000000000000000000b2607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 020:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203061e0f0000000000000e0f0000000000000000000000000c0d00000e0f0000000000000000000000000000000000000e0f0c0d0e0f0000000000000000000000000000000000000c0d00000e0f00000000000000000d46252d30000000043203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 021:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011000000000000000000000000000000000000d46252d331410000000000000000000000000000000000000000000000003141000000000000000000000000000000000000000031410000000000000000000000000000000000000000b2607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 022:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306181919191919181919191919181919191919181919191c0d0819191919191819191919191819191919191819191919191c0d09191919181919191919181919191919181919191c0d0819191919191819191919191819191911222222210203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 023:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607011d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1b260708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 024:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203061f10202020202f10202020202f10202020202f1020202c0d0f10202020202f10202020202f10202020202f10202020202c0d002020202f10202020202f10202020202f1020202c0d0f10202020202f10202020202f10202024320304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 025:50607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701100000000000000000000000000000000000000000000314100000000000000000000000000000000000000000000000031410000000000000000000000000000000000000000314100000000000000000000000000000000b260708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 026:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040222222222222222222222232d46252d3000000000000c0d08292929292a28292929292a2000000000000000000000000c0d00000000000000000000000000000000000000000c0d08292929292a28292929292a2000000004320304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 027:50607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701100000000000000000000c0d0132323232333132323232333000000000000000000000000c0d00000000000000000000000000000000000000000c0d013232323233313232323233300000000b260708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 028:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000c0d01323a3b3c333132323232333000000000000000000000000c0d00000000000000000000000000000000000000000c0d0132323232333132323232333000000004320304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 029:50607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701100000000000000000000c0d0745424344464745454545464000000000000000000000000c0d00000000000000000000000000000000000000000c0d074545454546474545454546400000000b260708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 030:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020306100000000000000000000c0d000008494a400000000000000000000000000000000000000c0d00000000000000000000000000000000000000000c0d0000000000000000000000000000000004320304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 031:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080222222222222222222222222222222222222222222320000000000000000122222222222222222222222222222320000001222222222222222222222222222222222222222222222222222225060708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 032:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010250000000000000000514010203040102030401020304010250000003530401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 033:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050450000000000000000018050607080506070805060708050450000005570805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 034:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 035:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 036:90a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b0902030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b09020304090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b090a0a0b0
-- 037:0000000000000000e0f00000000000000000000000000000c0d0e0f0000000000000e0f000000000000000000000daea00000000000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d00000000000000000000000000000e0f00000000000000000c05570110000000000000000e0f000000000000000000000000000000000e0f0c0d000000000000000000000e0f000000000000000000000e0f0000000000000c0d00000e0f00000
-- 038:000000000000000000000000000000000000000000000000314100000000000000000000000000000000000000003141000000000000000000000000003530401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304071003141000000000000000000000000000000000000000000000000313530610000000000000000000000000000000000000000000000000000000031410000000000000000000000000000000000000000000000000000000000003141000000000000
-- 039:819191919191819191919191819191919191819191919191c0d09191919181919191919181919191919181919191c0d081919191919181919191919181557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802191c0d0819191919191819191919191819191919191819191919191c0fa051591918191919191918191919191918191919191918191919191918191c0d0919181919191919181919191919181919191919181919191919181919191c0d0819191919191
-- 040:d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e1e1d1e1e1e1e1e1d13530401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304071e1c0d0d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1c0d0e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e1e1
-- 041:f10202020202f10202020202f10202020202f10202020202c0d002020202f10202020202f10202020202f1020202c0d0f10202020202f10202020202f1557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802102c0d0f10202020202f10202020202f10202020202f10202020202c0d002020202f10202020202f10202020202f10202020202f10202020202f102c0d00202f10202020202f10202020202f10202020202f10202020202f1020202c0d0f10202020202
-- 042:000000000000000000000000000000000000000000000000314100000000000000000000000000000000000000003141000000000000000000000000003530401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304071003141000000000000000000000000000000000000000000000000314100000000000000000000000000000000000000000000000000000000000031410000000000000000000000000000000000000000000000000000000000003141000000000000
-- 043:00008292929292a28292929292a200000000000000000000c0d08292929292a28292929292a20000000000000000c0d000000000000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d0000000000000000000008292929292a28292929292a20000c0d000000000000000008292929292a28292929292a200000000000000000000c0d00000000000000000000000008292929292a28292929292a2000000000000c0d0000000000000
-- 044:000013232323233313232323233300000000000000000000c0d01323232323331323232323330000000000000000c0d000000000000000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030407100c0d0000000000000000000001323232323331323232323330000c0d0000000000000000013232323233313232323233300000000000000000000c0d0000000000000000000000000132323232333132323232333000000000000c0d0000000000000
-- 045:0000132323a3b3c313232323233300000000000000000000c0d01323232323331323232323330000000000000000c0d000000000000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d0000000000000000000001323a3b3c3331323232323330000c0d0000000000000000013232323233313232323233300000000000000000000c0d00000a3b3c300000000000000132323232333132323232333000000000000c0d0000000000000
-- 046:000074545424344474545454546400000000000000000000c0d07454545454647454545412223200000000000000c0d000000000000000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030407100c0d0000000000000000000007454243444647454545454640000c0d0000000000000000074545454546474545454546412320000000000000000c0d0000024344400000000000000745454545464745454545464000000000000c0d0000000000000
-- 047:00000000008494a400000000000000000000000000000000c0d000000000000000000000b260c200000000000000c0d000000000000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d00000000000000000000000008494a4000000000000000000c0d0000000000000000000000000000000000000000001110000000000000000c0d000008494a400000000000000000000000000000000000000000000000000c0d0000000000000
-- 048:22222222222222222222222222320000000000000000000012222222222222222222222210203022222222222222222222223200000000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030407100c0d0000000000000000000122222222222222222320000000000c0d000000000000000122222222222222222222222223040222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
-- 049:506070805060708050607080504500000000000000000000b260708050607080506070805060708050607080506070805060c200000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d0000000000000000000557080506070805060c20000000000c0d000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 050:10203040102030401020304010250000000000000000000043203040102030401020304010203040102030401020304010205300000000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030407100c0d0000000000000000000353040102030401020530000000000c0d000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 051:506070805060708050607080504500000000000000000000b260708050607080506070805060708050607080506070805060c242526272000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070802100c0d0000000000000000000557080506070805060c20000000000c0d000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 052:10203040102030401020304010202222222222222222222210203040102030401020304010203040102030401020304010205300000000000000000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030407100c0d0000000000000000000353040102030401020302222222222222222222222222222203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 053:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c200000000000000000000fa05b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1e4f405b1c100c0d0000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 054:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010205300000000000000000000000000e0f0000000000000000000000000c0d000000000e0f000000000000000000000e0f0000000000000c0d0000000000000000000000000e0f0000000000000000000000000e0f00000000000000000c0d0004252627200000000353040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 055:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c2000000000000425262720000000000000000000000000000000000314100000000000000000000000000000000000000000000000031410000000000000000000000000000000000000000000000000000000000000000000000003141000000000000000000557080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 056:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102053919191819191919191819191919191819191919191819191919191c0d0919191918191919191918191919191918191919191918191c0d0919181919191919181919191919181919191919181919191919181919191919181919191c0d0819191919112222222203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 057:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c2e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1c0d0e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1c0d0e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1e1e1d1e1e1e1c0d0d1e1e1e1e155708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 058:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102053020202f10202020202f10202020202f10202020202f10202020202c0d002020202f10202020202f10202020202f10202020202f102c0d00202f10202020202f10202020202f10202020202f10202020202f10202020202f1020202c0d0f10202020235304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 059:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c2000000000000000000000000000000000000000000000000000000314100000000000000000000000000000000000000000000000012222222222222222222320000000000000000000000000000000000000000000000000000003141000000000055708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 060:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010205342526272000000000000008292929292a28292929292a200000000c0d0000000000000000000008292929292a28292929292a200004320304010203040102053000000000000000000000000008292929292a28292929292a20000c0d0000000000035304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 061:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c2000000000000000000000013232323233313232323233300000000c0d0000000000000000000001323232323331323232323330000b2607080506070805060c2000000000000000000000000001323232323331323232323330000c0d0000000000055708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 062:10203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010205300000000000000000000001323a3b3c33313232323233300000000c0d000000000000000000000132323232333132323232333000043203040102030401020530000000000000000000000000013232323a3b3c323232323330000c0d0000000000035304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 063:5060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060c2000000000000000000000074542434446474545454546400000000c0d0000000000000122232007454545454647454545454640000b2607080506070805060c2000000000000000000000000007454545424344454545454640000c0d0000000000055708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 064:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102053000000000000000000000000008494a40000000000000000000000c0d0000000000000514071000000000000000000000000000000432030401020304010205300000000000000000000000000000000008494a400000000000000c0d0000000000035304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 065:506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070222222222222222222222222222222222222222232000000001222222222222222222270805022222222222222222222222222222250607080506070805060702222222222320000000000122222222222222222222222222222222222222222222260708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 066:102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203061000000004320304010203040102030401020304010203040102030401020304010203040102030401020304010203040710000000000514010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040102030401020304010203040
-- 067:50607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060701100000000b260708050607080506070805060708050607080506070805060708050607080506070805060708050607080210000000000018050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080506070805060708050607080
-- 102:656565657575757575756565656575757585957565656565757575757575656565657575758595756565656575757575757565656565757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:656565657575757575756565656575757585957565656565757575757575656565657575758595756565656575757575757565656565757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:656565657575757575756565656575757585957565656565757575757575656565657575758595756565656575757575757565656565757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:65656565757575b5c5d5e5f5066575757585957565656565757575b5c5d5e5f5066575757585957565656565757575b5c5d5e5f50665757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:656565657575162636467556667675757585957565656565757516263646755666767575758595756565656575751626364675566676757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:65656565758696a6b6c6d6e636f607757585957565656565758696a6b6c6d6e636f607757585957565656565758696a6b6c6d6e636f6077575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:656565657517273747576777877597757585957565656565751727374757677787759775758595756565656575172737475767778775977575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:6565656575a736b7c7d7e7f708182875758595756565656575a736b7c7d7e7f708182875758595756565656575a736b7c7d7e7f70818287575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:656565657538485868788898a836b8c875859575656565657538485868788898a836b8c875859575656565657538485868788898a836b8c875859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:6565656575d8e8f80919293949596975758595756565656575d8e8f80919293949596975758595756565656575d8e8f8091929394959697575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:6565656575798999a9b9c9d9e8e9f975758595756565656575798999a9b9c9d9e8e9f975758595756565656575798999a9b9c9d9e8e9f97575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:6565656575750a1a2a753a364a5ac875758595756565656575750a1a2a753a364a5ac875758595756565656575750a1a2a753a364a5ac87575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:656565657575756a7a8a9aaabaca757575859575656565657575756a7a8a9aaabaca757575859575656565657575756a7a8a9aaabaca757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:65656565757575757575ca65656575757585957565656565757575757575ca65656575757585957565656565757575757575ca656565757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a58595a5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:656565657575757575756565656575757585957565656565757575757575656565657575758595756565656575757575757565656565757575859575000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP2>

-- <FLAGS2>
-- 000:00101010101010101010101000000000101010000010101000001010100000000010101020202020000000101000000000000000101000000000000000200000000000000000000000000000002010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </FLAGS2>

-- <TILES3>
-- 000:ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 001:bbbbbbbbbaaaaaaabacaaaaabaaaaaaabaa00000baa11111baabbbbbbaaaaaaa
-- 002:bbbbbbb0aaaaaaa0aaaaaaa0aaaaaaa000000aa011111aa0bbbbbaa0aaaaaaa0
-- 003:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0a00000a0a11111a0abbbbba0aaaaaaa0a
-- 004:cb0bbbbbcb0aaaaacb0aaaaacb0aaaaacb000000cb011111cb0bbbbbcb0aaaaa
-- 005:baaaaaaabaa00000baa11111baabbbbbbaaaaaaabaaaaaaabaaaaaaa00000000
-- 006:aaaaaaa000000aa011111aa0bbbbbaa0aaaaaaa0aaaaaca0aaaaaaa000000000
-- 007:aaaaaa0a00000a0a11111a0abbbbba0aaaaaaa0aaaaaac0aaaaaaa0a0000000a
-- 008:cb0aaaaacb000000cb011111cb0bbbbbcb0aaaaacb0aaaaacb0aaaaacb000000
-- 009:bbbbbbbbbaaaaaaabacaaaaabaaaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 010:bbbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 011:bbbbbb0aaaaaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 012:cb0bbbbbcb0aaaaacb0aaaaacb0aaaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 013:00000000bbbbbbbbaaaaaaaa0000000100000001000000a100000a010000a001
-- 014:00000000bbbbbbbbaaaaaaaa00000000a00000000a00000000a00000000a0000
-- 015:0eeeeeee0ddddddd0000000000095555a00999990a00000000a00000000a0000
-- 016:eeeeeee0ddddddd0000000005555900199999001000000a100000a010000a001
-- 017:0eeeeeee0ddddddd000000000009555500099999000000a100000a010000a001
-- 018:eeeeeee0ddddddd00000000055559000999990000a00000000a00000000a0000
-- 019:0000a001000a000100a000010a000001a0000001aaaaaaaa1111111100000000
-- 020:0000a0000000a00000000a00000000a00000000aaaaaaaaa1111111100000000
-- 021:00000000aaaaaaaabbbbbbbbaaaaaaaa11111111111111110000000000000000
-- 022:01abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa1
-- 023:a1101010a1101010a1101010a1101010a1101010a1101010a1101010a1101010
-- 024:000000000aaaaaaa0a1111110a1b11110a1111110a1111110a1111110a111111
-- 025:00000000aaaaaaaa111111111111111111111111111111111111111111111111
-- 026:00000000aaaaaaa0111111101111b11011111110111111101111111011111110
-- 027:0a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111111
-- 028:1111111111111111111111111111111111111111111111111111111111111111
-- 029:1111111011111110111111101111111011111110111111101111111011111110
-- 030:0a1111110a1111110a1111110a1111110a1b11110a1111110a11111100000000
-- 031:1111111111111111111111111111111111111111111111111111111100000000
-- 032:111111101111111011111110111111101111b110111111101111111000000000
-- 033:00000000bbbbbbbb1abbbaaa1abbbaaa1ab0baaa1abbbaaa1111111100000000
-- 034:00000000bbbbb111aa111010aa111010aa101010aa1110101111111100000000
-- 035:000000000e5555550edddddd0edddddd0edddddd0edddddd0edddddd0edddddd
-- 036:0000000055555555dddddddddddd0000dddd0999dddd0000dddddddddddddddd
-- 037:0000000055555555dddddddd0000dddd9990dddd0000dddddddddddddddddddd
-- 038:0000000055555550ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0
-- 039:cccccccc0bbbbbbb0bcaaaaa0ba000000ba0aaaa0ba0aaaa0ba0aaaa0ba0aaaa
-- 040:ccccccccbbbbbbb0aaaaaca00000baa0aaab0aa0aab00aa0ab0a0aa0b0aa0aa0
-- 041:0eddd0000eddd0440eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 042:0000000044444440222222202222222022222220222222202222222000000020
-- 043:0000000004444444032222220322222203222222032222220322222203000000
-- 044:000dddd0440dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 045:000000000abbbbbb0a1111110a1111110a1100000a1104440a1103330a110000
-- 046:00000000bbbbbbbb111111111111111100000011000000113330001100000011
-- 047:00000000bbbbbbb0111111101111111017191110111111101111111013171110
-- 048:0ba0aaab0ba0aab00ba0ab0a0ba0b0aa0bab00000bc0aaaa0baaaaaa00000000
-- 049:0aaa0aa0aaaa0aa0aaaa0aa0aaaa0aa000000aa0aaaaaca0aaaaaaa000000000
-- 050:0eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 051:3333332022222220222222202222222022222220222222202222222000000020
-- 052:0333333303222222032222220322222203222222032222220322222203000000
-- 053:220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 054:0a1102220a1100000a1100000a1111110a1111110a111111000000000aaaaaaa
-- 055:22222011000000110000001111111111111111111111111100000000aaaaaaaa
-- 056:1111111011111110aaaaa11011111110111111101111111000000000aaaaaaa0
-- 057:0111111101111111011111110111111101111111011111110111111101111111
-- 058:1110a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111
-- 059:3333332022222220222222202222222022222220222222202222222022222220
-- 060:0333333303222222032222220322222203222222032222220322222203222222
-- 061:ccccccccccccccccbbbbbbbb00000000b0a0b0a0b0a0b0a000000000aaaaaaaa
-- 062:e5555555eeeeeeeeeddddddde0000000e8880000e8800008e8000088e0000888
-- 063:55555555eeeeeeeedddddddd0000000088880000888000088800008880000888
-- 064:5555555deeeeeeeddddddddd0000000d8888000d8880000d8800008d8000088d
-- 065:cccccccacccccccabbbbbbba0000000ab0a0b0aab0a0b0aa0000000aaaaaaaaa
-- 066:cccccccccccccccccbbbbbbbc0000000c0a0b0a0c0a0b0a0c0000000aaaaaaaa
-- 067:e0000000eeeeeeeeeddddddde0000000eddfffffeffddfffeffffddfeeeeeeee
-- 068:00000000eeeeeeeedddddddd0000000dfffffddffffddffffddfffffeeeeeeee
-- 069:00000000eeeeeeeeddddddddd0000000fddffffffffddffffffffddfeeeeeeee
-- 070:0000000deeeeeeeddddddddd0000000dfffffdddfffddffdfddffffdeeeeeeed
-- 071:baaaaa0abaa0000abaa1110abaabbb0abaaaaa0abaaaaa0abaaaaa0a0000000a
-- 072:cb0aaaa0cb000aa0cb011aa0cb0bbaa0cb0aaaa0cb0aaca0cb0aaaa0cb000000
-- 073:bbbbbb0abaaaaa0abacaaa0abaaaaa0abaa0000abaa1110abaabbb0abaaaaa0a
-- 074:cb0bbbb0cb0aaaa0cb0aaaa0cb0aaaa0cb000aa0cb011aa0cb0bbaa0cb0aaaa0
-- 075:0baaaaaa0ba000000bafffff0bafffff0bafffff0bafffff0bafffff0bafffff
-- 076:aaaaaa1000000a10fffffa10fffffa10fffffa10fffffa10fffffa10fffffa10
-- 077:baaaaaaabaa00000baa11111baabbbbbaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 078:aaaaaa0a00000a0a11111a0abbbbba0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 079:cb0aaaaacb000000cb011111cb0bbbbbcb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 080:aaaaaaa000000aa011111aa0bbbbbaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 081:0eeeeeee0ddddddd00000000fff95555fff99999ffffffffffffffffffffffff
-- 082:eeeeeee0ddddddd00000000055559fff99999fffffffffffffffffffffffffff
-- 083:ffffffffffffffffffffffffffffffff00000000888000088800008880000888
-- 084:00008888000888800088880000000000ffffffffffffffffffffffffffffffff
-- 085:ffffffffffffffffffffffffffffffff00000000bbbbbbbbaaaaaaaa00000001
-- 086:ffffffffffffffffffffffffffffffff00000000bbbbbbbbaaaaaaaa00000000
-- 087:0baaaaaa0ba000000bafffff0bafffff00000000bbbbbbbbaaaaaaaa00000000
-- 088:aaaaaa1000000a10fffffa10fffffa1000000000bbbbbbbbaaaaaaaa00000001
-- 089:00000001000000a100000a010000a0010000a001000a000100a000010a000001
-- 090:a00000000a00000000a00000000a00000000a0000000a00000000a00000000a0
-- 091:a0000001aaaaaaaa1111111100000000ffffffffffffffffffffffffffffffff
-- 092:0000000aaaaaaaaa1111111100000000ffffffffffffffffffffffffffffffff
-- 093:0000000aaaaaaaaa11111111000000000bafffff0bafffff0bafffff0bafffff
-- 094:a0000001aaaaaaaa1111111100000000fffffa10fffffa10fffffa10fffffa10
-- 095:0000000aaaaaaaaa1111111100000000000000000aaaaaaa0a1111110a1b1111
-- 096:a0000001aaaaaaaa111111110000000000000000aaaaaaaa1111111111111111
-- 097:0000000aaaaaaaaa111111110000000000000000aaaaaaaa1111111111111111
-- 098:a0000001aaaaaaaa111111110000000000000000aaaaaaa0111111101111b110
-- 099:a0000001aaaaaaaa11111111000000000eeeeeee0ddddddd00000000fff95555
-- 100:0000000aaaaaaaaa1111111100000000eeeeeee0ddddddd00000000055559fff
-- 101:fff99999ffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 102:99999fffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 103:000000000aaaaaaa0a1111110a1b11110a1111110a1aaaaa0a1000000a1aaaaa
-- 104:00000000aaaaaaa0111111101111b11011111110aaaaa11000000110aaaaa110
-- 105:0a1b11110a1111110a11111100000000ffffffffffffffffffffffffffffffff
-- 106:11111111111111111111111100000000ffffffffffffffffffffffffffffffff
-- 107:1111b110111111101111111000000000ffffffffffffffffffffffffffffffff
-- 108:0a1000000a1aaaaa0a1000000a1000000a1b11110a1111110a11111100000000
-- 109:00000110aaaaa11000000110000001101111b110111111101111111000000000
-- 110:a1111111a1000000a1000000a1000000a1000000a1000000a1000000a1000000
-- 111:1000000010000000100000001000000010000000100000001000000010000000
-- 113:a1111111a1000000aaaaaaaaa1001000a1110000a10000001100000011111111
-- 114:1000000010000000aaaaaaaa1000100010110000110000001000000011111111
-- 115:0000000000000000aaaaaaaa0000100000110000010000001000000011111111
-- 116:1aaaaaaa10000000100000001000000010000000100000001000111110001111
-- 117:aaaaaaa100000001000000010000000100000001000000011111000111110001
-- 118:1000111110000000100000001000000010000000100000001000111110001111
-- 119:1111000100000001000000010000000100000001000000011111000111110001
-- 120:1000111110000000100000001000000010000000100000001000000010000000
-- 121:1111000100000001000000010000000100000001000000010000000100000001
-- 122:1000000010000000100000001000000010000000100000001000000011111111
-- 123:0000000100000001000000010000000100000001000000010000000111111111
-- 124:a1111111a1000000a1000000a1000000a1000000a1000000aaaaaaaaa1001000
-- 125:100000001000000010000000100000001000000010000000aaaaaaaa10001000
-- 126:000000000000000000000000000000000000000000000000aaaaaaaa00001000
-- 127:a1111111a10000001100000011111111a1000000a1000000a1000000a1000000
-- 128:1011000011000000100000001111111110000000100000001000000010000000
-- 129:0011000001000000100000001111111100000000000000000000000000000000
-- 130:000000000000000000000000000000001aaaaaaa100000001000000010000000
-- 131:00000000000000000000000000000000aaaaaaa1000000010000000100000001
-- 132:1000000010000000100011111000111110001111100000001000000010000000
-- 133:0000000100000001111100011111000111110001000000010000000100000001
-- 134:0000000100000001000000010000000100000001000000010000000100000001
-- 135:1000000010000000100000001111111100000000000000000000000000000000
-- 136:0000000100000001000000011111111100000000000000000000000000000000
-- </TILES3>

-- <SPRITES3>
-- 000:ffffff00ffff0034fff02334fff02334fff02330fff02307fff02230ffff0223
-- 001:000fffff45500fff445550ff444440ff000000ff88995f0f000000ff33440fff
-- 002:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0303
-- 003:222000ff3333430023444430234434430223330278803003222332004330ffff
-- 004:ffffffffffffffff00000fff4445500f2222000f3000ffff000fffffffffffff
-- 005:ffff0303ffff0330fff03330fff03320fff03320fff02222fff02222fff02220
-- 006:3330ffff3440ffff44320fff34320fff34320fff35550fff33330fff0320ffff
-- 007:ffffffffffffff00ffff0034fff02334fff02334fff02330fff02307fff02230
-- 008:ffffffff000fffff45500fff445550ff444440ff000000ff88995f0f000000ff
-- 009:ffff0223fff00022ff034402f0344550f0334430f0233320ff022200fff00002
-- 010:33440fff222000ff333343002344443023443443022333027880300322233200
-- 011:ffffffffffffffffffffffff00000fff4445500f2222000f3000ffff000fffff
-- 012:fff03302fff03320ff033322ff033220f033220f022220ff022220fff0200fff
-- 013:334430ff234440ff0234320ff034320ff024320fff035550ff033330fff0220f
-- 014:ffff0302f000033002233330022332320222222202200000f00ffff0ffffffff
-- 015:34320fff33430fff24430fff04430fff04320fff35550fff33330fff0330ffff
-- 016:fff00022ff034402f0344550f0334430f0233320ff022200fff00002fffff004
-- 017:222000ff3333430023444430234434430223330278803003222332004320ffff
-- 018:ffffff04ffffff04ffffff04ffffff04fffff024fffff023ffffff03ffffff02
-- 019:4320ffff4420ffff4320ffff430fffff430fffff5550ffff3330ffff200fffff
-- 020:fffff044fffff044ffff0444fff04432ff044422ff035550ff033330fff0000f
-- 021:3220ffff32020fff20320fff20220fff02320fff022220ff022220fff0220fff
-- 022:fffff004fff00004ff053444ff033443ff033222ff033000fff00f02ffffff02
-- 023:4320ffff4320ffff430fffff420fffff220fffff0020ffff2220ffff220fffff
-- 024:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0202
-- 025:222000ff333343002344443023443443022333027880300322233200334430ff
-- 026:ffff0230ffff0233fffff033ffff0232ffff0233ffff0223ffff0222fffff022
-- 027:234440ff0444320f444220ff44220fff5550ffff3330ffff200fffff0fffffff
-- 028:222000ff3333430023444430234434430223330278803003222332003334440f
-- 029:fffff030fffff033ffff0333fff03332ff033322ff022220ff022220fff0000f
-- 030:222443200004420f2004320f2004320f0035550ff033330fff0000ffffffffff
-- 031:ffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff0034
-- 032:ffffffffffffffffffffffffffffffffffffffffffffffff000fffff45500fff
-- 033:fff02334fff02334fff02330fff02307fff02230ffff0223fff00022ff034402
-- 034:445550ff444440ff000000ff88995f0f000000ff33440fff222000ff33334300
-- 035:f0344550f0334430f0233320ff022200ff000002ff022002ff022330ff022223
-- 036:234444302344344302233302788030032223320022235550000333302204320f
-- 037:00000fff4445500f2222000f3000ffff000fffffffffffffffffffffffffffff
-- 038:ffffffffffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0dd
-- 039:ffffffff0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fff
-- 040:fff0000dff067780f0677888f0677780f0667700ff00000dffff0e0dffff00dd
-- 041:d0000fff0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fff
-- 042:ffffffffffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffff
-- 043:ffff0ee0ffff0ed0ffff0eddfff0eed0ff00ed0ff0dddd0ff0dddd0fff0dd0ff
-- 044:eee0ffffeee0ffff0e5e0fff0d5e0ffff0ee00fff0e5550ff0eeee0ff0ee00ff
-- 045:ffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0ddfff0000d
-- 046:0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fffd0000fff
-- 047:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffffff0e
-- 048:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffee0fffff
-- 049:ffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffffffffffff
-- 050:fffff0d0fffff0d0fffff0e0fffff0e0fff00eddff0ddddeff0ddddefff00000
-- 051:ee0fffffe50fffff550fffff5e0fffff5e0fffff5550ffffeee0ffffdd0fffff
-- 052:ffffff05ffffff05fffff055fffff055ffff055dfff0e555fff0eeeefff0ee00
-- 053:ed0fffffed0fffffd0ffffffd00fffff0dd0ffffdddd0fffdddd0fff0ed0ffff
-- 054:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddfffff0e0
-- 055:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeed0ffff
-- 056:fffff0e0fffff0d0fffff0e0fffff0e5fffff055ffff0e55ffff0eeefffff0dd
-- 057:eed0ffffe5e0ffff55e0ffff5ed0ffffd00fffff5d0fffffed0fffff00ffffff
-- 058:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffff0ee0
-- 059:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeee0ffff
-- 060:ffff0ee0ffff0ed0ffff0ed0fff0ded0fff0eed0ff0dddd0ff0dddd0fff0dd0f
-- 061:eee0ffffde50ffff055d0fff0eed0fff0eed0fff0e5550ff0eeee0fff0d00fff
-- 062:fffffffffffffffffff00000ff0deeeef0de55e0f0d0eee00dd0dee00ddd0de0
-- 063:ffffffffffffffffffffffff000fffffdee00fffdd5ee0ffdeeeee0fddd00000
-- 064:0ddd0dd006770770f0000000f0e0ff0d0e0fff0e0e0fff0e0e0ff0e00e0ff0e0
-- 065:ddd07795677000000000de0f0ff0e0ff0fff050f0fff050ffff050fffff050ff
-- 066:0ddd0dd006770770f0000000f0e0f0d0f0e0f0e0f0e0ff0eff0e0f0eff0e0ff0
-- 067:ddd07795677000000000de0ffff0e0fffff050ff0ff050ff0fff050fe0ff050f
-- 068:fffffffffffffffffffffffffffffffffffff000ffff0deefff0dd0eff0d00dd
-- 069:ffffffffffffffffffffffffffffffff00ffffffe50fffffeee0ffffd0ee50ff
-- 070:f0d0f0ddf0e0f00d0e50f0d00e0ff0e00e0f0e0f050f0e0f050f050f00ff00ff
-- 071:06778870d0000000d0d0f0e00e0ff0e50e0ff0e0f0e0f0e0f050f050f00ff00f
-- 072:fffffffffffffffffffffffffffff000ffff0deefff0dd0e000d00dd0ed0f0dd
-- 073:ffffffffffffffffffffffff00ffffffe50fffffeee0000fd0ee50e006778870
-- 074:0e0f0edd050f0e0d050f0e0f00ff050fffff050fffff00ffffffffffffffffff
-- 075:000000e00d0d0fe00ee0f0e0f0e0f050f050f00ff050fffff00fffffffffffff
-- 076:00ff00ff050f050f050f0e0f0e0f0e0f0e0ff0e00e50f0d0f0e0f00df0d0f0dd
-- 077:f00ff00ff050f050f0e0f0e00e0ff0e00e0ff0e5d0d0f0e0d000000006778870
-- 078:ff0d00ddfff0dd0effff0deefffff000ffffffffffffffffffffffffffffffff
-- 079:d0ee50ffeee0ffffe50fffff00ffffffffffffffffffffffffffffffffffffff
-- 080:ffffffff000000ffe55eee0f000e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 081:ffffffffff000000f0ee55ee0000e00055e0e0ffeeeee0ff55eddd0f00000d0f
-- 082:f0e06779f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 083:97660d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 084:ffffffffff000ffff0ddd0ffff0e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 085:fffffffffff000ffff0ddd0f0000e0ff55e0e0ffeeeee0ff55eddd0f00000d0f
-- 086:f0e06677f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 087:99760d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 088:0ddddddd0e5eeeee0dddddddf000ded5fff0d555fff05555ff0e5555ff0e5500
-- 089:ddddddd0eeeee5e0ddddddd05ddd000f55ed0fff55ee0fff55edd0ff00edd0ff
-- 090:ff0eee08ff0ddd00fff0ddddffff0dddfffff00dfffffff0ffffffffffffffff
-- 091:80ddd0ff00ddd0ffdddd0fffddd0ffffd00fffff0fffffffffffffffffffffff
-- 092:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5506
-- 093:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff60edd000
-- 094:eee00006000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 095:60000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 096:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5509
-- 097:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff80edd000
-- 098:eee00008000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 099:80000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 100:f00000ff0eeeee0f0ddde50f0dd5e5e00ddde5e00d0009e00d0000e00ddde5e0
-- 101:0ddde5e00ddde5e00ddde5e0088888e0077777e00ddde5e00ddde5e00ddde5e0
-- 102:0ddde5e0f00000e00ddde5e00ddde5e00dd5e5e00ddde50f0ddde50ff00000ff
-- 103:ffffffffffffffffff0ffffff0e00ffff0dee000f05dde55f0d55eddff0dded0
-- 104:fffffffffff00fffff0ed0fff0ed80ff00ed0fff5550ffffddd0ffff00d00fff
-- 105:fff00ed0ffff0eddffff0eddfff00ed0ff080ed0fff0ed0fffff00ffffffffff
-- 106:00dee0ffddddde0fddd55d0f000dd50ffff00d0ffffff0ffffffffffffffffff
-- 107:ffffffffffffffffffffffffffffffffffffffffffffff99fffff995fffff955
-- 108:ffffffffffffffffffffffffffffffffffffffff99ffffff599fffff5599ffff
-- 109:fffff955fffff955fffff999ffffff99ffffffffffffffffffffffffffffffff
-- 110:5599ffff5599ffff999fffffffffffffffffffffffffffffffffffffffffffff
-- 111:ffffffffffffffffffffff77fffff788ffff7889fff78899ff788995f7889955
-- 112:ffffffff7fffffff8777ffff88877fff99887fff999887ff5599887f5599887f
-- 113:f7889955ff788995fff78999ffff8888ffff7888fffff77fffffffffffffffff
-- 114:5599887f5999887f9998877f888877ff77ffffffffffffffffffffffffffffff
-- 115:ffffffffffffffffffff6f6ffff6f868ffff86fffff66fffff668ffff6f8ffff
-- 116:ffffffffffffffff6fffffff66f6ffff868f6fffff68f6fffff68fffffff66ff
-- 117:ff66fffffff86fffff6f8ffffff668f8ffff6686fffff6f6ffff6fffffffffff
-- 118:ffff8f6fffff66fffff68f6fff6866ff86866ffff6f6ffffff6fffffffffffff
-- 119:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0007f0ed0067f0ed0788
-- 120:ffffffff00000fff555550ffeeeeee0fdddddd0f7000dd0f7600dd0f8770dd0f
-- 121:f0ed0777f0ed0777f0ed0067f0ed0007f0edddddf0edddddff000000ffffffff
-- 122:7770dd0f7770dd0f7600dd0f7000dd0fdddddd0fdddddd0f000000ffffffffff
-- 123:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0000f0ed0000f0ed0009
-- 124:ffffffff00000fff555550ffeeeeee0fdddddd0f0900dd0f9000dd0f0000dd0f
-- 125:f0ed0055f0ed0000f0ed0008f0ed0080f0edddddf0edddddff000000ffffffff
-- 126:5800dd0f8000dd0f0000dd0f0000dd0fdddddd0fdddddd0f000000ffffffffff
-- 127:ffffffffff000000f04444440333333303222222032000000320000003200099
-- 128:ffffffff000000ff4444440f3333333022222220000002200099022099000220
-- 129:032099550320009903200000032000000322222203222222f0000000ffffffff
-- 130:5555022099000220009902200000022022222220222222200000000fffffffff
-- 131:ffffffffff000000f04444440333333303222222032000000320000003207777
-- 132:ffffffff000000ff4444440f3333333022222220000002200000022077770220
-- 133:032055550320777703200000032000000322222203222222f0000000ffffffff
-- 134:5555922077770220000002200000022022222220222222200000000fffffffff
-- 135:ffffffffff000000f0775556f0775556f077eee6f077ddd6f0770000ff00ffff
-- 136:ffffffff000fffff55500fff555550ffeeeed80fddd000ff000fffffffffffff
-- 137:ffffffffffffffffffffffffffffffffffffffffffffff00fffff055ffff0555
-- 138:ff0ee0fff0eeed0ff0eedd0ff0eedd0ff000000f055555505555555555555555
-- 139:ffffffffffffffffffffffffffffffffffffffff00ffffffee0fffff5ee0ffff
-- 140:fffffffffffffffffffffffffffffffffffffffffffffffffffffff0fffffff0
-- 141:fff05555ff000055f08887050888886008888760088876608887766088877605
-- 142:555555555555555555555555555555555555555e555555ee5555eeee55eeeeee
-- 143:5eee0fff5e0000ff5088870f08888860088887700777777006778776e0778776
-- 144:ffffffffffffffffffffffffffffffffffffffffffffffff0fffffff0fffffff
-- 145:fffffff0fffffff0ffffff08ffffff08ffffff08ffffff07ffffff06fffffff0
-- 146:8887660e887760ee887660de887600de876600de7760e0de6660ee5500000005
-- 147:eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee5555555555555555
-- 148:e0677877ee077877ee077777eee07787eed07787edd007775e0d066650000000
-- 149:0fffffff0fffffff60ffffff70ffffff70ffffff60ffffff60ffffff0fffffff
-- 150:ffffffffffffffffffff0000fff0555eff05555eff0e55eeff0eee0dff0ddddd
-- 151:f0509705055077050000000e9705eeeed70eee00d00e0000dee00000dee00000
-- 152:5555555555eeee55eeeeeeee0000000000000000000000000000000000000000
-- 153:50970e0f50770ee0e0000000eedde09700ddd0750000d00e00000dde00000ddd
-- 154:ffffffffffffffff0000ffff555e0fff555ed0ff55eed0ffee0dd0ffddddd0ff
-- 155:fff0ddddffff00eefffff0eefffff0deffffff0dfffffff0ffffffffffffffff
-- 156:ede00000edd00000edd00000edd00000dedd0000dd0055000d0555e0f0e55ee0
-- 157:00000000000000000000000000000000000000000000000000000000dddddddd
-- 158:00000ddd00000ddd00000ddd00000ddd0000dddd005500dd0555e0d0055eed0f
-- 159:dddd0fffdd00ffffdd0fffffdd0fffffd0ffffff0fffffffffffffffffffffff
-- 160:f0eeeeeeff0eeeeefff0eeeeffff0eeefffff0eeffffff0efffffff0ffffffff
-- 161:0dddddd00dddddd000000000e0ffff05e0ffff0550ffff0e80fffff00fffffff
-- 162:55eedd0f55eed0ff5eed0fff5ed0ffffed0fffff50ffffff80ffffff0fffffff
-- </SPRITES3>

-- <MAP3>
-- 000:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010300000000000000000000000000000000000000000000000000000402010201020102010201020102010201020102010201020102010201020102010201020102010201020103000000000000000000000000000000000000000000000000000004020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 001:506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050700000000000000000000000000000000000000000000000000000806050605060506050605060506050605060506050605060506050605060506050605060506050605060507000000000000000000000000000000000000000000000000000008060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 002:90a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090b00000000000000000000000000000000000000000000000000000c0a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090b00000000000000000000000000000000000000000000000000000c0a090a090a090a090a090a090a090a090a090a090a090a090a090a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 003:d0e0d0e0d0e0d0e0d0f001e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e01121d0e0d0e0d0e0000000000000000000000000000000000000000000000000000000000000d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0000000000000000000000000000000000000000000000000000000000000d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 004:314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314100000000000000000000000000000000000000000000000000000000000031413141314131413141314131413141314131413141314131413141314131413141314131413141000000000000000000000000000000000000000000000000000000000000314131413141314131413141314131413141314131413141314100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 005:515151515151515151515151617151515151515151515151515151516171515151515151515151515151515161715151515100000000000000000000000000000000000000000000000000000000000051515151515151515151515151516171515151515151515151515151515151515151515161715151000000000000000000000000000000000000000000000000000000000000515151515151515151515151617151515151515151515151515100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 006:0000819191a1819191a10000617100000000819191a1819191a10000617100000000819191a1819191a1000061710000000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a1000061710000819191a1819191a100000000819191a181916171000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a161710000819191a1819191a1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 007:0000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d1000061710000000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d1000061710000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c16171000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d161710000b1c1c1d1b1c1c1d1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 008:0000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d1000061710000000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d1000061710000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c16171000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d161710000b1c1c1d1b1c1c1d1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 009:0000e1f1f102e1f1f1020000122200000000e1f1f102e1f1f1020000122200000000e1f1f102e1f1f102000012220000000000000000000000000000000000000000000000000000000000000000000000000000e1f1f102e1f1f102000012220000e1f1f102e1f1f10200000000e1f1f102e1f11222000000000000000000000000000000000000000000000000000000000000000000000000e1f1f102e1f1f10212220000e1f1f10232425262000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 010:0000819191a1819191a10000617100000000819191a1819172820000617100000000819191a1819191a1000061710000000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a1000061710000819191a1819191a100000000819191a181916171000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a161710000819191a192a2b2c2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 011:0000b1c1c1d1b1d2e2f20000617100000000b1c1c1d1b1c103130000617100000000b1c1c1d1b1c1c1d100006171d2e2f20000000000000000000000000000000000000000000000000000000000000000000000b1d2e2f2b1c1c1d1000061710000b1c1c1d1b1c1c1d100000000b1c1c1d1b1d2e2f2000000000000000000000000000000000000000000000000000000000000000000000000b1c1d2e2f2c1c1d161710000b1c1c1d123334353000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 012:0000b1c1c1d1b16373830000617172820000b1c1c1d1728272820000617100000000b1c1c1d1b1c1c1d1000061716373830000000000000000000000000000000000000000000000000000000000000000000000b1637383b1c1c1d1000061710000b1c1c1d1b172827282000000b1c1c1d1b1637383000000000000000000000000000000000000000000000000000000000000000000000000b1c1637383c1c1d161710000b1c1c1d123334353000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 013:0000e1f1f102e193a3d10000617103130000e1f1f102031303130000617100000000e1f1f102e1f1f1020000617193a3d10000000000000000000000000000000000000000000000000000000000000000000000e193a3d1e1f1f102000061710000e1f1f102e103130313000000e1f1f102e193a3d1000000000000000000000000000000000000000000000000000000000000000000000000e1f193a3d1f1f10261710000e1f1f10223b3c353000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 014:d3d3d3d3d3d3d3d3d3d3d3d3d3d31020d3d3d3d3d3d310201020d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3e3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f304d3d3d3d3d3d3d3d3d3d3d3d3d3d3140000006124d3d3d3d3d3d3d320102010d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3e3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f304d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 015:506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060344454445444544454445444544454445444544454645060506050605060506050605060740000006184506050605060506050605060506050605060506050605060506050603444544454445444544454445444544454445444546450605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 016:1020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010300000000000000000000000000000000000000000000040201020102010201020102010209400000061a4102010201020102010201020102010201020102010201020102010300000000000000000000000000000000000000000000040201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 017:5070000000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 018:1030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e040201030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e040201030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e04020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 019:d4e43141314131413141314131413141314131413141314131413141806050703141314131413141314131413141314131413141314131413141f405507031413141314131413141314131413141314131413141314131418060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 020:0000000000b4c40000819191a100152500819191a10000b4c400000040201030000000b4c40000819191a100152500819191a10000b4c400000000004030000000b4c40000819191a100152500819191a10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 021:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000008070000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 022:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000040201030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000004030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 023:0000000000b4c40000e1f1f10200000000e1f1f1020000b4c400000080605070000000b4c40000e1f1f10200000000e1f1f1020000b4c400000000008070000000b4c40000e1f1f10200000000e1f1f1020000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 024:0000000000b4c400000000000035353535000000000000b4c400000040201030000000b4c400000000000035353535000000000000b4c400000000004030000000b4c400000000000035353535000000000000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 025:0000000000b4c400000000000045454545000000000000b4c400000080605070000000b4c400000000000045454545000000000000b4c400000000008070000000b4c400000000000045454545000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 026:000055655575856555655565556555655565556555655575856555654020103055655575856555655565556555655565556555655575856555650000403055655575856555655565556555655565556555655575856555654020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 027:000095a595a595a595a595a595a595a595a595a595a595a595a595a58060507095a595a595a595a595a595a595a595a595a595a595a595a595a50000807095a595a595a595a595a595a595a595a595a595a595a595a595a58060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 028:0000b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c540201030b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c500004030b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c54020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 029:0000000000b4c40000b1c1c1d100566600b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100566600b1c1c1d10000b4c400000000008070000000b4c40000b1c1c1d100566600b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 030:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000040201030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000004030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 031:d3d3d31400b4c40000b1c1c1d100768600b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100768600b1c1c1d10000b4c40024d3d3d35070000000b4c40000b1c1c1d100768600b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 032:1020103000b4c4000096a6a6b600c6d60096a6a6b60000b4c400000040201030000000b4c4000096a6a6b600c6d60096a6a6b60000b4c400402010201030000000b4c4000096a6a6b600c6d60096a6a6b60000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 033:5060507000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c400806050605070000000b4c400000000000000000000000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 034:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103000000000000000000000000000000000000000000000000000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020103000000000000000000000000000000000000000000000000000004020
-- 035:506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060507000000000000000000000000000000000000000000000000000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060507000000000000000000000000000000000000000000000000000008060
-- 036:90a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090b00000000000000000000000000000000000000000000000000000c0a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090a090b00000000000000000000000000000000000000000000000000000c0a0
-- 037:d0e0d0e0d0e0d0e0d0f001e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0000000000000000000000000000000000000000000000000000000000000d0e01121d0e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e01121d0e0d0e0d0e0d0e0d0e0000000000000000000000000000000000000000000000000000000000000
-- 038:314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141000000000000000000000000000000000000000000000000000000000000314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141314131413141000000000000000000000000000000000000000000000000000000000000
-- 039:515151515151515151515151617151515151515151515151515151516171515151515151515151515151515151515151515151515151515151515151617151515151515151515151515151516171515151515151515151515151000000000000000000000000000000000000000000000000000000000000515151515151515151515151617151515151515151515151515151515151515151515151617151515151515151515151515151515151515151515151515151515151515161715151515151515151515151515151617151515151000000000000000000000000000000000000000000000000000000000000
-- 040:0000819191a1819191a1000061710000000000000000000000000000617100000000819191a1819191a1000000000000000000000000000000000000617100000000819191a1819191a1000061710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a10000617100000000819191a1819191a10000000000000000000061710000000000000000000000000000000000000000819191a1819191a10000617100000000819191a1819191a1000061710000000000000000819191a1819191a100000000819191a1819191a1000000000000
-- 041:0000b1c1c1d1b1c1c1d1000061710000000000000000000000000000617100000000b1c1c1d1b1c1c1d1000000000000000000000000000000000000617100000000b1c1c1d1b1c1c1d1000061710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d10000000000000000000061710000000000000000000000000000000000000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d1000061710000000000000000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c1c1d1000000000000
-- 042:0000b1c1c1d1b1c1c1d1000061710000000000000000000000000000617100000000b1c1c1d1b1c1c1d1000000000000000000000000000000000000617100000000b1c1c1d1b1c1c1d1000061710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d10000000000000000000061710000000000000000000000000000000000000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d1000061710000000000000000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c1c1d1000000000000
-- 043:0000e1f1f102e1f1f102000012220000000000000000000000000000122200000000e1f1f102e1f1f102000000000000000000000000000000000000122200000000e1f1f102e1f1f102000012220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e1f1f102e1f1f1020000122200000000e1f1f102e1f1f1020000000000000000000012220000000000000000000000000000000000000000e1f1f102e1f1f1020000122200000000e1f1f102e1f1f102000012220000000000000000e1f1f102e1f1f10200000000e1f1f102e1f1f102000000000000
-- 044:0000819191a1819191a1000061710000000000000000000000000000617100000000819191a1819191a1000000728200000000000000000000000000617100000000819191a1819191a1000061710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000819191a1819191a10000617100000000819191a1819191a10000000000000000000061710000000000000000000000000000000000000000819191a1819191a10000617100000000819191a1819191a1000061710000000000000000819191a1819191a100000000819191a1819191a1000000000000
-- 045:0000b1c1c1d1b1d2e2f2000061710000000000000000000000000000617100000000b1c1c1d1b1c1c1d100000003130000000000000000000000000061710000d2e2f2c1c1d1b1c1c1d1000061710000000000000000d2e2f2000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1d2e2f2d10000617100000000b1c1c1d1b1c1c1d10000000000000000000061710000000000000000000000000000000000000000b1c1c1d1b1c1c1d10000617100000000b1c1c1d1b1c1c1d1d2e2f2710000000000000000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c1c1d1000000000000
-- 046:0000b1c1c1d1b1637383000061710000000072820000000000000000617100000000b1c1c1d1b1c1c1d100728272827282000000000000000000000061710000637383c1c1d1b1c1c1d1000061710000000000000000637383000000000000000000000000000000000000000000000000000000000000000000b1c1c1d1637383d10000617100000000b1c1c1d1b1c1c1d10000000000000000000061710000728272820000000000000000000000000000b1c1c1d1b1c172820000617100000000b1c1c1d1b1c1c1d1637383710000000000000000b1c1c1d1b1c1c1d100000000b1c1c1d1b1c1c1d1000000000000
-- 047:0000e1f1f102e193a3d1000061710000000003130000000000000000617100000000e1f1f102e1f1f1020003130313031300000000000000000000006171000093a3d1f1f102e1f1f10200006171000000000000000093a3d1000000000000000000000000000000000000000000000000000000000000000000e1f1f10293a3d1020000617100000000e1f1f102e1f1f1020000000000000000000061710000031303130000000000000000000000000000e1f1f102e1f103130000617100000000e1f1f102e1f1f10293a3d1710000000000000000e1f1f102e1f1f10200000000e1f1f102e1f1f102000000000000
-- 048:d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d31020d3d3d3d3d3d3140061710024d3d3d3d3d3d3d3d3d3d3d3201020102010d3d3d3d3d3d314000000006124d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3e3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f3f304d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3140000000024d3d3d3d310201020d3d3d3d3d314000000000024d3d3d3d3d3d3d3d31020d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3d3
-- 049:506050605060506050605060506050605060506050605060506074006171008450605060506050605060506050605060506050605060507000000000618450605060506050605060506050605060506050605060506050605060506050603444544454445444544454445444544454445444546450605060506050605060506050605060506050605060506050605060506050605060740000000084506050605060506050605060507000000000008450605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 050:10201020102010201020102010201020102010201020102010209400617100a41020102010201020102010201020102010201020102010300000000061a4102010201020102010201020102010201020102010201020102010201020103000000000000000000000000000000000000000000000402010201020102010201020102010201020102010201020102010201020102010209400000000a410201020102010201020102010300000000000a410201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 051:5070000000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 052:1030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e040201030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e040201030d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e0d0e04020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 053:d4e43141314131413141314131413141314131413141314131413141806050703141314131413141314131413141314131413141314131413141f405507031413141314131413141314131413141314131413141314131418060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 054:0000000000b4c40000819191a100152500819191a10000b4c400000040201030000000b4c40000819191a100152500819191a10000b4c400000000004030000000b4c40000819191a100152500819191a10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 055:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000008070000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 056:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000040201030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000004030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 057:0000000000b4c40000e1f1f10200000000e1f1f1020000b4c400000080605070000000b4c40000e1f1f10200000000e1f1f1020000b4c400000000008070000000b4c40000e1f1f10200000000e1f1f1020000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 058:0000000000b4c400000000000035353535000000000000b4c400000040201030000000b4c400000000000035353535000000000000b4c400000000004030000000b4c400000000000035353535000000000000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 059:0000000000b4c400000000000045454545000000000000b4c400000080605070000000b4c400000000000045454545000000000000b4c400000000008070000000b4c400000000000045454545000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 060:000055655575856555655565556555655565556555655575856555654020103055655575856555655565556555655565556555655575856555650000403055655575856555655565556555655565556555655575856555654020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 061:000095a595a595a595a595a595a595a595a595a595a595a595a595a58060507095a595a595a595a595a595a595a595a595a595a595a595a595a50000807095a595a595a595a595a595a595a595a595a595a595a595a595a58060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 062:0000b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c540201030b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c500004030b5c5b5d5e5c5b5f5061626c53646b5f5061626c5b5d5e5c5b5c54020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 063:0000000000b4c40000b1c1c1d100566600b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100566600b1c1c1d10000b4c400000000008070000000b4c40000b1c1c1d100566600b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 064:0000000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000040201030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c400000000004030000000b4c40000b1c1c1d100000000b1c1c1d10000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 065:d3d3d31400b4c40000b1c1c1d100768600b1c1c1d10000b4c400000080605070000000b4c40000b1c1c1d100768600b1c1c1d10000b4c40024d3d3d35070000000b4c40000b1c1c1d100768600b1c1c1d10000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 066:1020103000b4c4000096a6a6b600c6d60096a6a6b60000b4c400000040201030000000b4c4000096a6a6b600c6d60096a6a6b60000b4c400402010201030000000b4c4000096a6a6b600c6d60096a6a6b60000b4c40000004020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 067:5060507000b4c400000000000000000000000000000000b4c400000080605070000000b4c400000000000000000000000000000000b4c400806050605070000000b4c400000000000000000000000000000000b4c40000008060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060
-- 102:e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:172737373737172737373737172737373737172737373737172737373737172737373737172737373737172737373737172737373737172737373737000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:e6f607475707e6f607070707e6f607475707e6f607070707e6f607475707e6f607070707e6f607475707e6f607070707e6f607475707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:e6f607677707e6f607070707e6f607677707e6f607070707e6f607677707e6f607070707e6f607677707e6f607070707e6f607677707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:e6f607879707e6f607070707e6f607879707e6f607070707e6f607879707e6f607070707e6f607879707e6f607070707e6f607879707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:e6f607a7b707e6f607070707e6f607a7b707e6f607070707e6f607a7b707e6f607070707e6f607a7b707e6f607070707e6f607a7b707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7c7d7e7e7e7e7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:f70818181818f70818181818f70818181818f70818181818f70818181818f70818181818f70818181818f70818181818f70818181818f70818181818000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:e6f607283807e6f607070707e6f607283807e6f607070707e6f607283807e6f607070707e6f607283807e6f607070707e6f607283807e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707e6f607485807e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:e6f607f66807e6f607070707e6f607f66807e6f607070707e6f607f66807e6f607070707e6f607f66807e6f607070707e6f607f66807e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:e6f607788807e6f607070707e6f607788807e6f607070707e6f607788807e6f607070707e6f607788807e6f607070707e6f607788807e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707e6f607070707000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP3>

-- <FLAGS3>
-- 000:00101010101010101010101010000000000000000000000000000000000000000000000000000010100000000000000010100000000000000000000000101010101010101010101010101000001010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </FLAGS3>

-- <TILES4>
-- 000:ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
-- 001:bbbbbbbbbbbbbbbb00000000aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaa0baa
-- 002:bbbbbbb0bbbbbbb000000000aa0baaa0aa0baaa0aa0baaa0aa0baaa0aa0baaa0
-- 003:aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaa0baa11111111aaaa0baa00000000
-- 004:aa0baaa0aa0baaa0aa0baaa0aa0baaa0aa0baaa011111111aa0baaa000000000
-- 005:bbbbbbbbbbbbbbbb00000000aaaa0baaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 006:bbbbbbb0bbbbbbb000000000aa0baaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 007:000000000aaaaaaa0a1111110a1b11110a1111110a1111110a1111110a111111
-- 008:00000000aaaaaaaa111111111111111111111111111111111111111111111111
-- 009:00000000aaaaaaa0111111101111b11011111110111111101111111011111110
-- 010:0eeeeeee0ddddddd000000000a1955550a1999990a1111110a1111110a111111
-- 011:eeeeeee0ddddddd0000000005555911199999111111111111111111111111111
-- 012:01abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa101abaaa1
-- 013:a1101010a1101010a1101010a1101010a1101010a1101010a1101010a1101010
-- 014:0eeeeeee0ddddddd00000000fff95555fff99999ffffffffffffffffffffffff
-- 015:eeeeeee0ddddddd00000000055559fff99999fffffffffffffffffffffffffff
-- 016:cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb011111cb0baaa0cb000000
-- 017:00000000aaaaaaaabbbbbbbbaaaaaaaa11111111111111110000000000000000
-- 018:0abaaa100bbbbb100abaaa100abaaa100abaaa100abaaa100abaaa1001111110
-- 019:cb0bbbb0cb0bbbb0cb000000cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0baaa0
-- 020:0a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111111
-- 021:1111111111111111111111111111111111111111111111111111111111111111
-- 022:1111111011111110111111101111111011111110111111101111111011111110
-- 023:00000000bbbbbbbb1abbbaaa1abbbaaa1ab0baaa1abbbaaa1111111100000000
-- 024:00000000bbbbb111aa111010aa111010aa101010aa1110101111111100000000
-- 025:0a1111110a1111110a1111110a1111110a1b11110a1111110a11111100000000
-- 026:1111111111111111111111111111111111111111111111111111111100000000
-- 027:111111101111111011111110111111101111b110111111101111111000000000
-- 028:000000000aaaaaaa0a1111110a1b11110a1111110a11111b0a1111b00a111b00
-- 029:00000000aaaaaaaa1111bbbb11bbb000bb0000aab0000aaa000000aa0000000a
-- 030:00000000aaaaaaaabbbb1111000bbb11aa0000bbaaaa000baaaa0000aaaa0000
-- 031:00000000aaaaaaa0111111101111b11011111110b11111100b11111000b11110
-- 032:0a11bb000a11b0aa0a1b00aa0a1b0aaa0abb0aaa0ab00aaa0ab0aaaa0ab0a000
-- 033:0000000aa0000000aaa00000aaaaa000aaaaaa00aaaaaabb00000bbb00000bbb
-- 034:aaaa0000aaaa0000aaaa0000aaa000000aa0000abb00000abbb00aaabbbaaaaa
-- 035:00bb11100a0b11100a00b110aaa0b110aaa0bb10aaa00b10aaaa0b10aaaa0b10
-- 036:0ab000000ab000000ab000000abb00000a1b00000a1b000a0a11b00a0a11bb0a
-- 037:00000bbb000aabbb0aaaaabb0aaaa00aaaaaa000aaaa0000aaaa0000aaaa0000
-- 038:bbbaaaaabbbaaaaabb000000aa000000aaa00000aaaaa000aaaaaaa00aaaaaaa
-- 039:aaa00b1000000b1000000b100000bb100000b1100000b110000b1110a0bb1110
-- 040:000000000abbbbbb0a1111110a1111110a1100000a1104440a1103330a110000
-- 041:00000000bbbbbbbb111111111111111100000011000000113330001100000011
-- 042:00000000bbbbbbb0111111101111111017191110111111101111111013171110
-- 043:ccccccccc0bbbbbbc0000000c0bbbbbbc000aaaac0aaaaaac0000000ffffffff
-- 044:ccccccccbbbbbbbb00000000bbbbbbbbaaaa0000aaaaaaaa00000000ffffffff
-- 045:cccccccabbbbbb0a0000000abbbbbb0a0000aa0aaaaaaa0a0000000affffffff
-- 046:0a111b000a1111b00a11111b0a1111110a1b11110a1111110a11111100000000
-- 047:aaaa00000aaa0000b00a0000bb00000011bbb0001111bbbb1111111100000000
-- 048:0aaaaaaa00aaaaa0000aa00b000000bb000bbb11bbbb11111111111100000000
-- 049:00b111100b111110b1111110111111101111b110111111101111111000000000
-- 050:0a1102220a1100000a1100000a1111110a1111110a111111000000000aaaaaaa
-- 051:22222011000000110000001111111111111111111111111100000000aaaaaaaa
-- 052:1111111011111110aaaaa11011111110111111101111111000000000aaaaaaa0
-- 053:0111111101111111011111110111111101111111011111110111111101111111
-- 054:1110a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111
-- 055:cccccccccccccccccbbbbbbbc0000000c0a0b0a0c0a0b0a0c0000000aaaaaaaa
-- 056:ccccccccccccccccbbbbbbbb00000000b0a0b0a0b0a0b0a000000000aaaaaaaa
-- 057:cccccccacccccccabbbbbbba0000000ab0a0b0aab0a0b0aa0000000aaaaaaaaa
-- 058:ccccccccc0bbbbbbc0000000c0bbbbbbc0aa0000c0aaaaaac0000000ffffffff
-- 059:aaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0a1111110aaaaa0b0a0000000a
-- 060:bbbbbb0abbbbbb0a0000000aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0a
-- 061:cb0a0baacb0a0baacb0a0baacb0a0baacb0a0baacb011111cb0a0baacb000000
-- 062:cb0bbbbbcb0bbbbbcb000000cb0a0baacb0a0baacb0a0baacb0a0baacb0a0baa
-- 063:ccccccccbbbbbbbb00000000bbbbbbbb0000aaaaaaaaaaaa00000000ffffffff
-- 064:cccccccabbbbbb0a0000000abbbbbb0aaaaa000aaaaaaa0a0000000affffffff
-- 065:cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 066:aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 067:aa0baaa0aa0baaa0aa0baaa0aa0baaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 068:0eeeeeee0ddddddd000000001119555511199999111111111111111111111111
-- 069:eeeeeee0ddddddd0000000005555911099999110111111101111111011111110
-- 070:0eeeeeee0ddddddd00000000aaa9555511199999111111110000000000000000
-- 071:eeeeeee0ddddddd00000000055559aaa99999111111111110000000000000000
-- 072:fb1ffff1fb1ffff1fb1fff1ffb1ff1fffb1ff1fffb1f1ffffb1f1ffffb11ffff
-- 073:affffa1faffffa1ffafffa1fffaffa1fffaffa1ffffafa1ffffafa1fffffaa1f
-- 074:faaaaaaafb1faffffb1faffffb1ffafffb1ffafffb1fffaffb1ffffafb1ffffb
-- 075:aaaaaaaffff1fa1ffff1fa1fff1ffa1fff1ffa1ff1fffa1f1ffffa1fbffffa1f
-- 076:000000000e5555550edddddd0edddddd0edddddd0edddddd0edddddd0edddddd
-- 077:0000000055555555dddddddddddd0000dddd0999dddd0000dddddddddddddddd
-- 078:0000000055555555dddddddd0000dddd9990dddd0000dddddddddddddddddddd
-- 079:0000000055555550ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0ddddddd0
-- 080:0eddd0000eddd0440eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 081:0000000044444440222222202222222022222220222222202222222000000020
-- 082:0000000004444444032222220322222203222222032222220322222203000000
-- 083:000dddd0440dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 084:0eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd0320eddd032
-- 085:3333332022222220222222202222222022222220222222202222222000000020
-- 086:0333333303222222032222220322222203222222032222220322222203000000
-- 087:220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0220dddd0
-- 088:3333332022222220222222202222222022222220222222202222222022222220
-- 089:0333333303222222032222220322222203222222032222220322222203222222
-- 090:bbbbbb0abbbbbb0a0000000aaa0baa0aaa0baa0aaa0baa0aaa0baa0aaa0baa0a
-- 091:aa0baa0aaa0baa0aaa0baa0aaa0baa0aaa0baa0a1111110aaa0baa0a0000000a
-- 093:011a1111011a1111011a1111011a1111011a1111011a1111011a1111011a1111
-- 094:1110101011101010111010101110101011101010111010101110101011101010
-- 095:0000111100000000001111110000000000001000000010000000100000001000
-- 096:1111111100000000111111110000000000000000000000000000000000000000
-- 097:1111000000000000111111000000000000010000000100000001000000010000
-- 098:0000100000001000000010000000100000001000000010000000100000001000
-- 099:0000aaaa00001111000011110000111100001111000011110000111100001111
-- 100:aaaa000011110000111100001111000011110000111100001111000011110000
-- 101:0001000000010000000100000001000000010000000100000001000000010000
-- 102:0000100000001000000010000000100000000000000000000000000000000000
-- 103:0001000000010000000100000001000000000000000000000000000000000000
-- 104:00000000aaaaaaaa11aaa11111aaa11111a0a11111aaa1111111111100000000
-- 105:00000000aaaaa111111110101111101011101010111110101111111100000000
-- 106:cb0a0baacb0a0baacb0a0baacb0a0baacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 107:cb0bbbbbcb0bbbbbcb000000cb0a0baacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 108:bbbbbb0abbbbbb0a0000000aaaaa0b0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- </TILES4>

-- <SPRITES4>
-- 000:ffffff00ffff0034fff02334fff02334fff02330fff02307fff02230ffff0223
-- 001:000fffff45500fff445550ff444440ff000000ff88995f0f000000ff33440fff
-- 002:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0303
-- 003:222000ff3333430023444430234434430223330278803003222332004330ffff
-- 004:ffffffffffffffff00000fff4445500f2222000f3000ffff000fffffffffffff
-- 005:ffff0303ffff0330fff03330fff03320fff03320fff02222fff02222fff02220
-- 006:3330ffff3440ffff44320fff34320fff34320fff35550fff33330fff0320ffff
-- 007:ffffffffffffff00ffff0034fff02334fff02334fff02330fff02307fff02230
-- 008:ffffffff000fffff45500fff445550ff444440ff000000ff88995f0f000000ff
-- 009:ffff0223fff00022ff034402f0344550f0334430f0233320ff022200fff00002
-- 010:33440fff222000ff333343002344443023443443022333027880300322233200
-- 011:ffffffffffffffffffffffff00000fff4445500f2222000f3000ffff000fffff
-- 012:fff03302fff03320ff033322ff033220f033220f022220ff022220fff0200fff
-- 013:334430ff234440ff0234320ff034320ff024320fff035550ff033330fff0220f
-- 014:ffff0302f000033002233330022332320222222202200000f00ffff0ffffffff
-- 015:34320fff33430fff24430fff04430fff04320fff35550fff33330fff0330ffff
-- 016:fff00022ff034402f0344550f0334430f0233320ff022200fff00002fffff004
-- 017:222000ff3333430023444430234434430223330278803003222332004320ffff
-- 018:ffffff04ffffff04ffffff04ffffff04fffff024fffff023ffffff03ffffff02
-- 019:4320ffff4420ffff4320ffff430fffff430fffff5550ffff3330ffff200fffff
-- 020:fffff044fffff044ffff0444fff04432ff044422ff035550ff033330fff0000f
-- 021:3220ffff32020fff20320fff20220fff02320fff022220ff022220fff0220fff
-- 022:fffff004fff00004ff053444ff033443ff033222ff033000fff00f02ffffff02
-- 023:4320ffff4320ffff430fffff420fffff220fffff0020ffff2220ffff220fffff
-- 024:fff00022ff034402f0344550f0334430f0233320ff022200fff00002ffff0202
-- 025:222000ff333343002344443023443443022333027880300322233200334430ff
-- 026:ffff0230ffff0233fffff033ffff0232ffff0233ffff0223ffff0222fffff022
-- 027:234440ff0444320f444220ff44220fff5550ffff3330ffff200fffff0fffffff
-- 028:222000ff3333430023444430234434430223330278803003222332003334440f
-- 029:fffff030fffff033ffff0333fff03332ff033322ff022220ff022220fff0000f
-- 030:222443200004420f2004320f2004320f0035550ff033330fff0000ffffffffff
-- 031:ffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff0034
-- 032:ffffffffffffffffffffffffffffffffffffffffffffffff000fffff45500fff
-- 033:fff02334fff02334fff02330fff02307fff02230ffff0223fff00022ff034402
-- 034:445550ff444440ff000000ff88995f0f000000ff33440fff222000ff33334300
-- 035:f0344550f0334430f0233320ff022200ff000002ff022002ff022330ff022223
-- 036:234444302344344302233302788030032223320022235550000333302204320f
-- 037:00000fff4445500f2222000f3000ffff000fffffffffffffffffffffffffffff
-- 038:ffffffffffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0dd
-- 039:ffffffff0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fff
-- 040:fff0000dff067780f0677888f0677780f0667700ff00000dffff0e0dffff00dd
-- 041:d0000fff0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fff
-- 042:ffffffffffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffff
-- 043:ffff0ee0ffff0ed0ffff0eddfff0eed0ff00ed0ff0dddd0ff0dddd0fff0dd0ff
-- 044:eee0ffffeee0ffff0e5e0fff0d5e0ffff0ee00fff0e5550ff0eeee0ff0ee00ff
-- 045:ffffff00fffff0eeffff0deeffff0d00ffff0d06ffff0dd0fffff0ddfff0000d
-- 046:0000ffffe550ffffeee50fff000000ff778880ff000000ff0e0e0fffd0000fff
-- 047:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffffff0e
-- 048:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffee0fffff
-- 049:ffffffff00ffffff0000000f5e5555500ddddd00f0dd0ffff000ffffffffffff
-- 050:fffff0d0fffff0d0fffff0e0fffff0e0fff00eddff0ddddeff0ddddefff00000
-- 051:ee0fffffe50fffff550fffff5e0fffff5e0fffff5550ffffeee0ffffdd0fffff
-- 052:ffffff05ffffff05fffff055fffff055ffff055dfff0e555fff0eeeefff0ee00
-- 053:ed0fffffed0fffffd0ffffffd00fffff0dd0ffffdddd0fffdddd0fff0ed0ffff
-- 054:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddfffff0e0
-- 055:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeed0ffff
-- 056:fffff0e0fffff0d0fffff0e0fffff0e5fffff055ffff0e55ffff0eeefffff0dd
-- 057:eed0ffffe5e0ffff55e0ffff5ed0ffffd00fffff5d0fffffed0fffff00ffffff
-- 058:ff067780f0677888f0677780f0667700ff00000dffff0e0dffff00ddffff0ee0
-- 059:0ee0000000ee677800de0000ddd0eeed0dd00dddd0de0000dde00fffeee0ffff
-- 060:ffff0ee0ffff0ed0ffff0ed0fff0ded0fff0eed0ff0dddd0ff0dddd0fff0dd0f
-- 061:eee0ffffde50ffff055d0fff0eed0fff0eed0fff0e5550ff0eeee0fff0d00fff
-- 062:fffffffffffffffffff00000ff0deeeef0de55e0f0d0eee00dd0dee00ddd0de0
-- 063:ffffffffffffffffffffffff000fffffdee00fffdd5ee0ffdeeeee0fddd00000
-- 064:0ddd0dd006770770f0000000f0e0ff0d0e0fff0e0e0fff0e0e0ff0e00e0ff0e0
-- 065:ddd07795677000000000de0f0ff0e0ff0fff050f0fff050ffff050fffff050ff
-- 066:0ddd0dd006770770f0000000f0e0f0d0f0e0f0e0f0e0ff0eff0e0f0eff0e0ff0
-- 067:ddd07795677000000000de0ffff0e0fffff050ff0ff050ff0fff050fe0ff050f
-- 068:fffffffffffffffffffffffffffffffffffff000ffff0deefff0dd0eff0d00dd
-- 069:ffffffffffffffffffffffffffffffff00ffffffe50fffffeee0ffffd0ee50ff
-- 070:f0d0f0ddf0e0f00d0e50f0d00e0ff0e00e0f0e0f050f0e0f050f050f00ff00ff
-- 071:06778870d0000000d0d0f0e00e0ff0e50e0ff0e0f0e0f0e0f050f050f00ff00f
-- 072:fffffffffffffffffffffffffffff000ffff0deefff0dd0e000d00dd0ed0f0dd
-- 073:ffffffffffffffffffffffff00ffffffe50fffffeee0000fd0ee50e006778870
-- 074:0e0f0edd050f0e0d050f0e0f00ff050fffff050fffff00ffffffffffffffffff
-- 075:000000e00d0d0fe00ee0f0e0f0e0f050f050f00ff050fffff00fffffffffffff
-- 076:00ff00ff050f050f050f0e0f0e0f0e0f0e0ff0e00e50f0d0f0e0f00df0d0f0dd
-- 077:f00ff00ff050f050f0e0f0e00e0ff0e00e0ff0e5d0d0f0e0d000000006778870
-- 078:ff0d00ddfff0dd0effff0deefffff000ffffffffffffffffffffffffffffffff
-- 079:d0ee50ffeee0ffffe50fffff00ffffffffffffffffffffffffffffffffffffff
-- 080:ffffffff000000ffe55eee0f000e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 081:ffffffffff000000f0ee55ee0000e00055e0e0ffeeeee0ff55eddd0f00000d0f
-- 082:f0e06779f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 083:97660d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 084:ffffffffff000ffff0ddd0ffff0e0000ff0e0555ff0eeeeef0ddd555f0e00000
-- 085:fffffffffff000ffff0ddd0f0000e0ff55e0e0ffeeeee0ff55eddd0f00000d0f
-- 086:f0e06677f0d00000ff0dddddfff0ddddffff0e00ffff0e00fffff0f0ffffffff
-- 087:99760d0f00000d0fddddd0ffdddd0fffd0e0ffffd0e0ffffd00fffff0fffffff
-- 088:0ddddddd0e5eeeee0dddddddf000ded5fff0d555fff05555ff0e5555ff0e5500
-- 089:ddddddd0eeeee5e0ddddddd05ddd000f55ed0fff55ee0fff55edd0ff00edd0ff
-- 090:ff0eee08ff0ddd00fff0ddddffff0dddfffff00dfffffff0ffffffffffffffff
-- 091:80ddd0ff00ddd0ffdddd0fffddd0ffffd00fffff0fffffffffffffffffffffff
-- 092:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5506
-- 093:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff60edd000
-- 094:eee00006000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 095:60000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 096:ffffff05ffffff05fff0ff05ff050055fff05555fff05555ff0e5500000e5509
-- 097:0fffffff0fffffff00ff0fff550050ff55ed0fff55ee0fff00edd0ff80edd000
-- 098:eee00008000ddd00fff0ddddfff0ddddff0e00ddfff0ff00fffffff0fffffff0
-- 099:80000eee00ddd000dddd0fffdddd0fffdd00e0ffe0ff0fffe0ffffffe0ffffff
-- 100:f00000ff0eeeee0f0ddde50f0dd5e5e00ddde5e00d0009e00d0000e00ddde5e0
-- 101:0ddde5e00ddde5e00ddde5e0088888e0077777e00ddde5e00ddde5e00ddde5e0
-- 102:0ddde5e0f00000e00ddde5e00ddde5e00dd5e5e00ddde50f0ddde50ff00000ff
-- 103:ffffffffffffffffff0ffffff0e00ffff0dee000f05dde55f0d55eddff0dded0
-- 104:fffffffffff00fffff0ed0fff0ed80ff00ed0fff5550ffffddd0ffff00d00fff
-- 105:fff00ed0ffff0eddffff0eddfff00ed0ff080ed0fff0ed0fffff00ffffffffff
-- 106:00dee0ffddddde0fddd55d0f000dd50ffff00d0ffffff0ffffffffffffffffff
-- 107:ffffffffffffffffffffffffffffffffffffffffffffff99fffff995fffff955
-- 108:ffffffffffffffffffffffffffffffffffffffff99ffffff599fffff5599ffff
-- 109:fffff955fffff955fffff999ffffff99ffffffffffffffffffffffffffffffff
-- 110:5599ffff5599ffff999fffffffffffffffffffffffffffffffffffffffffffff
-- 111:ffffffffffffffffffffff77fffff788ffff7889fff78899ff788995f7889955
-- 112:ffffffff7fffffff8777ffff88877fff99887fff999887ff5599887f5599887f
-- 113:f7889955ff788995fff78999ffff8888ffff7888fffff77fffffffffffffffff
-- 114:5599887f5999887f9998877f888877ff77ffffffffffffffffffffffffffffff
-- 115:ffffffffffffffffffff6f6ffff6f868ffff86fffff66fffff668ffff6f8ffff
-- 116:ffffffffffffffff6fffffff66f6ffff868f6fffff68f6fffff68fffffff66ff
-- 117:ff66fffffff86fffff6f8ffffff668f8ffff6686fffff6f6ffff6fffffffffff
-- 118:ffff8f6fffff66fffff68f6fff6866ff86866ffff6f6ffffff6fffffffffffff
-- 119:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0007f0ed0067f0ed0788
-- 120:ffffffff00000fff555550ffeeeeee0fdddddd0f7000dd0f7600dd0f8770dd0f
-- 121:f0ed0777f0ed0777f0ed0067f0ed0007f0edddddf0edddddff000000ffffffff
-- 122:7770dd0f7770dd0f7600dd0f7000dd0fdddddd0fdddddd0f000000ffffffffff
-- 123:fffffffffff00000ff055555f0eeeeeef0edddddf0ed0000f0ed0000f0ed0009
-- 124:ffffffff00000fff555550ffeeeeee0fdddddd0f0900dd0f9000dd0f0000dd0f
-- 125:f0ed0055f0ed0000f0ed0008f0ed0080f0edddddf0edddddff000000ffffffff
-- 126:5800dd0f8000dd0f0000dd0f0000dd0fdddddd0fdddddd0f000000ffffffffff
-- 127:ffffffffff000000f04444440333333303222222032000000320000003200099
-- 128:ffffffff000000ff4444440f3333333022222220000002200099022099000220
-- 129:032099550320009903200000032000000322222203222222f0000000ffffffff
-- 130:5555022099000220009902200000022022222220222222200000000fffffffff
-- 131:ffffffffff000000f04444440333333303222222032000000320000003207777
-- 132:ffffffff000000ff4444440f3333333022222220000002200000022077770220
-- 133:032055550320777703200000032000000322222203222222f0000000ffffffff
-- 134:5555922077770220000002200000022022222220222222200000000fffffffff
-- 135:ffffffffff000000f0775556f0775556f077eee6f077ddd6f0770000ff00ffff
-- 136:ffffffff000fffff55500fff555550ffeeeed80fddd000ff000fffffffffffff
-- 137:ffffffffff0000fff0eeed0ff0eeeee0f0eedd0ff0eedd0ff0eedd0ff0eedd0f
-- 138:ffffffffffffffffffffffffffffffffff0000fff0eeed0ff0eeeee0f0eedd0f
-- 139:fffffffffffffff0ffffff05fffff055ffff0555fff05555ff0e5555ff000000
-- 140:fffff00000000555555555555555555555555555555555555555555500000000
-- 141:f000000f055555500555555e0555555e055555ee50555eee505eeeee00eeeeee
-- 142:ffffffff0fffffffe0ff0000e0f08888ee080d88ee080d88ed080d88dd080d88
-- 143:f0eedd0ff0eedd0f0000dd0f888800ff8888870f888887708888877088887776
-- 144:f0eedd0ff0eedd0ff0eedd0ff0eedd0f00eedd00dddddddd5555555505555555
-- 145:ffffffffffffffffffffffffffffffff00000fffddddd0ff555d0fff5550ffff
-- 146:fffffffffffffffffffffffffffffffffffffffff000f00005ee055505ee0555
-- 147:ff069997ff066666ff000000ff0deeeefff0ddee000f00005550555055505550
-- 148:777666006666660000000000eeeeeeddedd00d0000555008555555e055555ee0
-- 149:00eeeeed00eeeedd0e0ddddddd0ddddd000dddd0888000008888888088888888
-- 150:dd0880d8dd0880d8d00880d7d08770d7077770d7777770d6000660d68880060d
-- 151:888777668777766677776666776666606666666066656505666600dd6660dddd
-- 152:055555550eeeeeee0eeeeeee0eeeeeee000000000dddddddd0ddd5ddd0dddddd
-- 153:5500ffffeeee0fffeeee0fffeeee0fff00dd0fffdddd0fffdddd0fffdddd0fff
-- 154:00ee055500ee0eee00ee0ddd05ee0ddd05ee0000f000ffffffffffffffffffff
-- 155:55505550eee0eee0ddd0eee0ddd0ddd000000000ffffff05ffffff00fffff0e5
-- 156:5555eeedeeeeeeddeeeeedd0ddddddd000ddd00655d000005d0000000d000000
-- 157:0888888807888888777778886677777766666777066666660006666600000066
-- 158:8888700d8888870d8888770d88877660777766607776660d66666600666660d0
-- 159:600000000dddddddddddddddd0000000dddddddddddd00dddddd00dddddddddd
-- 160:d0ddddddd0dddd5dd0ddddddd0ddddddd0ddddd500dd00dd00dd00dddd0ddddd
-- 161:dddd0fffdddd0fffdddd0fffdddd0fffdddd0fff00dd0fff00dd0fffdddd0fff
-- 162:fffff0eefffff0eefffff0eefffff0eefffff0deffffff00ffffff0dfffffff0
-- 163:0000000000000000000000000000000000000000e0000000de000000ddd00000
-- 164:00000000000000000000000000000000000000000000000d000000dd00000ddd
-- 165:06600dd0d000ddd0dd00dddddd00dddddd00dddd00ff0000d0ffffff0fffffff
-- 166:ddd77777ddd66666dddddddddddddddddddddddd00000000ffffffffffffffff
-- 167:7707777766066666dd0ddddddd0ddddddddddddd00000000ffffffffffffffff
-- 168:77dd0fff6600ffffddd0ffffdddd0fffdddd0fff0000ffffffffffffffffffff
-- 169:fffffffffffffffffffffffffffffffffffffff0fffffff0fffffff0ffffff0d
-- 170:fffff00fff000ee0f0e0eee00eeeeeeeeee00050ee005555ee055555ee0e555e
-- 171:00000000eee0eee0eee0eee0eeeeeeee00000005e0000555ed000555dd00e555
-- 172:00000000eee0eee0eee0eee0eeeeeeee50000000550000055ed00055eed00055
-- 173:000f000feee0eee0eee0eee0eeeeeeee55000000555e0000555ed00e5eedd00e
-- 174:000f000feee0eee0eee0eee0eeeeeeee005e00005555e0005555ed00555eed00
-- 175:000f0fffeee0e000eee0eee0eeeeeeee0005500e005555e005555ee00555eedd
-- 176:ffffffffffffffff0fffffffd0ffffffdd0fffffdd0fffffdd0fffffddd0ffff
-- 177:ffffff0dfffffff0fffffff0fffffff0ffffffffffffffffffffffffffffffff
-- 178:dd0eee00dd0ddddddd00ddddddd000d00dddddddf0d0ddd0ff000dd0fffff00f
-- 179:dd00dee0dd000dddd0000ddd0000000dddddddddddd0ddd0ddd0ddd0000f000f
-- 180:0dd000eeddd000dddd00000dd0000000ddddddddddd0ddd0ddd0ddd0000f000f
-- 181:00ddd00dddddd00ddddd0000dd000000ddddddddddd0ddd0ddd0ddd0000f000f
-- 182:ee00dd00dddddd00ddddd00000dd0000ddddddddddd0ddd0ddd0ddd0000f000f
-- 183:0ee00ddd0dddddd000ddddd0000dd00dddddddddddd0ddd0ddd0d000000f0fff
-- 184:ddd0ffffdd0fffffdd0fffffdd0fffffd0ffffff0fffffffffffffffffffffff
-- </SPRITES4>

-- <MAP4>
-- 000:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 001:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 002:506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 003:0000000070808090a0b080900000c0d000000000000000000000e0f000000000000070808090a0b080900000c0d00000000000000000000000000000e0f0708080907080809000000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 004:111111111111111111112111111111111111111111111111211111111111111111111111111111111111111111111111111111112111111111111111111111111111111111112111111111311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 005:000000004151516141515161000071810000000000000000000000000000000000004151516141515161000071810000000000000000000000000000000041515161415151610000000071013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 006:0000000091a1a1b191a1a1b10000c0d000000000000000000000000000000000000091a1a1b191a1a1b10000c0d00000000000000000000000000000000091a1a1b191a1a1b100000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 007:0000000070c1d1e1f18080900000c0d000000000000000000000000000000000000070808090708080900000c0d000000000000000000000000000000000708080907080809000000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 008:0000000041021222325151610000c0d000000000000000000000000000000000000041515161415151610000c0d000000000000000000000000000000000415151614151516100000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 009:0000000041425262725151610000c0d00000000000000000000000000000000000004151518292a251610000c0d0000000b2c2d200000000000000000000415151614151516100000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 010:0000000091e2f20313a1a1b10000718100000000000000000000000000000000000091a1a1233343a1b1000071810000000000000000000000000000000091a1a1b191a1a1b10000000071311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 011:0000000070808090708080900000c0d000000000000000000000000000000000000070808053636180900000c0b2c2d20000000000b2c2d2000000000000708080907080809000000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 012:0000000041515161415151610000c0d000000000000000000000000000000000000041738383838383839300c0d000000000000000000000000000000000415151614151516100000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 013:0000000041515161415151610000c0d0a3d2000000000000000000000000000000004101304030403040b300c0d000000000000000000000000000000000415151614151516100000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 014:838383838383838383838383838393d00000000073838383838383838383930000009131102010201020c300c0d000000000000000000000007383838383838393b191a1a1b100000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 015:3040304030403040304030403040b3d000000000d3403040304030403040b30000000001304030403040b300c0d0000000000000000000000001304030403040b3000000000000000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 016:1020102010201020102010201020c3d000000000e3201020102010201020c30000000031102010201020c300c0d0000000000000000000000031102010201020c3000000000000000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 017:3040304030403040304030403040b3d000000000d3403040304030403040b30000000001304030403040b300c0d0000000000000000000000001304030403040b3b2c2f3040000000000c0013040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 018:10201020102010201020102010201083838383831020102010201020102010838383832010201020102010838383838383838383838383838320102010201020c3000000000000000000c0311020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 019:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b3000000000000000000c0142434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 020:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c3907080809000b2c2f304d00000e0f0000000000000000070808090a0b0809000000000c0d00000000000000000000000000000c0d070804454708080900000e0f0000000000000708080907080445400000000c0d0111111111111111111116474111111111111111111116474111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 021:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b31111111111211111111111111111111111111121111111111111111111111111112111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111c0d0000000008494000000000000000000008494000000000000000000849400c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 022:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c36141515161000000007181000000000000000000000000415151614151516100000000718100000000000000000000000000007181415151614151516100000000000000000000415151614151516100000000718100000000a4b400000000000000000000a4b4000000000000000000a4b400718100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 023:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b3b191a1a1b100000000c0d000000000000000000000000091a1a1b191a1a1b100000000c0d00000000000000000000000000000c0d091a1a1b191a1a1b10000000000000000000091a1a1b191a1a1b100000000c0d0000000008494000000000000000000008494000000000000000000849400c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 024:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c3b2c2f3049000000000c0d000000000000000000000000070c1d1e1f180809000000000c0d00000000000000000000000000000c0d070808090708080900000000000000000000070c1d1e1f180809000000000c0d000000000a4b400000000000000000000a4b4000000000000000000a4b400c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 025:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b3614151516100000000c0d0000000000000000000000000410212223251516100000000c0d00000000000000000000000000000c0d0415151614151516100000000000000000000410212223251516100000000c0d0000000008494000000000000000000008494000000000000000000849400c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 026:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c3614151516100000000c0d0000000000000000000000000414252627251516100000000c0d00000000000000000000000000000c0d0415151614151516100000000000000000000414252627251516100000000c0d000000000a4b400000000000000000000a4b400000000000000c4d4e4f400c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 027:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b3b191a1a1b100b2c2f3048100000000000000000000000091e2f20313a1a1b1000000007181000000000000000000b2c2d20000718191a1a1b191a1a1b10000000073838383930091e2f20313a1a1b1000000007181000000b2c2f3040000000000000000008494000000000000000515253500718100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 028:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c3907080809000000000c0d000008292a200000000000000708080907080809000000000c0d00000000000000000000000000000c0d070808292a280809000000000e3201020c300708080907080809000000000c0d000000000a4b400000000000000000000a4b4000000000000004555657500c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 029:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b3614151516100000000c0d0000023334300000000000000415151614151516100000000c0d000000000a3f3c2d20000000000b204d0415123334351516173838383304030403083838393614151516100000000c0d0000000008494000000000000000000008494000000000000004555657500c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 030:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c3614151516100000000c0d0000053636100000000000000415151614151516100000000c0d00000000000000000000000000000c0d04151536361515161e32010201020102010201020c3614151516100000000c0d000000000a4b400000000000000000000a4b4000000000000004585957500c0d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 031:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030838383838383838383838383838383838383838383838383838383838383838383838383838393000000000000000000000000c0d07383838383838383304030403040304030403040308383838383838383838383838383838383838383838383838383838383838383838383838383838383838300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 032:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5000000000000000000000000c0d0e320102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 033:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b5000000000000000000000000c0d0d340304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 034:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 035:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 036:506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060506050605060102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 037:0000000070804454708080900000c0d0000000000000e0f00000000000000000000000000000a0b08090708080900000c0d000000000000000000000e0f0708080907080809000000000c0d0e0f0000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 038:111111111111111111112111111111111111111111111111211111111111111111111111111111111111111111111111111111112111111111111111111111111111111111112111111111111111111111111111211111111111e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 039:000000004151516141515161000071810000000000000000000000000000000000000000000041515161415151610000718100000000000000000000000041515161415151610000000071810000000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 040:0000000091a1a1b191a1a1b10000c0d00000000000000000000000000000000000000000000091a1a1b191a1a1b10000c0d000000000000000000000000091a1a1b191a1a1b100000000c0d00000000000000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 041:0000000070c1d1e1f18080900000c0d00000000000000000000000000000000000000000000070808090708080900000c0d0000000000000000000000000708080907080809000000000c0d00000000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 042:0000000041021222325151610000c0d00000000000000000000000000000000000000000000041515161415151610000c0d0000000000000000000000000415151614151516100000000c0d00000000000000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 043:0000000041425262725151610000c0d00000000000000000000000000000000000000000000041515161415151610000c0d0000000000000000000000000415151614151516100000000c0d00000000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 044:0000000091e2f20313a1a1b1000071810000000000000000000000000000000000000000000091a1a1b191a1a1b10000718100b2c2d2000000000000000091a1a1b191a1a1b10000000071810000000000000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 045:0000000070808090708080900000c0d00000000000000000000000008292a20000000000000070808090708080900000c0d0000000000000000000000000708080908292a29000000000c0d00000000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 046:0000000041515161415151610000c0d0000000007383838383930000233343000000000000004151516141515161a3f304d00000000000b2040000000000415151612333436100000000c0d00000000000000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 047:0000000041515161415151610000c0d000000000d340304030b500005363610000000000000041515161415151610000c0d0000000000000000000000000415151615363616100000000c0d00000000000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 048:8383838383838383838383838383838383838383102010201020838383838383930000000073838383838393a1b10000c0d000000000000000007383838383838383838383838383838383838383839300000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 049:3040304030403040304030403040304030403040304030403040304030403040b300000000013040304030b500000000c0d00000000000000000d34030403040304030403040304030403040304030b500000000000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 050:1020102010201020102010201020102010201020102010201020102010201020c300000000311020102010a500000000c0d00000000000000000e32010201020102010201020102010201020102010a500000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 051:3040304030403040304030403040304030403040304030403040304030403040b300000000013040304030b500000000c0d00000000000000000d34030403040304030403040304030403040304030b5a3f3c2d2000000000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 052:10201020102010201020102010201020102010201020102010201020102010201083838383201020102010208383838383838383838383838383102010201020102010201020102010201020102010a500000000000000000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 053:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b500000000000000000000a63424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424343040304030403034243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434243424342434
-- 054:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5000000000000a3f3c2d20000708044547080809000000000c0d000000000e0f0000000000000000000000000708044547080809000000000c0d000000000e0f00000000000007080809070804454000000000000c0d0e32010201020c3000000e0f00000000000000000000070808090708044540000000000000000c0d000001111647411111111111111111111647411111111111111111111647411111111
-- 055:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b51111111121111111111111111111111111112111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111d34030403040b311111111111111111111111111111111111111111111111111111111111111111100000000000084940000000000000000000084940000000000000000008494000000
-- 056:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a50000000000000000000000004151516141515161000000007181000000000000000000000000000000000000415151614151516100000000718100000000000000000000000041515161415151610000000000007181e32010201020c3000000000000000000000000000000415151614151516100000000000000007181000000000000a4b400000000000000000000a4b4000000000000000000a4b4000000
-- 057:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b500000000000000000000000091a1a1b191a1a1b100000000c0d000000000000000000000000000000000000091a1a1b191a1a1b100000000c0d000000000000000000000000091a1a1b191a1a1b1000000000000c0d0d34030403040b300000000000000000000000000000091a1a1b191a1a1b10000000000000000c0d000000000000084940000000000000000000084940000000000000000008494000000
-- 058:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5a3f3c2d2000000000000000070c1d1e1f180809000000000c0d0000000000000000000000000000000000000708080907080809000000000c0d00000000000000000000000007080809070808090000000000000c0d0b66050605060c600000000000000000000000000000070c1d1e1f18080900000000000000000c0d0000000000000a4b400000000000000000000a4b4000000000000000000a4b4000000
-- 059:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b5000000000000000000000000410212223251516100000000c0d0000000000000000000000000000000000000415151614151516100000000c0d00000000000000000000000004151516141515161000000000000c0d00000000000000000000000000000000000000000000041021222325151610000000000000000c0d000000000000084940000000000000000000084940000000000000000008494000000
-- 060:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5000000000000000000000000414252627251516100000000c0d0000000000000000000000000000000000000415151614151516100000000c0d00000000000000000000000004151516141515161000000000000c0d00000000000000000000000000000000000000000000041425262725151610000000000000000c0d0000000000000a4b400000000000000000000a4b4000000000000000000a4b4000000
-- 061:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b5000000000000a3f3c2d2000091e2f20313a1a1b100000000718100000000000000000000000073838393000091a1a1b191a1a1b1000000007181000000b2c2d200000000000091a1a1b191a1a1b100000000000071810000000000000000000000000000000000000000000091e2f20313a1a1b1000000000000000071810000000000b2c2f30400000000000000000084940000000000000000008494000000
-- 062:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5000000000000000000000000708080907080809000000000c0d0000000008292a20000000000e32010a50000708080907080809000000000c0d00000000000000000000000007080809070808090000000000000c0d0000000000000000000008292a200000000000000000070808090708080900000000000000000c0d0000000000000a4b400000000000000000000a4b4000000000000000000a4b4000000
-- 063:30403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030b5000000000000000000000000415151614151516100000000c0d0000000002333430073838383304030408383935151614151516100000000a3f304000000000000b2040000004151516141515161000000000000c0d00000000000000000000023334300000000000000000041515161415151610000000000000000c0d000000000000084940000000000000000000084940000000000000000008494000000
-- 064:10201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010a5000000000000000000000000415151614151516100000000c0d00000000053636100e3201020102010201020c35151614151516100000000c0d00000000000000000000000004151516141515161000000000000c0d00000000000000000000053636100000000000000000041515161415151610000000000000000c0d0000000000000a4b400000000000000000000a4b4000000000000000000a4b4000000
-- 065:3040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040838383838383838383838383838383838383838383839300c0d0007383838383838330403040304030403040308383838383838383930000c0d0000000000000000000007383838383838383838383838383838383838383838383838383838383838383839300000000738383838383838383838383838383838383838383838383838383838383838383838383838383838383838383838383838383838383
-- 066:102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020c300c0d0003110201020102010201020102010201020102010201020102010a50000c0d000000000000000000000e32010201020102010201020102010201020102010201020102010201020102010a500000000e32010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020102010201020
-- 067:304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040b300c0d0000130403040304030403040304030403040304030403040304030b50000c0d000000000000000000000d34030403040304030403040304030403040304030403040304030403040304030b500000000d34030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040304030403040
-- 102:c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5d5e5d5e5c5c5c5c5c5c5c5c5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:2636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e52636465626364656000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:66c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c576000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:263646562636465686968696263646562636465626364656263646568696869626364656263646562636465626364656869686962636465626364656000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:66c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c576000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:2636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e52636465626364656000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:66c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c576000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:263646562636465686968696263646562636465626364656263646568696869626364656263646562636465626364656869686962636465626364656000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:66c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c576000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616f5060616f5060616d5e5d5e5f5060616f5060616000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:2636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e526364656263646562636465626364656d5e5d5e52636465626364656000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:66c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c57666c5c57666c5c576d5e5d5e566c5c57666c5c576000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP4>

-- <FLAGS4>
-- 000:00101010101010000000000000000000100000100000000000000000000000000000000000000000000000202020000000000000000000101010201010101020201010100000000000000000000000000000000000000000000010100000000000000000000000000000101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </FLAGS4>

-- <SCREEN>
-- 000:000000000000989899989999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999
-- 001:0000000000098989898989800d8000000009998999999990000000000009999999999990000000000009999999999990000000000009999999999990000000000009999999999990000000000007999999999990000000000009999999997990000000000009999999999990000000000009999999999990
-- 002:000000000098989898999800d000000000999999998999000000000000999999999999000000d00000999999989999d00000000000999999999999000000000000999999999999000d0000000099999999999900000000000099999999999900000000000099999999999900000000000099999999999900
-- 003:00000000898979898989800d000000000999899989999000000000000999999999999d0000000000099999999999900000000000099999999999900000000000099999999999900000000000099999998999900000000000099999999999900000000d000999999999999000000000000999999999999000
-- 004:0000000098989998999800000000000099999999999900000000000099999999999700000000000099999999999900000000000099999999999900000000000099999999999900000000000099999797999900000000000099999999999900d000800000999999999999000000000000999999999999000d
-- 005:0000000989898989898000000000000998899999999000000d0000099999999999900000000000099999999999900000000000099997999999900000000000099999999999900000000000099999999999900000000000099799999999900000000000099999999999900000000000099999999999900000
-- 006:000000989898989998000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000d00000999999999999000000000000999999999999000000000000999999999999000000
-- 007:000008898989878980000000000009898999899980d000d00000089799999998900000d0d00009999999999990000000000009997999999990000000000009999999999990000000000009999999999990000000000009999999999990000000000009999999999990000000000009989999999990000000
-- 008:00809898989899980000000000089999999999990008d000000099799999999908000d000000999999999999000000000000999999999999000000000000999999999999000880000800999999999999d0000000000099999999999900000000000099999999999900000000000899999999999900000000
-- 009:00098989898989800000000000099989998999900008000000099999999999900000000000099999999999900000000800099999999999900000000000099999999999900000000000099999999999900000000d000999999999999000000000000999999998999000000000000999999999999000000000
-- 010:0098889898989800000000000099999999999900000000000d9999999999990d00000000009999999999990000000000009999999999990000000000089999999999990000000000009999999999990000000000009799999999990000000000009999999999990000000000009999999999990000000000
-- 011:000000000000000000000000000000000000000000000000000000000008000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000d000000000000000000000000000000000000000000000000000000000
-- 012:000000000000000000000000000000d0000000d000d0000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000d
-- 013:898000898989898989888989898999899999999999999999999999898999999999999999999999999999999999999999999999979999999999999999999999999999999999999999999979999999999999999999999999999999999999999999999999999999999999999999999999999999999999000999
-- 014:980eee089898989998999999999999999999999999999999999999999999999999999999989999999999999999999999999999999999999999999999999999899999999999999999998999999999999999999999999999999999799999999979998999999998999999999999999999999999999890eee099
-- 015:80eeede0898989898989898989898999899989999999999999999999999999999999999999999999999999999999997999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990eeede09
-- 016:90eedee0999899989999999999999999999999999997999999999999999999999999999999999999999999999999999999999799999999998999979999999999999999999999999999999999999999999979999999999999999999999999998999999999999999997999999999989999999999990eedee09
-- 017:80edeee0898989888989898999899989999999999999999999999999999999999999999999999999999999999999999999999899999999999999999999999999999999979999799999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990edeee09
-- 018:980eee089899989998998999999999979999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999800000000000000000000000000008000000000000000000000099998999999999999999999990eee099
-- 019:888000898989798987898989898989998999999999999999999999999999999999999999999999999999998799999999999999999999999999999999999999999999999999999999999999999889900000000000000000000000000d00000000000000000000000099999999999999999999999979000999
-- 020:9898989899989999999999999999999999999998999799999999999999999999999999999999999999979999999999998888999889988988999999999999999999999999999999999999999999999000d0000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 021:898989898989898989898989998999899999999999999999999999999999999999999999999999999999999999999999889999999988999999998999999999999999999999999999999998999999900000d00000000000000000000000000000000000000000000099999999999999999999999999999999
-- 022:989898989899989998999999999999999999999999999999999999989999999999999999999999999999999999999999898999989989999989899999998999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999799999999
-- 023:878989898989898989898989899989998999999999999999999999999999999999999999999999999999999999999999898899989999899999997999999999999999999999999999999999999999900000000000000000000000000000000000000000000008000099999999999999999999999899999999
-- 024:989898789998000000000000999000000999999080999000000000000999999999000000000000999999000000000999899000000999999999899999000000000999999999999999999999999999900000000000000000000000000000000d00000000000000000099999999999999999989999998999999
-- 025:898989898989000000000000998000000999999000999000000000000999999999000000000000999999000000000999988d00000999999899999999000000000999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 026:987898989879000000000008999000000999999000999000000000000999999999000000000000999999000000000999898000d00999899999999999000000000999999999999999999799999998900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 027:89898989800000000089898989900000099999900099900000099999908099900000000099999999900000099999900099900000097999999999900000099999900099999999999999999999999990000000000000000000000000000000d000000000000000000099999799999989999999999999999999
-- 028:9898999890000000009989999990000009999990009990000009999990009990000000009999999990000009999990008990000d0999999999999000000999999080999999999999999999999999900000008000000008000000000000000000000000000000000099999999999999999999999999999999
-- 029:8989898980000000008999899980000009999980009990000009799990009990000000009799999990000009999990009980000009999999999990000009999990009999999999999999999979999000000000000000000000000000000000000000d0000000000099999999999999999999999989999999
-- 030:989898989899d0000000d99999900000099999900099900000000000099999999900000000099999900000099999900099900000d999999999999000000999999000999999999999999999999999900000000000000000000000000000000000000080000000000099999988888988898999999999999999
-- 031:8989898989890800d0000989899000000997999000999000000000000999999999000000000999999000000999999000999000000999999999999000000999999000999999999999999999999999900000008000000000000000000000000000000000000000000099999998889898898999889999999999
-- 032:989899989999000000000999999000000999999000999000000000000999999999000000000999999000000999999000999000000999999999999000000999999000999999999999999999999999900000000000000000000000000000000000000000000000000099999999999989999988999999999999
-- 033:898989898989898000000000998000000999999000999000000999999000999999999000000000999000000999999000999000000999999999999000000999997000999999999999999999999999900000000000000000000000000000000000000000000000000099999998889899989999998999999799
-- 034:989898998899989000000000999000000999999000999000000999999000999999999000000000999000000999999000999000000999999999999000000999999000999999999999999999999999900000000000000000000000000000000000000000000000000099899989899999899999889989999799
-- 035:898989898989898000000000899000000999999000999000000999999000999999999000000000999000000997999000999000000999999999999000000999999000999999990000000000000000000000000d000000009999999999999999999999999999999999000000ddd00000000989999999989999
-- 036:98988998900000000000099999999900000d0009999990000000000009999990000000000009999999990000000009999990000000000000009999990000000009999999999900000000000000000000000000000000009999999999999999999999999999999999000000d0000000000999999999899999
-- 037:8989898980000000d0000989998999000000000999999000000000000999999000000000000999999999000000000999999000000000000000999999000000000999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 038:989898999800000000000999999999000000000999999000000000000999998000000000000999999999000000000999999000000000000000999999000000000999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 039:898989898989898989898998899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999899999999
-- 040:989899989999999999999999999799999999999999999999999999999999999999999999999999899999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 041:898989898989898989899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999979799999999990000000000000000000000000000000000999999999999999999999999989999999900000000008000000999999999999999
-- 042:989898999899989999999999999999999999999999999999999999999799999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 043:898989898989898989898999899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 044:989899989799999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000d00000000999999989999999999999999999999999900000000000000000999999999999999
-- 045:898989897989898989899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 046:989898999d000d0008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999990000000000000000000000000000000000999999999999999999999999999999999900000000d00000000999979799999999
-- 047:898989898000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 048:9898799899999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999997999999999999999999999999999999999900000000000000000000000000000000009999999999999999999999999999999999000000000d0000000999999999999999
-- 049:898889898989898089899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 050:989898999899990999999989979979999999999999999999979999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999999
-- 051:898989898989898989898999899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000999999999999999999999999999999999900000000000000000999999999999989
-- 052:987899989009900090909000909999900990009999099900900099009900990999900990009900900090099000900099099999999999999999999999999999999999999999999999999999999997900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 053:898989898080890980809089909999909090999990909099909990999099909099909090999099990990909909990990909999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999997
-- 054:989898999080990990909009909999909090099990009099900999099909909099900090099909990990009909990990909999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000d00999899999999799
-- 055:898889898080890980808099809989909090999990909099909999909990909099900990999990990990099909990990909999999999999999999999999999999999999999999999999999999979900000000000000000000000000000000000000000000000000000000800d00000000999999999998999
-- 056:99989998909090009909900090009990099000999090990090009009900999099990909000900999099090900099099909999999999999999999999999999999999999999999999999999999999990000000000000000000000000000000000000000000d000000000000000000000000999899979999999
-- 057:898989898989898999899989999999999999999999999999999989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000d00999999999999999
-- 058:989898989899999999999999999999999999999999999999999999999999999999999979999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999997999
-- 059:898989798989898989898999899989999999999999909999999999999999999999999999999999999999999999999999999999999909099999999999999999999999999999999999999999999999900000000000000000000000000000000000000008000000000000000000000000000899999979999999
-- 060:99989998999999999999999999979999999999999909999999999999999999999999999999999999999999999999999999999999909099999999999999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000000d000999999999999999
-- 061:898989898989898999899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000d000000000000d0000899999979999999
-- 062:979898999009900090099000990099099999900099099909909090009009990999009990009000999909900990009009990999009909990999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 063:898989898080808980808909809980909099900090909090909099099090909090999990999000999090909090999090909090999090909099999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 064:999899989009900990009909909090809999907090009090909099099090900099099990099090999090900990099000900090999000909099999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 065:898989898089808990099909909090909099909090909000909099099090909099909990999090999090909990999009909090999090909099999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 066:989898999099900090909000990099099997909090909900990090009090909090099990009090999909909990009090909099009090990999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 067:898989898989898989898999899989999999999999999999999999999999999999999999999999999999999999999999999999099999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000000000999999999999999
-- 068:98989998999999999999999997999999999999999999999999999999999999999999999999999999999999999999999999999099999999999999999999999999999999999999999999999999999990000000000000000000000000000000000000000000000d000000000000000000000999999999999999
-- 069:898889898989898989899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 070:989898979897999999999999999999899999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999998999999999
-- 071:898989898989898989898999899989999899999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999989999999900000000000000000999999997999999
-- 072:989899989999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999979999999999900000080000000000999999999999999
-- 073:898989888989898989899989999999999999999999999999999999999999999900000000009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900d00000000000000999998999999999
-- 074:989898999899999799999999999999999997999999999999999999999999999900000000009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999989900000000000800000999999999999999
-- 075:898989898989898989898999899989999999999999999999999999999999000033444455550000999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999979999999999999900000000000000000999999999999999
-- 076:989899989999999979979999999999999999999999999999999999999999000033444455550000999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999989
-- 077:898989898989898989899989999999999999999999999799999999999900223333444444555555009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999998999999
-- 078:989898999899989999999999998999999999999999999999999999999900223333444444555555009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999998900000000000800000999999999999999
-- 079:898989898989898989898999899989999999999999999999799999999900223333444444444444009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 080:989899989999999999998999999999999999999999999999999999999900223333444444444444009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 081:898989898989898989899989999999999999999999999999999999999900223333000000000000009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000d00000000999999999999999
-- 082:989898999899989999999999999999999999999999999999999999999900223333000000000000009999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999997999900d00000000000000999999999999999
-- 083:898989898889898989898999899989999999999999999999999999999900223300778888999955990099999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 084:989899989999999999999999799999999999999999999999999999999900223300778888999955990099999999999999999979999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 085:888989898989898989899988998999999999999999999999999999999900222233000000000000009999999999999999999999999979999999999998999999999999999999999999999999999999999999999999999999999999999999999999999999999999999900000000000000000999999999999999
-- 086:989898999899989999999999999999999999999999999999999999999900222233000000000000009999999999999999999999999979999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999997999999999999989
-- 087:898989898989878989898989899989999999999999999999999999999999002222333333444400999999999999999999999999999979999999999999999999997999999999999999999999999999900000000800000000000000000000000000000000000000000d99999999999999999999999999999997
-- 088:989899989899998999999999999999999999999999999999999999999999002222333333444400999999999999999999999999999979999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 089:898989898989898989899989998999999999999999999999999999999900000022222222220000009999999999999999999999999979999999999999999999999999999999999999999899999999900000000000000000000000000000000000000000000000000099999999999999999999998999997999
-- 090:989898989899989999899999999999999999998999999999999999999900000022222222220000009999999999999999999999799777779799999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999799999999999999
-- 091:898987898989898989798889899989998998999999999999999999990033444400223333333344330000999999999999999999977788877999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 092:989898989998999999999999999999999999999999999999999999990033444400223333333344330000999999999999999999977888887799999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000079999999999999999999989999999999
-- 093:898989898989898989899989998999999999999999999999999999003344445555002233444444443300000000000099999999778855588779999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999899999999999999999999999999
-- 094:989898989899989999999999999999998999999999999999999999003344445555002233444444443300000000000099999999788555558879999999999999999999999999989999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 095:8889898989898889898989898999879989999999999999999999990033334444330022334444334444334444445555000777777885555588777777999999999999999999999999999999999999999000d0000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 096:989898989998999999999999999999999999999999999999999999003333444433002233444433444433444444555500009999788555558879999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 097:898989898989898989898989998999989999999989999999999999002233333322000022223333330022222222220000009999778855588779999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999899999999999999999999
-- 098:989898989899989998999999999999999999999999999999999999002233333322000022223333330022222222220000009799977888887799999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 099:88898989798989898989898989998999899999999999999999999999002222220000778888003300003333000000999999999977778887779999999999799999999999999999999999999999999990000000000000000000000000000000000000d000000000000099999999999999999999999999999999
-- 100:989898989998999999999999999999999999999999998999999999990022222200007788880033000033330000009999999999999777779999999999999999999999999999999999999999999899900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 101:898989898989898989898989998999899999999999999999999999999900000000222222223333220000000000999999999999999997999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999999999999
-- 102:989898989899989998999999999999999999999999999999999999999900000000222222223333220000000000999999999999999997999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000099999999999999999999999799999998
-- 103:888989898989898989898889898989998999899999999999999999999999003300334433330099999999999999999999999899999997999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
-- 104:989898988998999899999999999999999999999999999999999999999999003300334433330099999999999999999999999999999997999999999999999999999999999999999999999999889999888888999899999999999999999999999999998999999999999999999999999999998999999999999999
-- 105:898989898989898989898989998999899999999999999999999999999999003300333333330099999999999999999999999999999997999999999999999999999999999999999999999999889898998998989999999998999999999999999999999999999999979999999999999999999999999999999999
-- 106:989898989898889998999999999999999999999999999999999999999999003300333333330099999999999999999999999999999999999999999999999999999999999999999999999999988999989998999988999999999999999999999999999999999999999999999999999999999999999999989999
-- 107:888989898989898989898989898989998999899999999999999999999999003333003344440099999999999999999999999999999999999999999997999999999999999999999999999999999999899789999999999999999999999999999998999999999999999999999999999989997999999999999999
-- 108:989898989998999899999999899999999999999999999999999999999999003333003344440099999999999999999999999999999999999999999999999999999989799999999999999999988999999999999999999999999999999999999999899999999999999999999999999999999899999999998999
-- 109:898989898989898989898989898999899999999999999999999999999900333333004444332200999999999999999999999999999999999999999999999999999999999999999999999999989999999999999999999998999999999999999999999997999999999999999999999899999998999999999999
-- 110:989898989898989998999899989999999999999999999999999999999900333333004444332200999999999999999999999999999999999999998999999999999999999999799999997999998989988999999999999999999999999999999999999999999999999999999999999999999999999999999999
-- 111:888988898988898989898989898989898999899999979989999999999900333322003344332200999999999999999999999999999999799999999999999999999999999999999999999999989999988999999999999999999999999999999999999999999999999999999999999999999999999999999999
-- 112:989898989898999899999999999999999999999999999999999999999900333322003344332200999999999999999999999999999999999999799999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999979999999
-- 113:898889898989898989898989898999899989999999999999999999999900333322003344332200999999999999999999999999999999999999979999999999999999998999999999999999989999999999998999997999999999999999999989999999999999999999999999999999999899999999999999
-- 114:989898989898987998999899999999999999999999999999999999999900333322003344332200999999999998999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999799999999999999999999999999999999999999
-- 115:888988898989898989898989898989898999899989999999999999999900222222223355555500999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999997999
-- 116:989000989898999899989999999999979999999999999999999999999900222222223355555500999999999999999999999999999999999999997999999999999999999799999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999000999
-- 117:890eee098089098089098989898989899989999999999999999997999900222222223333333300999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999997999999999999999999999999999999999999999989999999990eee099
-- 118:90eeede0989898989888888989898998898998979999999999999999990022222222333333330099999999999999999999999999999999899999999999999999999979999999999999999999999999999999999999999999999999999999999999999999999999999799999999999999999999990eeede09
-- 119:80eedee0888989898988888989898989898989998999999999999797970022222200003322009797979797979797979797979797979787979797979797979797999999999999999999999999999999999999999999999999999999999999999999999999999999999997999999999999999999990eedee09
-- 120:90edeee0989898989988889979998998989999999999989999997979790022222200003322007979797979797978797979797979797979797979797979797979799989999999799998999999999999999999999999999999999999999999999998999999999999999999999999999999999999990edeee09
-- 121:890eee098989898989898989898989899989998999999999999997979797979797979797979797979797979797979797979797979797979797979797979797979999999999999999999999999999999999999999999999999999999999999999999999999999799999999999999999999999999990eee099
-- 122:00d000000000000000d000000000000d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000
-- 123:0000000000000000000d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d000000000800000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000d000000000000000
-- 124:989897989898989899989898999999999999999899999999999999999999999999999999999999899999999999999999999999999999999999999899999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999998998999999999999999999999999
-- 125:000000088989898989800000d000d0098989998999800000000000099999999999900000000000089999999999900000000000099999999999900000000000099999999999900000000000099999999999900000000000079999999999900000000000099999999999900000000000099999999999900000
-- 126:000000989898989898000000000d0099999999999900000000000099999999999900000000000099999999999900000000000099999999999900000000000099999899999900000000000099999999999900000000000098999999999900000000000099999999999900000d000080999999999999000000
-- 127:00d008898889898980000000000009898989898980000000000009999999999990000000000009999999989990000000000009999999999970000000000009999999999990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 128:0000989898989898000d0000000d99998999999900000000000099999999999900000000000099999999999900000000000099799999999900000000000099999999999900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 129:000889888789897000000000008989898989998000000000000999999999999000000000000999999999999000000000000999999999999000000000000999999999999000000000990990009909900099000900000000009900000000000000000000000009900000000000900900000000000000000000
-- 130:009898989898980000000000009998999999990000000000009999999999990000000000009999999999990000000000009999999999990000000000009999999999990000000009090009090900090900000990090900090000900990099909900099099009090909009009990990009909090099000000
-- 131:088888888889800000000000098989898989800000000000079999999999900000000000099999999999900080000000099999999999900000000000899999999999900000000009990090090900900999000909090900090909090909009900990909009909900990090900900909090909900990000000
-- 132:9898989898980000000000009998999999990000000000009999999999990000000000009999999799990000d0000000999999999999000000000000999999999999000000000009000900090909000909000909009900090909090909090009090999090909090900090900900909099009000009000000
-- 133:8888898879800000000000898989898989800000000000099999999999900000000000099999999999900000d000000999999999999000000000000989999999999000d000000000990999099009990999000990000900009900900909099909990009099909900900009000090909009909000990000000
-- 134:889898989800000000000098989998999800008000000099999899999900000000000099999999999900000000000099999999999900000080000099999999999980000000000000000000000000000000000000009000000000000000000000000090000000000000000000000000000000000000000000
-- 135:888888888000000000000989898989898000000000000999899989999000000000008999999999999000000000000999999999999000008000000999999999999000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </SCREEN>

-- <PALETTE>
-- 000:0000000a141c20305c3c68b07cb8e8f4f4f4581020b83028f07830f8d870103830286c5c78b09c30303c7c7c84ff00ff
-- </PALETTE>

