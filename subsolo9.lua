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
boss={64,{393,40,0,394,48,0,395,8,8,396,16,8,397,24,8,398,32,8,399,40,8,400,48,8,401,56,8,402,0,16,403,8,16,404,16,16,405,24,16,406,32,16,407,40,16,408,48,16,409,56,16,410,0,24,411,8,24,412,16,24,413,24,24,414,32,24,415,40,24,416,48,24,417,56,24,418,8,32,419,16,32,420,24,32,421,32,32,422,40,32,423,48,32,424,56,32,425,0,40,426,8,40,427,16,40,428,24,40,429,32,40,430,40,40,431,48,40,432,56,40,433,0,48,434,8,48,435,16,48,436,24,48,437,32,48,438,40,48,439,48,48,440,56,48,}},
}
LV={
{wind={},rides={},w=200,y0=0,f0=0,name="DRENAGEM",cps={{3,14},{62,14},{109,31},{134,31},{164,14},},pits={{129,132,260},{176,185,132},},water={{42,99,238},},zones={{150,161},{100,107},},e={
{"lamp",14,3,0},{"lamp",30,3,0},{"lamp",36,3,0},{"lamp",56,3,0},{"lamp",56,20,0},{"lamp",66,3,0},{"lamp",66,20,0},{"lamp",80,3,0},{"lamp",80,20,0},{"lamp",94,3,0},{"lamp",94,20,0},{"lamp",112,20,0},{"lamp",126,20,0},{"lamp",134,20,0},{"lamp",154,3,0},{"lamp",166,3,0},{"lamp",180,3,0},{"lamp",192,3,0},{"crawler",29,14,0},{"drone",56,6,0},{"i_hp",72,8,0},{"turret",77,3,0},{"sent",80,14,0},{"crawler",94,14,0},{"i_hp",43,31,0},{"sent",68,28,0},{"drone",74,23,0},{"i_w2",79,29,0},{"crawler",90,31,0},{"jet",114,31,0},{"jet",118,31,70},{"sent",125,31,0},{"crawler",136,31,0},{"crawler",145,31,0},{"drone",157,9,0},{"sent",171,14,0},{"drone",181,5,0},{"i_hp",187,14,0},{"sent",192,14,0},{"door",195,14,0},}},
{wind={},rides={},w=220,y0=34,f0=60,name="FUNDI}C~AO",cps={{3,31},{64,31},{87,14},{133,14},{165,31},{188,31},},pits={{54,57,260},{168,185,260},},water={},zones={{66,84},{151,162},},e={
{"lamp",10,20,0},{"lamp",32,20,0},{"lamp",47,20,0},{"lamp",62,20,0},{"lamp",90,3,0},{"lamp",106,3,0},{"lamp",106,20,0},{"lamp",120,3,0},{"lamp",120,20,0},{"lamp",138,3,0},{"lamp",148,3,0},{"lamp",166,20,0},{"lamp",176,20,0},{"lamp",186,20,0},{"lamp",206,20,0},{"lamp",216,20,0},{"crawler",24,31,0},{"crawler",29,31,0},{"press",36,20,0},{"press",43,20,50},{"press",50,20,100},{"sent",62,31,0},{"jet",71,22,0},{"turret",81,3,0},{"press",97,3,0},{"sent",108,14,0},{"drone",119,6,0},{"crawler",121,14,0},{"i_hp",90,14,0},{"i_w3",102,31,0},{"crawler",110,31,0},{"crawler",118,31,0},{"i_en",122,31,0},{"sent",141,14,0},{"press",146,3,0},{"jet",154,24,40},{"drone",178,23,0},{"i_hp",187,31,0},{"turret",196,25,0},{"crawler",197,31,0},{"sent",208,31,0},{"door",213,31,0},}},
{nt=173,zn=13529,z="o?e3g^2FUZ7]:F^lWK9han]?Z:2[N9j2P:4=j?5U_o2gk2F:82AmjlWfeWo6lInn9p6lIc7p=pfm3dYQVpnh2D8Keh6bWRjc3p3ST8RY4C8B]GXZ[`RX2jm=Lm;Re@c=k@Coi_bpRWnbSlS7l7?_34eUZe8L?jmAX5][TS5cNAQi^@bD:]0]>4So5kWb0lK<Eg=L8Om@kYQ0>4_W<`g@4Co`9W;9`LDO70JbFPFp]dp?02AO0SIc_0Q8n;lL8pT@_2b3Rk6_WLO9TC]=IKoo?W>Qp?7p65mWTSI<@gS84Q0AX9_@>8l7`BSdQj96OYQi0EG72pO>L7AD]_?RCTOc`RALbLKiVhRjWRiX@O3h3ajo1@[l3^OplCEYZ?cDVo?Z@mHoiQbD4W35bf@OWechpCk?b5R5dI31<[pM`An9WP`OdVXa?Q2eOb6;HIaLJ0`5g33f735@T=jT2f3`0=odLoS8c_U7m2g9GV>lgJo6^pRZH^?=a;[biCd1[NOkK:@0ihY?WkOTWD@YghX?Se`mlcWifFPm`HOX@o1jO8j`QaRQD8]I`5QQBHpKXob1DKlh:pnYFYkS7Xj7?@Q?52K:V^ObPJKc7?aX?Nc7O:Nnb3TjSGOm8p6I77c?NDOY<NDOi1f;]PeGe<>8n9PQ3]Q2XiS7Tmb3JN@TnSWmbC_i15OLPU?m17OSnR7b7?pS7d7?chZ5lRmPfo9R?b0W;EGg;m?b3^pk1P[Z30Gh72[S6Fp74E7S4LNc0ZL7eMBil7@:d]G_R38k028c124pYTB0dL8j6LZ`?bQiOoAVB8l57R7@560<Uj@iDJ1CbQo6LZ`?Y8N5e0hVaj00@p1AfQ81^Wi0:Nn;LoQ2PFgf6<60JMXJOZ:5RYhfT38:9OFBO4@9C4nYTULFJHMXkF2?^=j4@MJ_8PTdVlC6pFHOJ4O6VlLOBdj2R7j_oXKPigeYYBCnZULR^gWX3R88<8PZD4;3HMM9i8TSHdb]AVKLp8hSfYQhD:>VQoR>6Bao_@f_]S^MjFdVRBO_mYabhB2IpFK@G8i1:C@3<gA`IXoeC6Z;7hVSlp4kQD?l?U]ERZWoea9l4@OWW2;<F2@:_]VpWmbQ7llJcXG;>mQof>C8FX52=RV2Q?4bp28n][mdnPiCLX^<eG>LDZgdCMXWM8J@aWPOZC7dIB>McbM1Ganp45eooL8lT;@0^SAUOXk7QoILD]WfTMJnl^mfXe]dfPU38Rl4NPa;pV1Wi05cNM7XA0gUgGmPp;L@@288l0Rjf^?eidQed2RoTZ?>Hb=I3?iNnjLi3hjC_ja3_hb;n_YI41PV3U?m1co^W6jU3Ra<H=9Y[A0:gPk382R0J<=Dg@4Hh4N@jd1Nm1105V;j@mS6RGOS0bT0go66?5R7>O>@@:;np=54@UVe`Kfjao3KP4dVdm63XT`544:26]4RWP=OJIASjdAm0^Ao=g[boGZIeip80oReiOF<CQ0J5j@H1AMFA=>VM_4ZPn;7ij5>XWa26Ji18Q]@LhoDKZgHoi04bgioK7NWMcAZOcdn960QPP8:0QP;8EHOJQRid8S2p4B71e`al@fTCb_oeeKVWLJZM`?;;B0pijiVH@_QM042MN4_WAL72h30kdQCY^TJX1FUe018aUmFNHR4iHH4P1>Q05aP]^36Q72388Q2BP5aP6BM8Qpb?iP76Rp@9?mY3>a3pSO@2CP2Ea2ELiC7LP9o7pXbL=`2BaL_06c8eaLIHGJH3LX3N4JH_<gi3P84RHT@3dQTD70A9Q7VS9bi8maLbi8TbL>1:@A:08eaLjHGK@U@46OP8H_gAHRj2OHmAQM3IXNM8TbLY>2o15pQ@66O@?V;7l6i?V3911aiIBPbPm;aOXNF1;JY6`3C<G:V8DbLYHR@5dUR92EXNYa83AXNQ?V[b_1nH>043V;H76?Gm2HZbl@7ZG0A0]j2V1kM1=0K_6l6DPjiRH8SH2KPEO7L@HPjRhAHPjRhAi2emdL4_0K_a6dfQa6dfQa3d5`S@36Oa?V[b_1FPjJ0=e=aR:D1gL5P6k@7HfG0JX3MPE`Ic1Fn3>VN47ikBb_X956[JB4m=<0kM]956[KB4m=<1FnajGRSXQbKVHPb:WD7A3S7=UoL<GZSXQbCWBO>V;fAe@n]CLH_<]Km@n2G<Gm0O?fT88DPbO8876O_S6TO?aCRP]Ki0>OnL9A@Fe1Q2ikXdU<17K7Q2imAC_SS^S@1LM]9hbbgAePd??T;87d5c>R7LojHp41Q4V;7lW88LbLX980dbVHbLLP?o9g1PR3@5@Sj2QQLR3@5@Sj2QQJR3i6fH_@HiVH0BjYH_i7a19Y>:P1LXQjHBZS2H07JH_X0mX6cH_6i65NH_Xa_Q6V;:]KXSjgA@1<N_8825>H_XLDQa4dU3452CXNjQa4dU72C<G72K<GN84Qb7eSjR2lJU1IGHSj2GXNj>o7gH_a6LM9Q@4LMQ?V;:@m4JH_X0bCa<V;@BHm;<>P=GPQ@nJaj7m3__090W`E<4R2A<GH3S?P<Qk5oH_0o0Xj`S@4Lo1[0n_POPV`H8C]3m47`270Io7R7dAQ@gASj2K7Q3P<p3bQM370Io7eC;8T14bCWX15OHi0=^P@6a87Kc44c0Vj;09oI324BH_VXQ9P<pL7Q9P<pL7Q8PE`L4O@80di@B@00diHB@0PppX0`BX1in;:a[4X003jd0mo5a=0Jo2obL=Pd>05g0NpZQL2K<W0D4SLD0G2ip?78SIU2@RGa=0MlJ0p9Q>0Ej2C0pp89fAH2ipW91T10plPTTXeQ@66`UaTVe4W2I<WW0UX45Y2I0:dK:DYZ31[0][SE_REb5N7D:0F_2Fb5NW9@FecFiBGm:61o2H2SH63I:SIj2L6eT6f]6ge6hm6iB58>RA>dQ>fb>h1?jU:PNg3OkSOo3P24F4]g=2dPa2Q:TQ>4RBTRF4SIH>=cA?2BABBCRBRYcDD8;M9bPY<YY=A6>fI>_TWo4F0UH2UX65SAP;AZBIZCQZDYJ:V;;m>5Y6?gfZb7aJmQ@P81i5@K2a7Qg0",wind={{12,26,3,13,-55,0},{32,35,6,13,0,34},{56,67,8,17,0,34},{84,93,12,28,0,11},{101,116,20,33,60,0},{124,140,20,33,-50,0},{152,155,19,30,0,34},{160,163,7,21,0,34},{172,185,10,17,0,34},},rides={},w=200,y0=0,f0=0,name="VENTILA}C~AO",cps={{3,14},{49,14},{70,14},{96,31},{118,31},{144,31},{166,14},},pits={{56,67,132},{106,113,260},{130,132,260},{172,185,132},},water={},zones={{84,93},{152,163},},e={
{"lamp",8,3,0},{"lamp",28,3,0},{"lamp",40,3,0},{"lamp",52,3,0},{"lamp",72,3,0},{"lamp",72,20,0},{"lamp",80,3,0},{"lamp",80,20,0},{"lamp",98,20,0},{"lamp",118,20,0},{"lamp",122,20,0},{"lamp",146,20,0},{"lamp",166,3,0},{"lamp",190,3,0},{"fan",20,9,22},{"fan",50,9,20},{"fan",88,10,26},{"fan",109,26,22},{"fan",136,26,22},{"fan",157,15,26},{"crawler",17,14,0},{"sent",28,14,0},{"crawler",43,8,0},{"mine",50,6,0},{"mine",63,5,0},{"sent",79,14,0},{"i_hp",76,8,0},{"turret",86,3,0},{"i_en",74,26,0},{"crawler",79,26,0},{"crawler",99,31,0},{"mine",116,25,0},{"sent",121,31,0},{"turret",127,20,0},{"sent",138,31,0},{"i_hp",145,31,0},{"crawler",149,31,0},{"mine",157,16,0},{"mine",161,9,0},{"mine",176,7,0},{"mine",184,8,0},{"i_en",168,14,0},{"sent",191,14,0},{"door",195,14,0},}},
{nt=137,zn=11525,z="o?e3g^2FUZ7]:FpTmX000PEYQ84QEYK[;<feWEM8JcO8:MQc54Y7JL1XfS29W[[jgWKO_nYn:R:L=;epV=jkRC;VC3^ooK1:T=c9Gm8piA=Ed2ES2jW2fAQM:D:DX[@E3UCfM8Nc7k@i;mFbkXSb[:>8mEMQ;1X5R7X5R`fF7:WmJ`5ElKo9N`b[9Ncn^dM]i?@5lWO1dWiICCGp7M886<mQ:lCe7XC8miOa?]piI?V?PfoePE[nFP]UZn9WLYXO:D4G0G]bW31bWiICCGaFD6]DXNeO<KiLRGOm@iS7n7?j;Y2X]8PWN=T>b[?Bk7:PP?NcWP1:pb0VVpO04Ro06dTM12AkGgj@o9792Rk6_WL<ODPR9jH63Tn82A8@4JR;41Xk40=>7Z7Pdn3PFh70@70YZD550Y<UILPU?7ibT3jALRmCoE<R;VlmT6A2p;5b72PX?Nap7oPl`@jLX@jJXf>ZF2PHDnWX0hO82Ll3Z0[?@3Gc32k>J<L?j@n5J1<^B>F8lUdoiAnb3Fpi1SOmXoQFM8L?I8NK8RjahTdUTGi2TiQ84000QH<^?h_F^a2XaO0]5k7]H=3<OOo5nQ_fb2OX;@pHQpe^mPQBG:XoS3emohW3lida>RSob3U?mn7O8T0Bo2^o5DciOn9NadhXp<Pf3UKPlEQ^1JQ^pLldRo<M[ODWR5A24pS5DnchpS[p4_PV?mn7O8NabW3Nh2BFm`o42PU?N@ppI4ALPe?J@l3PEp9>P0?N;T=N`n34C1mFP1]pn9GGmJRhKm0:iS7@0?`Df1_G1NGH8>D2j84[C1Z@>N3RLiFM>4WNN[pQcaOO[p?opD[CEYTGhYiW1KFmP_p@Dk1^p;cUENgkRCO33ZfU8>UoH>=Ph29PQB?6:0n]9W4XNQ54VoWOS7@>Om0ZI:T_ZKeN>ZOTOMP@Mo2l2j3lFC[?:T`_;DZ``mZfUd`a3ZWE`0D[>Vi3=4b7kJh?pd?jamcoHnCii^H35alBo0RAoCWEhp?D>jUc?;eho4>NC0CCQW0NQm3[d@]Z3RZSA2>?IP]lP_C2Op<i3cNj:>PX38P878@mWB:1<dQTKaYoo47RpjW1YNg;>4?P:<0H:dQaYe2VR3n=iDOOBAm:X1INiL6T4O@DM8B@lIaPNX1oBQh9G?E[a?1DpBCD0Z027c7[p3Aj?N`l8Xje]pG=:6FUOY]?HhOaDXIOCRVbP8:g7mlGXU`a2l]hmC@Xoap4eSj3_HO36]Z1Ri?l<VCaPoPfCiQj3LUp35m@`k@F>Zaj@?]nmFo?o@<N3OVB03P05aPm^38P0N0QNV;i`4XP5aP6Rb15T07m08RdbkdHS8819<AO:g0PlIRAQ:HAD]b5a06cX?5K0an<7ea6iiT>m07cHC_SiIC7cH3?mQ?0BO:g8Tl299@4KHTTG8Pj@cMTT4DR:HBc;:<WCPRDR7dfQXaLDb:H9eaLJ95db5`iS<gem`I3H8b1be]Q<b1^YICCSV=V167@30R7JCdVgAd6fe>caL]Y2_YCI]YA<=KPS?>8W<g@W:HW>53g5?k9B]K:`iSONh]1@9>V=2R@0a@8:B<WRHelV=>:U=@BB0PBF:Q=bSMdiE]@ncM4>aiS5ZGH2S`feW@36?VR1DmQ6<N=53Xi3?X`jH_26Oi1NVDNEai3Aade>V55K2AadeHVIAbVa0d5R@K>4Z@KRW=b3:N>jYX7Q0Xi3QA8PjRN4B01gX7=D`P0][V2K]KX3Ti?4?Xi3CXNj>2IXNn9a1<GH2ogL7Q9iKdbLQ9iKpW52CahVl8>P0KX1:o@18a6=Xi3KP0K1LZ3MP0K1LZ3AHmI>:PCM@<aX^D6_ai7<MPZD6VPW9?4VP[;oa]b3Q0iIRfQX85021ad4[3CQZ?Q<VK7ZkCTH>F=8p2Kge0`p@P=3oKG5;@o94Hd@9PE4naR=5i`S28Ap><HC804H3K]K72BQb7o]9eQk=K23XN1BQjR7m^Q1KR7m^Q1KR7m^Q2KR7m^Q7gM@M5VHhi12]b6T5^o4?@P=NajlYX12]jQa5@0hPUdFUc@7a8GY<m1<c5o0Sgi1Bm1p0`p@3XjSYP00=^J:@10=^H8>0=^Q?af9T04a5?af946b2LMe1_ef]:kA]0GW2Q5g0BHl@X38Q=4IC>afY3Q0KR5ika:Nj[070]b42SHQo6J]AC1G@K:g4k@K2?g4gH_iPoc7pm>]bL:RA`3K<G2K2IX=5K2JPg4m3f;i76pW@4kKi3fCC1R0f;78a6_P`=38a6_P`^02]1Z1^YD6_]93a:KicVBFXdV@0a:KHdV6a:KHdV6il5g]I7Z:PcIC0o8KJ0[]11PdhCQ3K2M@mT1HU=e12]Uc0M0Z=1D4al`1R5Q>al`0R5Q>@`[0R5Q7K2D4@0Gm0_O3M0SL14=al7H2SH72I<Wb@VcD6d2IXN>3JBCJD;TQkI=]Y^31N1^QKNSKI1a9_]7j<7jc2XCMI?gj>gU5PWmBS;PNg3Ok[5a?pj?c1aFP09X1AH;@Q<TQ>4R7SW81Um:XD@0o8g=0O4l6`0",wind={},rides={50,120,},w=176,y0=0,f0=0,name="ELEVADOR",cps={{3,14},{46,14},{82,14},{116,14},{152,14},},pits={{91,94,132},{50,79,138,1},{120,149,138,1},},water={},zones={},e={
{"lamp",9,3,0},{"lamp",20,3,0},{"lamp",32,3,0},{"lamp",42,3,0},{"lamp",84,3,0},{"lamp",98,3,0},{"lamp",112,3,0},{"lamp",154,3,0},{"lamp",168,3,0},{"crawler",12,14,0},{"sent",19,14,0},{"crawler",29,14,0},{"i_en",24,10,0},{"guard",37,14,0},{"i_hp",44,14,0},{"drone",95,6,0},{"guard",101,14,0},{"sent",105,12,0},{"turret",110,3,0},{"i_hp",116,14,0},{"i_en",153,14,0},{"crawler",160,14,0},{"sent",165,14,0},{"door",170,14,0},}},
{wind={},rides={},w=182,y0=68,f0=120,name="N{UCLEO",cps={{3,14},{36,12},{58,14},{76,31},{120,31},{147,31},},pits={{15,19,132},{31,34,132},{43,56,132},{104,117,260},},water={},zones={{65,74},},e={
{"lamp",8,3,0},{"lamp",26,3,0},{"lamp",38,3,0},{"lamp",60,3,0},{"lamp",78,20,0},{"lamp",92,20,0},{"lamp",120,20,0},{"lamp",128,20,0},{"lamp",142,20,0},{"lamp",160,20,0},{"lamp",172,20,0},{"arc",11,3,0},{"arc",24,3,60},{"stalk",28,3,0},{"sent",40,12,0},{"drone",50,5,0},{"turret",61,3,0},{"i_hp",59,14,0},{"press",82,20,0},{"stalk",89,20,0},{"arc",94,20,0},{"sent",99,31,0},{"drone",111,22,0},{"i_hp",119,31,0},{"arc",123,20,40},{"stalk",132,20,0},{"turret",139,20,0},{"sent",143,31,0},{"i_hp",148,31,0},{"i_en",150,31,0},{"boss",172,31,0},}},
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
 chefe=84,     -- vida do chefe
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

---------------------------------------------------------------- MAPAS COMPRIMIDOS
-- os setores 3 e 4 trazem blocos e mapa proprios dentro do codigo; os outros usam o mapa do cartucho
function unz(l)
 local s,p,b,k,o,n=l.z,1,0,0,{},0
 local function g(c) while k<c do local v=s:byte(p) or 48 p=p+1 if v>92 then v=v-1 end b=b|(v-48)<<k k=k+6 end local r=b&((1<<c)-1) b=b>>c k=k-c return r end
 local function e() local c=0 while g(1)==0 do c=c+1 end return (1<<c)|g(c) end
 while n<l.zn do
  if g(1)==0 then o[n]=g(8) n=n+1 else local c=e()+1 local h=e()-1 local d=(h<<4|g(4))+1 for i=1,c do o[n]=o[n-d] n=n+1 end end
 end
 n=l.nt*32 for i=0,n-1 do poke(0x4000+i,o[i]) end
 for i=0,l.nt-1 do for j=0,2 do fset(i,j,o[n+i]>>j&1==1) end end n=n+l.nt
 for x=0,l.w-1 do for y=0,33 do mset(x,y,o[n]) n=n+1 end end
 for x=0,59 do for y=0,16 do mset(x,102+y,o[n]) n=n+1 end end
end
function maps(n) sync(69,0,false) if LV[n].z then unz(LV[n]) end end

---------------------------------------------------------------- JOGO
WNAME={"PULSO","DISPERSOR","PERFURANTE"}
function newgame() lives=3 score=0 WP=1 HV={true,false,false} EN=0 loadlv(1) end
function loadlv(n) LN=n L=LV[n] PN=n maps(n) CP=1 BOSSD=false spawn() mode="card" MT=0 FD=4 FT=0 end
function spawn()
 ES={} SH={} EB={} PT={} BM={} BOSS=nil ARENA=false
 setrides() for _,e in ipairs(L.e) do add(e[1],e[2]*8,e[3]*8,e[4]) end
 local x=L.cps[CP][1]*8 local y=L.cps[CP][2]*8-22
 P={sx=x,sy=y,x=x,y=y,w=10,h=22,vx=0,vy=0,f=0,hp=8,inv=60,cd=0,an=0,gr=false,co=0,jb=0,fl=0}
 CX=max(0,min(L.w*8-240,P.x-90)) CY=camy() SHK=0 FC=60
end

SZ={crawler={14,14,2},drone={14,12,2},sent={12,22,3},turret={14,13,3},stalk={12,12,3},mine={12,12,2},guard={12,22,4},miss={12,6,1},boss={44,48,84}}
function add(t,x,y,a)
 local z=SZ[t] local e={t=t,x=x,y=y,w=16,h=16,a=a or 0,tm=a or 0,f=1,vx=0,vy=0,fl=0,x0=x,y0=y}
 if z then e.w=z[1] e.h=z[2] e.hp=z[3] e.foe=true end
 if t=="crawler" or t=="sent" or t=="boss" or t=="guard" then e.y=y-e.h end
 if t=="turret" or t=="drone" then e.x=x+1 end
 if t=="i_w2" and HV and HV[2] or t=="i_w3" and HV and HV[3] then return end
 if t:sub(1,2)=="i_" then e.y=y-16 e.item=true end
 if t=="boss" then e.hp=DF.chefe end
 if t=="press" or t=="arc" then local r=y//8 while r<33 and not fget(mget(x//8,r+L.y0),0) do r=r+1 end e.fy=r*8 end
 if t=="door" then e.w=12 e.h=30 e.x=x+10 e.y=y-30 end
 if t=="boss" then BOSS=e e.st="wait" e.on=false end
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
 local a,b=0,0 for _,q in ipairs(L.wind) do if x>=q[1]*8 and x<q[2]*8+8 and y>=q[3]*8 and y<q[4]*8+8 then a=a+q[5]*.01*DF.vento b=b+q[6]*.01 end end return a,b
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
}
function blk(r,k) for x=0,29 do for y=0,16 do if not ((y==14 or y==15) and x>3 and x<26) then mset(r.x+x,y,mget(k*30+x,17+y)) end end end end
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
  r.w=r.w+1 r.t=0 local w=RW[r.i][r.w]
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
 for j=0,1 do local k=n+j map((k==0 and 0 or r.tot and k*136>=r.tot and 1 or 2)*30,17,30,17,0,j*136-o,15) end
 map(r.x+4,14,22,2,32,112,15)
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
 if P.gr and not P.dead and ov(P,e) and mode=="play" then mode="clear" MT=0 snd("door") score=score+1000 end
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
-- chefe: o nucleo so sofre dano com a comporta aberta
function U.boss(e)
 if not ARENA then
  if P.x>(L.w*8-240)+44 then ARENA=true e.x=L.w*8+20 e.st="enter" e.k=0 MSG={"ESCAVADEIRA K-9",140} snd("groan") end
  return
 end
 e.k=e.k+1
 local fast=e.hp<DF.chefe/2 local R=L.w*8
 local function go(s) e.st=s e.k=0 end
 if e.st=="dying" then
  if e.k%6==0 then boom(e.x+rnd(50)-6,e.y+rnd(46)-4) snd("boom") SHK=4 end
  if e.k==150 then snd("bigb") SHK=24 for i=1,14 do boom(e.x+rnd(60)-10,e.y+rnd(50)-6) spark(e.x+20,e.y+24,6,i%2==0 and 9 or 8,3) end e.dead=true score=score+5000 mode="clear" MT=0 end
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

function hurt(e,d)
 e.hp=e.hp-d e.fl=4 snd("ping",e.x)
 if e.hp>0 then return end
 if e.t=="boss" then e.st="dying" e.k=0 e.open=true EB={} for _,o in ipairs(ES) do if o.t=="miss" or o.t=="wave" then o.dead=true end end return end
 e.dead=true boom(e.x+e.w/2,e.y+e.h/2) if e.t=="sent" then boom(e.x+e.w/2+3,e.y+4) end
 spark(e.x+e.w/2,e.y+e.h/2,12,14,1.8) spark(e.x+e.w/2,e.y+e.h/2,6,8,1.4) snd("boom",e.x) SHK=max(SHK,3)
 score=score+({crawler=100,drone=150,sent=300,turret=250,stalk=350,mine=120,guard=500,miss=50})[e.t]
 local r=rnd() if e.t~="miss" and r<DF.drop then local i=add((r<DF.drop*.65 or not (HV[2] or HV[3])) and "d_hp" or "d_en",e.x+3,e.y) i.w=8 i.h=8 i.item=true i.grav=true i.vy=-1.5 end
end

function upents()
 if FC>0 then FC=FC-1 end
 for i=1,#ES do local e=ES[i]
  if e.t=="boss" or abs(e.x-CX-120)<190 and abs(e.y-CY-68)<125 then
   e.tm=e.tm+1 if e.fl>0 then e.fl=e.fl-1 end
   if e.item then U.item(e) elseif U[e.t] then U[e.t](e) end
   if e.foe and e.t~="boss" and e.t~="miss" and not e.dead and ov(P,e) then if e.t=="mine" then e.k=99 end damage(1,e.x+e.w/2) end
   if e.foe and e.t~="drone" and e.t~="miss" and e.t~="boss" then for _,q in ipairs(L.pits) do if e.x+6>q[1]*8 and e.x+6<q[2]*8+8 and e.y+e.h>q[3]+4 and e.y<q[3]+40 and e.t~="mine" and not e.wall then e.dead=true if not q[4] then spark(e.x+6,q[3],10,12,1.5) snd(LN==3 and "crash" or "splash") end end end end
  end
 end
 sweep(ES)
 for _,s in ipairs(SH) do
  s.x=s.x+s.vx s.y=s.y+s.vy s.l=s.l-1
  if s.l<=0 or s.x<CX-6 or s.x>CX+246 then s.dead=true
  elseif sol(s.x,s.y) then s.dead=true spark(s.x-s.vx,s.y,3,9,.8) snd("clink",s.x)
  else for _,e in ipairs(ES) do
   if e.foe and not e.dead and not s.dead and not s.h[e] then
    if e.t=="boss" then
     if e.st~="dying" then
      if s.x>e.x+4 and s.x<e.x+26 and s.y>e.y+17 and s.y<e.y+42 then
       s.dead=true if e.open then hurt(e,s.d) spark(s.x,s.y,4,8) else snd("clink",s.x) spark(s.x,s.y,3,5,.9) end
      elseif s.x>e.x+14 and s.x<e.x+50 and s.y>e.y and s.y<e.y+48 then s.dead=true snd("clink",s.x) spark(s.x,s.y,3,5,.9) end
     end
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
function drawplayer()
 local p=P if p.dead or (p.inv>0 and p.inv%6<3 and mode=="play") then return end
 local n="h_idle"
 if p.dk then n="h_duck" elseif not p.gr then n="h_jump" elseif abs(p.vx)>.3 then n="h_run"..floor(p.an) end
 local cy=floor(CY) local x,y=floor(p.x)-floor(CX),floor(p.y+p.h-24)-cy
 ms(n,p.f==0 and x-4 or x-10,y+(p.dk and 0 or 0),p.f)
 if p.mz and p.mz>0 then flash(x+5+(p.f==0 and 17 or -17),(p.dk and p.y+5 or p.y+9)-cy) end
end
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
  elseif x<240 and x+w>0 and s<140 and s>-20 then rect(x,s,w,14,10) for i=0,w-1 do local h=sin(i*.35+T*.06)+sin(i*.13-T*.04) pix(x+i,s-1+floor(h+.5),h>.6 and 12 or 11) if (i*7+T//9)%23==0 then line(x+i,s+4,x+i+3,s+4,11) end end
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
 if ARENA and BOSS and BOSS.st~="enter" then rect(60,126,120,8,0) rectb(60,126,120,8,14) rect(62,128,floor(116*max(0,BOSS.hp)/DF.chefe),4,7) line(62,128,62+floor(115*max(0,BOSS.hp)/DF.chefe),128,8) end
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
function MU.clear()
 MSG=nil
 P.vx=0 P.inv=0 upfx() for _,e in ipairs(ES) do if e.t=="boss" then U.boss(e) end end
 if MT>90 then FT=4 end
 if MT>125 then FT=0 if LN<#LV then loadlv(LN+1) else mode="win" MT=0 FD=4 rec() end end
end
function MD.clear() scene() hud() if MT%10<8 then ctr(LN<#LV and "SETOR LIMPO" or "ALVO DESTRU{IDO",50,5) end end
function rec() if score>HI then HI=score pmem(0,HI) end end
function MU.over() if MT==1 then rec() snd("groan") end if MT>40 and (hit(4) or hit(5)) then lives=3 score=0 loadlv(LN) end end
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
-- 093:bbbbbbbbbaaaaaaabaaaaaaabaacaaaabaaa0aaabaaaaaaabaaaaa00baaaaa11
-- 094:bbbbbbb0aaaaaaa0aaaaaaa0aaaacaa0aaaaa0a0aaaaaaa000aaaaa011aaaaa0
-- 095:baaaaa11baaaaa11baaaaaaabaaaaaaabaacaaaabaaa0aaabaaaaaaa00000000
-- 096:11aaaaa011aaaaa0aaaaaaa0aaaaaaa0aaaacaa0aaaaa0a0aaaaaaa000000000
-- 097:bbbbbbbbbaaaaaaabaaaaaaabaacaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 098:bbbbbbb0aaaaaaa0aaaaaaa0aaaacaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 099:11aaaa0a11aaaa0aaaaaaa0aaaaaaa0aaaaaca0aaaaaa00aaaaaaa0a0000000a
-- 100:00000000aaaaaaaa111111111111111111111111111111111111111111111111
-- 101:00000000aaaaaaa0111111101111b11011111110111111101111111011111110
-- 102:000000000aaaaaaa0a1111110a1b11110a1111110a1111110a1111110a111111
-- 103:faaaaaaafb1faffffb1faffffb1ffafffb1ffafffb1fffaffb1ffffafb1ffffb
-- 104:aaaaaaaffff1fa1ffff1fa1fff1ffa1fff1ffa1ff1fffa1f1ffffa1fbffffa1f
-- 105:0eeeeeee0ddddddd000000001119555511199999111111111111111111111111
-- 106:eeeeeee0ddddddd0000000005555911099999110111111101111111011111110
-- 107:cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaa0cb0acaa0cb0aa0a0cb0aaaa0cb000000
-- 108:bbbbbb0aaaaaaa0aaaaaaa0aaaaaca0aaaaaa00aaaaaaa0a00aaaa0a11aaaa0a
-- 109:cb0bbbb0cb0aaaa0cb0aaaa0cb0acaa0cb0aa0a0cb0aaaa0cb0aaaa0cb0aaaa0
-- 110:1111111111111111111111111111111111111111111111111111111111111111
-- 111:0a1111110a1111110a1111110a1111110a1111110a1111110a1111110a111111
-- 112:1111111111111111111111111111111111111111111111111111111100000000
-- 113:111111101111111011111110111111101111b110111111101111111000000000
-- 114:0a1111110a1111110a1111110a1111110a1b11110a1111110a11111100000000
-- 115:fb1ffff1fb1ffff1fb1fff1ffb1ff1fffb1ff1fffb1f1ffffb1f1ffffb11ffff
-- 116:affffa1faffffa1ffafffa1fffaffa1fffaffa1ffffafa1ffffafa1fffffaa1f
-- 117:000000000aaaaaaa0a1111110a1b11110a1111110a11111b0a1111b00a111b00
-- 118:00000000aaaaaaaa1111bbbb11bbb000bb0000aab0000aaa000000aa0000000a
-- 119:00000000aaaaaaaabbbb1111000bbb11aa0000bbaaaa000baaaa0000aaaa0000
-- 120:00000000aaaaaaa0111111101111b11011111110b11111100b11111000b11110
-- 121:fffffffffffffbbbffbbbbbbff1aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 122:ffffffffbbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 123:0a111111bbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 124:0a11bb001111b0aa011111aa011010aa01101011011010100110101001101010
-- 125:0000000aa0000000aaa00000aaaaa000aaaaaa00aaaaaabb00000bbb00000bbb
-- 126:aaaa0000aaaa0000aaaa0000aaa000000aa0000abb00000abbb00aaabbbaaaaa
-- 127:00bb11100a0b11100a00b110aaa0b110aaa0bb10aaa00b10aaaa0b10aaaa0b10
-- 128:ffffffffbbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 129:ffffffff111fffff011111ff011010ff01101011011010100110101001101010
-- 130:011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb00000000bbbbbbbb
-- 131:aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a00000000bbbbbbbb
-- 132:a1a11111a1a11111a1a11111a1a11111a1a11111a1a1111100000000bbbbbbbb
-- 133:01101010011010100110101001101010011010100110101000000000bbbbbbb0
-- 134:00000bbb000aabbb0aaaaabb0aaaa00aaaaaa000aaaa0000aaaa0000aaaa0000
-- 135:bbbaaaaabbbaaaaabb000000aa000000aaa00000aaaaa000aaaaaaa00aaaaaaa
-- 136:aaa00b1000000b1000000b100000bb100000b1100000b110000b1110a0bb1110
-- 137:1111111100000000011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb
-- 138:1111111100000000aaaaaa1aaaaaaa1aaaa00000aaa0aaaaaaa0aaaaaaa0aaa7
-- 139:1111111100000000a1a11111a1a1111100011111aa0111117a011111aa011111
-- 140:1111111000000000011010100110101001101010011010100110101001101010
-- 141:aaaa00000aaa0000b00a0000bb00000011bbb0001111bbbb1111111100000000
-- 142:0aaaaaaa00aaaaa0000aa00b000000bb000bbb11bbbb11111111111100000000
-- 143:00b111100b111110b1111110111111101111b110111111101111111000000000
-- 144:011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb011aabbb
-- 145:aaa0aa7aaaa0a7aaaaa0aaaaaaa00000aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 146:aa011111aa011111aa01111100011111a1a11111a1a11111a1a11111a1a11111
-- 147:0110101001101010011010100110101001101010011010100110101001101010
-- 148:011aabbb011aabbb00000000bbbbbbbb1111111100000000011aabbb011aabbb
-- 149:aaaaaa1aaaaaaa1a00000000bbbbbbbb1111111100000000aaaaaa1aaaaaaa1a
-- 150:a1a11111a1a1111100000000bbbbbbbb1111111100000000a1a11111a1a11111
-- 151:011010100110101000000000bbbbbbb011111110000000000110101001101010
-- 152:aaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 153:a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 154:eeeeeeeedddddddd0000000000eeee0000dddd0000dddd0000000000bbbbbbbb
-- 155:cb0aaa11cb0aaa11cb0aaaaacb0aaaaacb0caaaacb0a0aaacb0aaaaacb000000
-- 156:baaaaa0abaaaaa0abaaaaa0abaaaaa0abaacaa0abaaa0a0abaaaaa0a0000000a
-- 157:cb0bbbbbcb0aaaaacb0aaaaacb0caaaacb0a0aaacb0aaaaacb0aaa00cb0aaa11
-- 158:bbbbbb0abaaaaa0abaaaaa0abaacaa0abaaa0a0abaaaaa0abaaaaa0abaaaaa0a
-- 159:baaaaa11baaaaa11baaaaaaabaaaaaaaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 160:11aaaaa011aaaaa0aaaaaaa0aaaaaaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 161:11aaaa0a11aaaa0aaaaaaa0aaaaaaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 162:cb0aaa11cb0aaa11cb0aaaaacb0aaaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 163:cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaa0cb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 164:0eeeeeee0ddddddd000000000a1955550a1999990a1111110a1111110a111111
-- 165:eeeeeee0ddddddd0000000005555911199999111111111111111111111111111
-- 166:cb0bbbbbcb0aaaaacb0aaaaacb0caaaacb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 167:bbbbbb0abaaaaa0abaaaaa0abaacaa0aaaaaaa0a0000000abbbbbb0aaaaaaa0a
-- 168:0a11bb000a11b0aa0a1b00aa0a1b0aaa0abb0aaa0ab00aaa0ab0aaaa0ab0a000
-- 169:1111111111111bbb11bbbbbb111aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 170:11111110bbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 171:00bb11100a0b1bbb0abbbbbbaa1aabbbbb1aabbb011aabbb011aabbb011aabbb
-- 172:11111111bbbbbbbbaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1aaaaaaa1a
-- 173:11111111bbbbbbbba1a11111a1a11111a1a11111a1a11111a1a11111a1a11111
-- 174:1111111011111110011111100110101001101011011010100110101001101010
-- 175:0ab000000ab000000ab000000abb00000a1b00000a1b000a0a11b00a0a11bb0a
-- 176:0a111b000a1111b00a11111b0a1111110a1b11110a1111110a11111100000000
-- 177:011111110a1010000a1010000a1001000a1001000a1000100a1000010a10000a
-- 178:11111110000101100001011000100110001001100100011010000110a0000110
-- 179:0a1000010a1000010a1000100a1001000a1001000a1010000a1010000a110000
-- 180:1000011010000110010001100010011000100110000101100001011000001110
-- 181:111111110a100001aaaaaaaa0a1011000a110100011010001a10100011111111
-- 182:1111111110000110aaaaaaaa0010111000110110010101101001011011111111
-- 183:1111111100000000aaaaaaaa0000100000110000010000001000000011111111
-- 184:000000000111111101111111011a1111011111110111111a011111a001111a00
-- 185:00000000111111111111aaaa11aaa000aa000011a00001110000001100000001
-- 186:0000000011111111aaaa1111000aaa11110000aa1111000a1111000011110000
-- 187:0000000011111110111111101111a11011111110a11111100a11111000a11110
-- 188:0111aa000111a011011a0011011a011101aa011101a0011101a0111101a01000
-- 189:0000000110000000111000001111100011111100111111aa00000aaa00000aaa
-- 190:1111000011110000111100001110000001100001aa000001aaa00111aaa11111
-- 191:00aa1110010a11100100a1101110a1101110aa1011100a1011110a1011110a10
-- 192:0000000000000aaa00aaaaaa00111aaaaa111aaa01111aaa01111aaa01111aaa
-- 193:0000000011100000011111000110100001101011011010100110101001101010
-- 194:01a0000001a0000001a0000001aa0000011a0000011a00010111a0010111aa01
-- 195:00000aaa00011aaa011111aa0111100111111000111100001111000011110000
-- 196:aaa11111aaa11111aa0000001100000011100000111110001111111001111111
-- 197:11100a1000000a1000000a100000aa100000a1100000a110000a111010aa1110
-- 198:01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa00000000aaaaaaaa
-- 199:11111111111111111111111111111111111111111111111100000000aaaaaaaa
-- 200:01101010011010100110101001101010011010100110101000000000aaaaaaa0
-- 201:01111a00011111a00111111a01111111011a1111011111110111111100000000
-- 202:1111000001110000a0010000aa00000011aaa0001111aaaa1111111100000000
-- 203:01111111001111100001100a000000aa000aaa11aaaa11111111111100000000
-- 204:00a111100a111110a1111110111111101111a110111111101111111000000000
-- 205:111111110000000001111aaa01111aaa01111aaa01111aaa01111aaa01111aaa
-- 206:1111111100000000111111111111111111100000111011111110111111101117
-- 207:1111111100000000111111111111111100011111110111117101111111011111
-- 208:01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa01111aaa
-- 209:1110117111101711111011111110000011111111111111111111111111111111
-- 210:1101111111011111110111110001111111111111111111111111111111111111
-- 211:01111aaa01111aaa00000000aaaaaaaa111111110000000001111aaa01111aaa
-- 212:111111111111111100000000aaaaaaaa11111111000000001111111111111111
-- 213:011010100110101000000000aaaaaaa011111110000000000110101001101010
-- 214:bbbbbbbbbbbbbbbb00000000aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaa0baa
-- 215:bbbbbbb0bbbbbbb000000000aa0baaa0aa0baaa0aa0baaa0aa0baaa0aa0baaa0
-- 216:aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaa0baa11111111aaaa0baa00000000
-- 217:aa0baaa0aa0baaa0aa0baaa0aa0baaa0aa0baaa011111111aa0baaa000000000
-- 218:bbbbbbbbbbbbbbbb00000000aaaa0baaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 219:bbbbbbb0bbbbbbb000000000aa0baaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 220:cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb011111cb0baaa0cb000000
-- 221:cb0bbbb0cb0bbbb0cb000000cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0baaa0
-- 222:aaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0a1111110aaaaa0b0a0000000a
-- 223:bbbbbb0abbbbbb0a0000000aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0aaaaa0b0a
-- 224:cb0a0baacb0a0baacb0a0baacb0a0baacb0a0baacb011111cb0a0baacb000000
-- 225:cb0bbbbbcb0bbbbbcb000000cb0a0baacb0a0baacb0a0baacb0a0baacb0a0baa
-- 226:cb0baaa0cb0baaa0cb0baaa0cb0baaa0cb0aaaaacb000000cb0bbbbbcb0aaaaa
-- 227:aaaa0baaaaaa0baaaaaa0baaaaaa0baaaaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 228:aa0baaa0aa0baaa0aa0baaa0aa0baaa0aaaaaaaa00000000bbbbbbbbaaaaaaaa
-- 229:0eeeeeee0ddddddd00000000aaa9555511199999111111110000000000000000
-- 230:eeeeeee0ddddddd00000000055559aaa99999111111111110000000000000000
-- 231:bbbbbb0abbbbbb0a0000000aaa0baa0aaa0baa0aaa0baa0aaa0baa0aaa0baa0a
-- 232:aa0baa0aaa0baa0aaa0baa0aaa0baa0aaa0baa0a1111110aaa0baa0a0000000a
-- 233:0000111100000000001111110000000000001000000010000000100000001000
-- 234:1111111100000000111111110000000000000000000000000000000000000000
-- 235:1111000000000000111111000000000000010000000100000001000000010000
-- 236:0000100000001000000010000000100000001000000010000000100000001000
-- 237:0000aaaa00001111000011110000111100001111000011110000111100001111
-- 238:aaaa000011110000111100001111000011110000111100001111000011110000
-- 239:0001000000010000000100000001000000010000000100000001000000010000
-- 240:0000100000001000000010000000100000000000000000000000000000000000
-- 241:0001000000010000000100000001000000000000000000000000000000000000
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
-- 034:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 035:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 036:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e516261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616261626162616e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 037:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f536465666464656000000000000768600000000000000000000d0c00000000000000000000000007686d0c050600000000000000000664696a666464656664646560000000076860000d0c00000000000000000d0c076860000664646566646465666b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 038:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c601010101110101010101010101010101010101010101010101010101010101010101010101010101010101010101110101010101010101010101010101010101010101010101010101010101010101011101010101010101010101010101010101d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 039:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f536e624f6e6e62400000000000076860000000000000000000000000000000000000000000000007686000050600000000000000000f6e6e624f6e6e624f6e6e624000000007686000000000000000000000000000076860000f6e6e624f6e6e624f6b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 040:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c607172707071700000000000037470000000000000000000000000000000000000000000000003747000050600000000000000000270707172707071727070717000000003747000000000000000000000000000037470000270707172707071727d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 041:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f53646566646465600000000000076860000000000000000000000000000000000000000000000007686000041510000000000000000665767778746465666464656000000007686000000000000000000000000000076860000664646566646465666b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 042:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c6e624f6e6e624000000000000374700000000000000000000000000000000000000000000000037470000506000000000000097a7b7c7d7e7f7e6e624f6e6e62400000000374797a708180000000000000000000037470000f6e6e624f6e6e624f6d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 043:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f536e624f6e6e624000000000000768600000000000000000000000000000000000000000000000076860000506000000000000028384858687888e6e624f6e6e624000000007686283848580000000000000000000076860000f6e6e624f6e6e624f6b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 044:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c6071727070717000000000000374700000000000000000000000000000000000000000000000037470000506000000000000098a8b8c8d8e8f80707172707071700000000374798a8b8c80000000000000000000037470000270707172707071727d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 045:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f53646566646465600000000000076860000000000000000536373000000000000000000000000007686000050600000000000000919293946566646465666464656000000007686091929390000000000000000000076860000664646566646465666b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 046:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c6e624f6e6e62400000000000037470000000000000000d3e3f30000000000000000000000000037470000506000000000000049596979e624f6e6e624f6e6e624000000003747495969790000000000000000000037470000f6e6e624f6e6e624f6d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 047:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f536e624f6e6e62400000000e1f102f183000000000000000414240000000000000000000000000076860000506000000000000009899939e624f6e6e624f6e6e624000000007686098999390000000000000000000076860000f6e6e624f6e6e624f6b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 048:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c607172707071700000000000037470000000000e2f2f2f2f2f2f2a9a9a9a9a9a9a9a9a9a9a9f2f2f2f2f2f2f2f20300000000e2f2f2f2f2f2f20307172774021200e2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f203470000270707172707071727d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 049:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f53600000000000000000000000076860000000000b6f506f506f506f506f506f506f506f506f506f506f506f506f53600000000b906f506f506f53600000000000000b6f506f506f506f506f506f506f506f506f506c9860000000000000000000000b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 050:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c60000e1f102f183000000000037470000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c600000000d9e5d5e5d5e5d5c6e1f18300000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9470000000000000000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 051:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f53600000000000000000000000000000000000000b6f506f506f506f506f506f506f506f506f506f506f506f506f53600000000b906f506f506f53600000000000000b6f506f506f506f506f506f506f506f506f506c900e1f1021200000000000000b6f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 052:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c600000000000000000000000000000000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c600000000d9e5d5e5d5e5d5c600000000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9000000000000000000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 053:f90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af90af91a0000000000000000007402f102120000000000b6f506f506f506f506f506f506f506f90af90af90af90af90af91a000000002a0af90af90af91a00000000e1f1833af506f506f506f506f506f506f506f506f506c90000000000000000000000003af90af90af90af90af90af90af90af90af90af90af90af90af90af506f506f506f506f506f506f50af90af90af90af90af90af90af90af90a0000000000000000000000000000000000000000
-- 054:000066464656664646564a5a4656000000000000768600005060000000000000d0c000007686000000000000000000d0c00000000000000076860000664696a6664646566646465600000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c6000000007686d0c050600000000000000000664696a666464656664646560000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e986000066464656e1f1021266464656d0c00000000050600000d0c00000000000007686d0c00000d9e5d5e5d5e5d5e5d5e5d5e5e900664696a66646465666464656d0c000000000000000000000000000000000000000000000
-- 055:01010101010101010101010101010101010101010101010101010101010111010101010101010101010101010101010111010101010101010101010101010101010101010101110101010101010101010101010101b6f506f506f506f506f506f506f5360101010101010101010101011101010101010101010101010101010101010101b906f506f506f506f506f506f506f506f506c9010101010101010101010101010101010101010101010101010101010101010101010101010101b906f506f506f506f506f506c901010111010101010101010101010101010000000000000000000000000000000000000000
-- 056:0000f6e6e624f6e6e624f6e6e62400000000000076860000506000000000000000000000768600000000000000000000000000000000000076860000f6e6e624f6e6e624e1f102f183000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c6000000007686000050600000000000000000f6e6e624f6e6e1f183e6e6240000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9860000f6e6e624f6e6e624f6e6e624000000000000506000000000000000000000768600000000d9e5d5e5d5e5d5e5d5e5d5e5e900f6e6e624f6e6e624f6e6e624000000000000000000000000000000000000000000000000
-- 057:00002707071727070717270707170000000000003747000050600000000000000000000037470000000000000000000000000000000000003747000027070717270707172707071700000000000037470000000000b6f506f506f506f506f506f506f5360000000037470000506000000000000000002707071727070717270707170000b906f506f506f506f506f506f506f506f506c9470000270707172707071727070717000000000000506000000000000000000000374700000000b906f506f506f506f506f506c900270707172707071727070717000000000000000000000000000000000000000000000000
-- 058:00006657677787464656664646560000000000007686000041510000000000000000000076860000000000000000000000000000000000007686000066464656664646566646465600000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c60000000076860000415100000000000000006657677787464656664646560000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e986e1f10212465666464656664646560000000000004151000000000000000000007686000000006a26162616261626162616267a00665767778746465666464656000000000000000000000000000000000000000000000000
-- 059:0000f68ad7e7f7e6e624f6e69aaa08180000000037470000506000000000000000000000374700000000000000000000000000000000000037470000f6e6e624f6e6e624f6e6e6240000007402f102120000000000b6f506f506f506f506f506f506f5360000000037470000506000000000000097a7b7c7d7e7f7e6e624f6e6e1f18300b906f506f506f506f506f506f506f506f506c9470000f6e6e624f6e6e624f6e6e6240000000000005060000000000000000000003747000000000000000000000000000050600000f68ad7e7bacadaeaf6e6e624000000000000000000000000000000000000000000000000
-- 060:0000f6fa687888e6e624f6e6283848580000000076860000506000000000000000000000768600000000000000000000000000000000000076860000f6e6e624f6e6e624f6e6e62400000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c60000000076860000506000000000000028384858687888e6e624f6e6e6240000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9860000f6e6e624f6e6e624f6e6e6240000000000005060000000000000000000007686000000000000000000000000000050600000f6fa687828384858f6728292a20000000000000000000000000000000000000000000000
-- 061:0000270bd8e8f8070717270798a8b8c8000000003747000050600000000000000000000037470000000000000000000000000000000000003747000027070717270707172707071700000000000037470000000000b6f506f506f506f506f506f506f5360000000037470000506000000000000098a8b8c8d8e8f8070717270707170000b906f506f506f506f506f506f506f506f506c947000027070717e1f102122707071700000000000050600000e1f10212000000003747000000000000000000000000000050600000270bd8e898a8b8c827132333430000000000000000000000000000000000000000000000
-- 062:0000664646566646536373460919293900000000768600005060000000000000000000007686000000000000000000000000000000000000768600005363735666464656e1f102f183000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c6000000007686000050600000000000000919293946566646e1f1834646560000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9860000664646566646465666465363730000000000506000000000000000000000768600000000000000000000000000005060000066464656091929396693a3b3c30000000000000000000000000000000000000000000000
-- 063:0000f6e6e624f6e6d3e3f3e6495969790000000037470000506000000000000000000000374700000000000000000000000000000000000037470000d3e3f324f6e6e624f6e6e62400000000000037470000000000b6f506f506f506f506f506f506f5360000000037470000506000000000000049596979e624f6e6e624f6e6e6240000b906f506f506f506f506f506f506f506f506c9470000f6e6e624f6e6e624f6e6d3e3f3000000e1f102120000000000000000e1f18347000000000000000000000000000050600000f6e6e62449596979f693a3b3c30000000000000000000000000000000000000000000000
-- 064:0000f6e6e624f6e6041424e609899939000000007686000050600000000000000000000076860000000000000000000000000000000000007686000004142424f6e6e624f6e6e62400000000000076860000000000d6d5e5d5e5d5e5d5e5d5e5d5e5d5c60000000076860000506000000000000009899939e624f6e6e624f6e6e6240000d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5e9860000f6e6e624f6e6e624f6e604142400000000005060000000000000000000007686000000000000000000000000000050600000f6e6e62409899939f6933444c30000000000000000000000000000000000000000000000
-- 065:f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2a9a9a9a9a9a9a9a9a9a9a9f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f20300003747e2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f206f506f506f506f506f506f506f506f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f506f506f506f506f506f506f506f506f506f5f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f203000000005060000000000000000000003747e2f2f2f2f2f2a9a9a9a9a9a9a9a9f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f20000000000000000000000000000000000000000
-- 066:d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c600007686d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5c6000000005060000000000000000000007686d9e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e5d5e50000000000000000000000000000000000000000
-- 067:f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f53600003747b906f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f536000000005060000000000000000000003747b906f506f506f506f506f506f506f506f506f506f506f506f506f506f506f506f5060000000000000000000000000000000000000000
-- 068:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 069:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 070:adbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdadbdad7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 071:00000000664646564a5a46560000506000000000000000000000d0c0000000000000664646564a5a4656000050600000000000000000000000000000d0c066464656664646560000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 072:010101010101010101011101010101010101010101010101110101010101010101010101010101010101010101010101010101011101010101010101010101010101010101011101010101dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 073:00000000f6e6e624f6e6e62400004151000000000000000000000000000000000000f6e6e624f6e6e6240000415100000000000000000000000000000000f6e6e624f6e6e6240000000041cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 074:000000002707071727070717000050600000000000000000000000000000000000002707071727070717000050600000000000000000000000000000000027070717270707170000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 075:000000006657677787464656000050600000000000000000000000000000000000006646465666464656000050600000000000000000000000000000000066464656664646560000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 076:00000000f68ad7e7f7e6e62400005060000000000000000000000000000000000000f6e6e624f6e6e6240000506000000000000000000000000000000000f6e6e624f6e6e6240000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 077:00000000f6fa687888e6e62400005060000000000000000000000000000000000000f6e6e6536373e6240000506000000074021200000000000000000000f6e6e624f6e6e6240000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 078:00000000270bd8e8f807071700004151000000000000000000000000000000000000270707d3e3f30717000041510000000000000000000000000000000027070717270707170000000041dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 079:000000006646465666464656000050600000000000000000000000000000000000006646460414244656000050740212000000000074021200000000000066464656664646560000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 080:00000000f6e6e624f6e6e62400005060000000000000000000000000000000000000f6e2f2f2f2f2f2f20300506000000000000000000000000000000000f6e6e624f6e6e6240000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 081:00000000f6e6e624f6e6e62400005060e11200000000000000000000000000000000f6cd8d9d8d9d8d9ded00506000000000000000000000000000000000f6e6e624f6e6e6240000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 082:f2f2f2f2f2f2f2f2f2f2f2f2f2f2036000000000e2f2f2f2f2f2f2f2f2f20300000027dd6d7d6d7d6d7dfd0050600000000000000000000000e2f2f2f2f2f2f20317270707170000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 083:8d9d8d9d8d9d8d9d8d9d8d9d8d9ded60000000000e9d8d9d8d9d8d9d8d9ded00000000cd8d9d8d9d8d9ded0050600000000000000000000000cd8d9d8d9d8d9ded00000000000000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 084:6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd60000000001e7d6d7d6d7d6d7d6d7dfd00000000dd6d7d6d7d6d7dfd0050600000000000000000000000dd6d7d6d7d6d7dfd00000000000000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 085:8d9d8d9d8d9d8d9d8d9d8d9d8d9ded60000000000e9d8d9d8d9d8d9d8d9ded00000000cd8d9d8d9d8d9ded0050600000000000000000000000cd8d9d8d9d8d9ded7402f183000000000050cd8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 086:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6df2f2f2f2f26d7d6d7d6d7d6d7d6d7d6df2f2f2f27d6d7d6d7d6d7d6df2f2f2f2f2f2f2f2f2f2f2f2f2f27d6d7d6d7d6d7dfd00000000000000000050dd6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 087:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded000000000000000000502e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e3e4e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 088:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd5666464656007402f183600000d0c00000000000000000664646564a5a465600000000506000000000000000000000000000005060664696a6664646560000d0c000000000000066464656664696a6000000005060010101010101010101015e6e010101010101010101015e6e010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 089:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded01010101011101010101010101010101010101110101010101010101010101010111010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101015060000000003747000000000000000000003747000000000000000000374700506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 090:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd24f6e6e624000000004151000000000000000000000000f6e6e624f6e6e62400000000415100000000000000000000000000004151f6e6e624f6e6e62400000000000000000000f6e6e624f6e6e624000000004151000000007686000000000000000000007686000000000000000000768600415100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 091:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded17270707170000000050600000000000000000000000002707071727070717000000005060000000000000000000000000000050602707071727070717000000000000000000002707071727070717000000005060000000003747000000000000000000003747000000000000000000374700506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 092:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd7402f183560000000050600000000000000000000000006657677787464656000000005060000000000000000000000000000050606646465666464656000000000000000000006657677787464656000000005060000000007686000000000000000000007686000000000000000000768600506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 093:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded24f6e6e624000000005060000000000000000000000000f68ad7e7f7e6e62400000000506000000000000000000000000000005060f6e6e624f6e6e62400000000000000000000f68ad7e7f7e6e624000000005060000000003747000000000000000000003747000000000000000000374700506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 094:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd24f6e6e624000000005060000000000000000000000000f6fa687888e6e62400000000506000000000000000000000000000005060f6e6e624f6e6e62400000000000000000000f6fa687888e6e624000000005060000000007686000000000000000000007686000000000000000000768600506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 095:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded1727070717007402f18351000000000000000000000000270bd8e8f807071700000000415100000000000000000074021200004151270707172707071700000000e2f2f2f20300270bd8e8f80707170000000041510000007402f1830000000000000000003747000000000000000000374700415100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 096:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd56664646560000000050600000536373000000000000006646465666464656000000005060000000000000000000000000000050606646536373464656000000001e7d6d7dfd006646465666464656000000005060000000007686000000000000000000007686000000000000000000768600506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 097:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9ded24f6e6e6240000000050600000d3e3f300000000000000f6e6e624f6e6e62400000000506000000000e1f102120000000000748360f6e6d3e3f3e6e624e2f2f2f28d9d8d9d8df2f2f20324f6e6e624000000005060000000003747000000000000000000003747000000000000000000374700506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 098:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7dfd24f6e6e624000000005060000004142400000000000000f6e6e624f6e6e62400000000506000000000000000000000000000005060f6e6041424e6e6241e7d6d7d6d7d6d7d6d7d6d7dfd24f6e6e624000000005060000000007686000000000000000000007686000000000000000000768600506000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 099:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8df2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2030000000000000000000000005060e2f2f2f2f2f2f2f28d9d8d9d8d9d8d9d8d9d8d9d8df2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f2f200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 100:6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7e00000000000000000000000050601e7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d6d7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 101:8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d8e00000000000000000000000050600e9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d8d9d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 102:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a484848484848484848484848484848484848484848484848484848484848484848484848484848484848484848494a484848484848484848484848484848484848484848494a4848484848484848484848494a494a48484848484848484848484848484848494a494a48484848484848484848484848484848494a494a48484848484848484000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 103:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a4848484848484848484848484841b2b848484848484848484841b2b848484848484848484841b2b84848484848494a484841b2b848484848484848484841b2b848484848494a4848484848484848484848494a494a48484848484848484848484848484848494a494a48484848484848484848484848484848494a494a48484848484848484000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 104:8484848494a484848484848484848484848484848484848494a494a4848484848484848484848484848484848494a4848484848484848484848484843b4b848484848484848484843b4b848484848484848484843b4b84848484848494a484843b4b848484848484848484843b4b848484848494a48484849eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 105:b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4cedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 106:c4c4c4c494a4c4c4c4c4c4c4c4c4d4e4c4c4c4c4c4c4c4c494a494a4c4c4c4c4c4c4d4e4c4c4c4c4c4c4c4c4d494a4c4c4c4c4c4c4c4d4e4c4c4c4c43b4b848484848484848484843b4b848484848484848484843b4b84848484848494a484843b4b848484848484848484843b4b848484848494a48484840f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 107:c4c4f40594a41525c4c4c4c4f40535451525c4c4c4c4f40594a494a4c4c4c4c4f40535451525c4c4c4c4f4053594a425c4c4c4c4f40535451525c4c41b2b848484848484848484841b2b848484848484848484841b2b84848484848494a484841b2b848484848484848484841b2b848484848494a48484849eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 108:c4c4558494a48465c4c4c4c4558484848465c4c4c4c4558494a494a4c4c4c4c4558484848465c4c4c4c455848494a465c4c4c4c4558484848465c4c45b6b7b7b7b7b7b7b7b7b7b7b5b6b7b7b7b7b7b7b7b7b7b7b5b6b7b7b7b7b7b7b94a47b7b5b6b7b7b7b7b7b7b7b7b7b7b5b6b7b7b7b7b7b94a47b7b7bcedeeefecedeeefea5b5a5b5cedeeefecedeeefecedeeefecedeeefea5b5a5b5cedeeefecedeeefecedeeefecedeeefea5b5a5b5cedeeefecedeeefe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 109:c475848494a4848485c4c47584848484848485c4c475848494a494a485c4c47584848484848485c4c47584848494a48485c4c47584848484848485c41b2b848484848484848484841b2b848484848484848484841b2b84848484848494a484841b2b848484848484848484841b2b848484848494a48484840f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 110:c4958484a5b58484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c43b4b848484848484848484843b4b848484848484848484843b4b84848484848494a484843b4b848484848484848484843b4b848484848494a48484849eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 111:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c41b2b848484848484848484841b2b84848b9babbb848484841b2b84848484848494a484841b2b8b9babbb8484848484841b2b8484848484a5b5848484cedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 112:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c43b4b848484848484848484843b4b8484cbdbebfb848484843b4b84848484848494a484843b4bcbdbebfb8484848484843b4b848484848494a48484840f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 113:c495848494a48484c5c4c495848484848484c5c4c4958484a5b5a5b5c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c41b2b840c46461c0c46461c841b2b84842c3c4c5c848484841b2b840c46461c8494a484841b2b2c3c4c5c8484848484841b2b848484848494a48484849eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 114:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c43b4b846c7c7c8c6c7c7c8c843b4b84849cacbccc848484843b4b846c7c7c8c8494a484843b4b9cacbccc8484848484843b4b848484848494a4848484cedeeefecedeeefea5b5a5b5cedeeefecedeeefecedeeefecedeeefea5b5a5b5cedeeefecedeeefecedeeefecedeeefea5b5a5b5cedeeefecedeeefe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 115:b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b4b41b2b84dcecfcc8dcecfcc8841b2b848484848484848484841b2b84dcecfcc88494a484841b2b848484848484848484841b2b848484848494a48484840f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 116:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c43b4b840d1d2d390d1d2d39843b4b848484848484848484843b4b840d1d2d398494a484843b4b848484848484848484843b4b848484848494a48484849eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe9eaeaebe9eaeaebe94a494a49eaeaebe9eaeaebe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 117:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c41b2b843d4d4d5d3d4d4d5d841b2b848484848484848484841b2b843d4d4d5d8494a484841b2b848484848484848484841b2b848484848494a4848484cedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefecedeeefecedeeefe94a494a4cedeeefecedeeefe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- 118:c495848494a48484c5c4c495848484848484c5c4c495848494a494a4c5c4c495848484848484c5c4c49584848494a484c5c4c495848484848484c5c43b4b840de6e6390de6e639843b4b848484848484848484843b4b840de6e6398494a484843b4b848484848484848484843b4b848484848494a48484840f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f0f84841f0f84841f94a494a40f84841f0f84841f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
-- </MAP>

-- <FLAGS>
-- 000:00101010100000000000000000001010000010100000000000000000000020202020000000000000000000000000101010000000000000002000000000000000000000000010102000000000000000000000000000000000000000000010101010101010000000000000001010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000501010101010101010100000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000101010101010101010101010101010000010100000000000000000000000000000000000000000000000
-- </FLAGS>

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

