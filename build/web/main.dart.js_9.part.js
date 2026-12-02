((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={alH:function alH(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=null
_.a=!1},alO:function alO(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=null
_.a=!1},
b9a(d,e,f){var x,w,v,u,t,s,r
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3P(d.a,d.nQ(),e.a,e.nQ(),f)
w=A.lY(d.d,e.d,f)
w.toString
v=A.a4(d.e,e.e,f)
v.toString
v=Math.max(0,v)
u=f<0.5
t=u?d.f:e.f
s=A.lY(d.r,e.r,f)
r=A.a4(d.w,e.w,f)
r.toString
r=Math.max(0,r)
u=u?d.c:e.c
return new C.jC(w,v,t,s,r,x.a,x.b,u)},
b9T(d,e,f){var x,w,v,u,t,s
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3P(d.a,d.nQ(),e.a,e.nQ(),f)
w=A.lY(d.d,e.d,f)
w.toString
v=A.a4(d.e,e.e,f)
v.toString
v=Math.max(0,v)
u=A.a4(d.f,e.f,f)
u.toString
u=Math.max(0,u)
t=f<0.5
s=t?d.r:e.r
t=t?d.c:e.c
return new C.rb(w,v,u,s,x.a,x.b,t)},
jC:function jC(d,e,f,g,h,i,j,k){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.a=i
_.b=j
_.c=k},
av2:function av2(d){this.a=d},
rb:function rb(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.a=h
_.b=i
_.c=j},
aAN:function aAN(d){this.a=d},
HK:function HK(d,e,f,g,h,i,j){var _=this
_.cr=d
_.cZ=e
_.v=null
_.a5=f
_.av=g
_.A$=h
_.dy=i
_.b=_.fy=null
_.c=0
_.y=_.d=null
_.z=!0
_.Q=null
_.as=!1
_.at=null
_.ay=$
_.ch=j
_.CW=!1
_.cx=$
_.cy=!0
_.db=!1
_.dx=$},
UT:function UT(d,e,f,g){var _=this
_.e=d
_.f=e
_.c=f
_.a=g},
bml(){return new C.uK(null)},
uK:function uK(d){this.a=d},
asl:function asl(){},
asm:function asm(){},
bdI(d){var x=null,w=A.b([new A.bA(0,B.a2,B.h.af(0.5),B.k,6)],y.V)
return A.d4(x,A.ci(D.Z_,B.h,x,d*0.72),B.u,x,x,new A.bc(x,x,x,x,w,D.ast,B.h7),x,d,x,x,x,x,d)},
Yj:function Yj(d){this.a=d},
Yi:function Yi(d,e){this.c=d
this.a=e},
a4M:function a4M(d){this.a=d},
a6j:function a6j(d){this.a=d},
a8h:function a8h(d){this.a=d},
a4N:function a4N(d){this.a=d},
a6k:function a6k(d){this.a=d},
abZ:function abZ(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[6],C)
D=c[15]
C.alH.prototype={
gSt(){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.z
if(l==null){x=A.b3H(n.e)
w=new Float32Array(A.h7(n.f))
l=n.x
if(l!=null)v=l.j(0,n.c)&&n.y===0
else v=!0
u=n.c
t=n.d
s=n.r
r=n.w
q=u.a
u=u.b
if(v){$.a3()
l=new A.tx()
v=$.bz.cg().Shader
u=A.af1(q,u)
q=A.b0p(w)
s=A.afo(s)
r=r!=null?A.afn(r):m
l.a=A.fi(v,"MakeRadialGradient",[u,t,x,q,s,r==null?m:r,0])
$.afF().jI(n,l,l)
n.z=l}else{$.a3()
v=l.a
l=l.b
p=new A.tx()
o=$.bz.cg().Shader
l=A.af1(v,l)
u=A.af1(q,u)
q=A.b0p(w)
s=A.afo(s)
v=r!=null?A.afn(r):m
if(v==null)v=m
p.a=A.fi(o,"MakeTwoPointConicalGradient",[l,n.y,u,t,x,q,s,v,0])
$.afF().jI(n,p,p)
n.z=p
l=p}}return l}}
C.alO.prototype={
gSt(){var x,w,v,u,t,s,r,q=this,p=q.y
if(p==null){x=A.b3H(q.d)
w=new Float32Array(A.h7(q.e))
$.a3()
p=q.c
v=q.x
u=new A.tx()
t=$.bz.cg().Shader
s=A.b0p(w)
r=A.afo(q.f)
v=v!=null?A.afn(v):null
if(v==null)v=null
u.a=A.fi(t,"MakeSweepGradient",[p.a,p.b,x,s,r,v,0,q.r*180/3.141592653589793,q.w*180/3.141592653589793])
$.afF().jI(q,u,u)
q.y=u
p=u}return p}}
C.jC.prototype={
wh(d,e){var x,w,v=this,u=v.d.W(e).CS(d),t=d.geR(),s=v.a,r=v.nQ()
v.Qc(d,e)
x=v.r
x=x==null?null:x.W(e).CS(d)
w=d.geR()
A.b44(s,r)
return new C.alH(u,v.e*t,s,r,v.f,null,x,v.w*w)},
te(d){return this.wh(d,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.av2(d),v),v.i("aE.E"))
return new C.jC(x.d,x.e,x.f,x.r,x.w,w,x.b,x.c)},
Iy(d){var x=this
return new C.jC(x.d,x.e,x.f,x.r,x.w,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.q.b(d))return C.b9a(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.q.b(d))return C.b9a(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a_(e)!==A.K(x))return!1
return e instanceof C.jC&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&A.cZ(e.a,x.a)&&A.cZ(e.b,x.b)&&J.e(e.r,x.r)&&e.w===x.w},
gE(d){var x=this,w=A.bV(x.a),v=x.b
v=v==null?null:A.bV(v)
return A.U(x.d,x.e,x.f,x.c,w,v,x.r,x.w,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"radius: "+A.hY(x.e),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.f.k(0))
v=x.r
if(v!=null)w.push("focal: "+v.k(0))
w.push("focalRadius: "+A.hY(x.w))
return"RadialGradient("+B.c.bX(w,", ")+")"}}
C.rb.prototype={
wh(d,e){var x=this,w=x.d.W(e).CS(d),v=x.a,u=x.nQ()
x.Qc(d,e)
A.b44(v,u)
return new C.alO(w,v,u,x.r,x.e,x.f,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.aAN(d),v),v.i("aE.E"))
return new C.rb(x.d,x.e,x.f,x.r,w,x.b,x.c)},
Iy(d){var x=this
return new C.rb(x.d,x.e,x.f,x.r,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.c.b(d))return C.b9T(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.c.b(d))return C.b9T(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a_(e)!==A.K(x))return!1
return e instanceof C.rb&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&e.r===x.r&&A.cZ(e.a,x.a)&&A.cZ(e.b,x.b)},
gE(d){var x=this,w=A.bV(x.a),v=x.b
v=v==null?null:A.bV(v)
return A.U(x.d,x.e,x.f,x.r,x.c,w,v,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"startAngle: "+A.hY(x.e),"endAngle: "+A.hY(x.f),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.r.k(0))
return"SweepGradient("+B.c.bX(w,", ")+")"}}
C.HK.prototype={
sYB(d){if(this.cr===d)return
this.cr=d
this.aa()},
sVj(d){if(this.cZ===d)return
this.cZ=d
this.aa()},
zh(d){var x=d.b*this.cr,w=d.d*this.cZ
return new A.a0(x,x,w,w)},
bV(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_z(d)
else{w=v.cZ
x=u.am(B.b9,d*w,u.gcf())}u=v.cr
return x/u},
bT(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_x(d)
else{w=v.cZ
x=u.am(B.aL,d*w,u.gbZ())}u=v.cr
return x/u},
bU(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_y(d)
else{w=v.cr
x=u.am(B.bg,d*w,u.gci())}u=v.cZ
return x/u},
bS(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_w(d)
else{w=v.cr
x=u.am(B.bM,d*w,u.gcu())}u=v.cZ
return x/u},
dd(d){var x=this.A$
if(x!=null)return d.bK(x.am(B.a1,this.zh(d),x.gcG()))
return d.bK(this.zh(d).bK(B.a_))},
dS(d,e){var x,w,v,u,t=this,s=t.A$
if(s==null)return null
x=t.zh(d)
w=s.eP(x,e)
if(w==null)return null
v=s.am(B.a1,x,s.gcG())
u=t.am(B.a1,d,t.gcG())
return w+t.gCB().jH(y.H.a(u.a9(0,v))).b},
c5(){var x=this,w=x.A$,v=y.k
if(w!=null){w.cT(x.zh(v.a(A.y.prototype.ga0.call(x))),!0)
x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.A$.gt())
x.Aj()}else x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.zh(v.a(A.y.prototype.ga0.call(x))).bK(B.a_))}}
C.UT.prototype={
ba(d){var x=new C.HK(this.e,this.f,B.J,A.dm(d),null,new A.aY(),A.an())
x.b8()
x.sbF(null)
return x},
be(d,e){e.sfW(B.J)
e.sYB(this.e)
e.sVj(this.f)
e.sck(A.dm(d))}}
C.uK.prototype={
B(d){var x=null,w=A.b([new A.bA(4,B.a2,B.bD.af(0.55),B.k,42),new A.bA(0,B.a2,B.h.af(0.2),D.all,18),new A.bA(0,B.a2,B.p.af(0.7),D.akJ,28)],y.V),v=y.p
return A.fN(x,B.aV,A.eZ(B.bN,A.b([D.ajX,A.hO(!0,A.cx(A.eu(new A.cj(B.oa,A.af(A.b([A.cx(A.d4(x,A.o_("imagens/brasao_perfectgestdev.png",B.J,x,x,x,B.bH,B.cM,x,240),B.u,x,x,new A.bc(x,x,x,x,w,x,B.H),x,x,x,x,x,x,x),x,x),B.r,A.j("Refer\xeancia (render 3D)",x,x,x,x,A.bo().$2$color$fontSize(B.cC,11),x,x,x),B.dd,new C.Yi(A.af(A.b([A.bw(A.b([A.c3(A.af(A.b([A.b_r("Perfect Gest Dev",30,4),A.bw(A.b([A.bdG("DEV",22,3.5),B.eU,C.bdI(24)],v),B.e6,x,B.j,B.l,0)],v),B.G,B.j,B.l),1),A.dP(!1,x,x,x,A.ci(B.pW,B.h.af(0.95),x,x),x,x,new C.asl(),x,x,x,"Voltar ao site")],v),B.z,x,B.j,B.l,0),B.a9,A.j("Amostra v3 \u2014 UI com o mesmo brilho",x,x,x,x,A.bo().$4$color$fontSize$letterSpacing$shadows(B.bE,12,0.5,A.b_v(1)),x,x,x),B.bS,A.bw(A.b([A.b_r("PLAY",20,3),B.dc,C.bdI(20),B.jY,A.c3(A.b_r("Codificando o Amanh\xe3",20,3),1)],v),B.z,x,B.j,B.l,0),B.L,A.j("Cromado com bandas de luz, cobre polido, ouro ambiente e verniz \u2014 mais perto da vividez do badge acima.",x,x,x,x,A.bo().$5$color$fontSize$fontWeight$height$shadows(B.bE.af(0.95),14,B.aN,1.55,A.b_v(1.2)),x,x,x),B.eV,A.bdH(x,"Bot\xe3o cromado envernizado",new C.asm()),B.bs,A.j("Teste local (8080). Aprovar antes de aplicar ao site completo.",x,x,x,x,A.bo().$3$color$fontSize$fontStyle(B.cC,11,B.dM),x,x,x)],v),B.R,B.j,B.l),x)],v),B.z,B.j,B.l),x),x,B.vz,B.a7),x,x),!1,B.ac,!0)],v),B.t,B.ne,x),x,x,x,x)}}
C.Yj.prototype={
B(d){var x=null,w=y.O
return A.eZ(B.bN,A.b([D.Vx,A.cA(x,new A.bc(x,x,x,x,x,new C.jC(D.PA,0.95,B.b6,x,0,A.b([B.bD.af(0.42),B.aj.af(0.18),B.v],w),D.yu,x),B.H),B.ag),A.cA(x,new A.bc(x,x,x,x,x,new C.jC(D.Pv,0.7,B.b6,x,0,A.b([B.h.af(0.06),B.v],w),x,x),B.H),B.ag),new A.cq(B.cX,x,x,new C.UT(1,0.38,A.cA(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b6,A.b([B.v,B.bD.af(0.12),B.p.af(0.75)],w),B.AO,x),B.H),B.ag),x),x),D.ajU,D.aEP],y.p),B.t,B.ne,x)}}
C.Yi.prototype={
B(d){var x=null,w=A.bi(22),v=A.b([new A.bA(2,B.a2,B.bD.af(0.5),B.Ie,48),new A.bA(0,B.a2,B.aj.af(0.35),B.jv,28),new A.bA(0,B.a2,B.p.af(0.85),D.akG,24)],y.V),u=y.O
return A.d4(x,A.l2(A.bi(18.88),A.eZ(B.bN,A.b([A.auR(0,A.cA(x,new A.bc(x,x,x,x,x,new C.jC(D.Pw,1.05,B.b6,x,0,A.b([B.uI,B.uE,B.aV],u),x,x),B.H),B.ag)),D.anB,D.anC,A.ic(x,A.cA(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b6,A.b([B.h.af(0.42),B.h.af(0.16),B.h.af(0.04),B.v],u),D.abV,x),B.H),B.ag),165,x,0,0,0,x),A.ic(x,A.d4(x,x,B.u,x,x,new A.bc(x,x,x,A.bi(50),x,new C.jC(B.J,0.5,B.b6,x,0,A.b([B.h.af(0.72),B.h.af(0.22),B.v],u),D.yu,x),B.H),x,68,x,x,x,x,130),x,x,10,x,6,x),D.anA,A.auR(0,A.cA(x,new A.bc(x,x,x,x,x,new A.eH(D.Py,D.Px,B.b6,A.b([B.h.af(0.22),B.v,B.v,B.p.af(0.35)],u),D.a8l,x),B.H),B.ag)),A.ic(0,A.cA(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b6,A.b([B.v,B.p.af(0.45)],u),x,x),B.H),B.ag),90,x,0,0,x,x),new A.a1(B.vC,this.c,x)],y.p),B.t,B.c0,x),B.bq),B.u,x,x,new A.bc(x,x,x,w,v,B.wW,B.H),x,x,x,D.Xm,x,x,x)}}
C.a4M.prototype={
B(d){var x=null
return new A.er(!0,A.hg(x,x,x,new C.a4N(x),B.jX),x)}}
C.a6j.prototype={
B(d){var x=null
return new A.er(!0,A.hg(x,x,x,new C.a6k(x),B.jX),x)}}
C.a8h.prototype={
B(d){var x=null
return new A.er(!0,A.hg(x,x,x,new C.abZ(x),B.jX),x)}}
C.a4N.prototype={
b3(d,e){var x,w,v=new A.f(e.a*0.5,e.b*0.42),u=e.geR()*0.55
for(x=8;x<u;x+=5.5){$.a3()
w=new A.jh(B.co,B.c8,B.dV,B.em,B.cN)
w.b=B.bL
w.c=0.9
w.r=B.h.af(0.028+B.e.ac(x,22)*0.001).gq()
d.m4(v,x,w)}},
eS(d){return!1}}
C.a6k.prototype={
b3(d,e){var x,w,v,u=null,t=new A.ch($.a3().r,B.ad,u,u,A.b([],y.v)),s=e.b
t.aM(new A.eW(0,s*0.08))
x=e.a
t.aM(new A.cC(x*0.42,0))
t.aM(new A.cC(0,0))
t.aM(new A.tB())
w=A.b8()
w.sr1(new A.eH(B.bB,B.dD,B.b6,A.b([B.h.af(0.55),B.h.af(0.08),B.v],y.O),u,u).te(new A.z(0,0,0+x*0.5,0+s*0.2)))
d.ic(t,w)
v=A.b8()
v.r=B.h.af(0.35).gq()
v.c=1.5
v.b=B.bL
d.ld(new A.f(4,4),new A.f(x*0.35,4),v)},
eS(d){return!1}}
C.abZ.prototype={
b3(d,e){var x,w,v,u=e.a,t=e.b,s=[new A.f(u*0.15,t*0.22),new A.f(u*0.82,t*0.18),new A.f(u*0.7,t*0.75)]
for(u=y.O,x=0;x<3;++x){w=s[x]
$.a3()
v=new A.jh(B.co,B.c8,B.dV,B.em,B.cN)
v.sr1(new C.jC(B.J,0.5,B.b6,null,0,A.b([B.h.af(0.12),B.v],u),null,null).te(A.ou(w,40)))
d.m4(w,40,v)}},
eS(d){return!1}}
var z=a.updateTypes(["M(M)"])
C.av2.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:72}
C.aAN.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:72}
C.asl.prototype={
$0(){return A.b4w()},
$S:0}
C.asm.prototype={
$0(){},
$S:0};(function installTearOffs(){var x=a._instance_1u
var w
x(w=C.HK.prototype,"gcf","bV",0)
x(w,"gbZ","bT",0)
x(w,"gci","bU",0)
x(w,"gcu","bS",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.Us,[C.alH,C.alO])
x(A.Fc,[C.jC,C.rb])
x(A.l4,[C.av2,C.aAN])
w(C.HK,A.Hz)
w(C.UT,A.bd)
x(A.X,[C.uK,C.Yj,C.Yi,C.a4M,C.a6j,C.a8h])
x(A.l5,[C.asl,C.asm])
x(A.E9,[C.a4N,C.a6k,C.abZ])})()
A.wH(b.typeUniverse,JSON.parse('{"HK":{"E":[],"aU":["E"],"y":[],"ar":[]},"UT":{"bd":[],"az":[],"c":[]},"uK":{"X":[],"c":[]},"Yj":{"X":[],"c":[]},"Yi":{"X":[],"c":[]},"a4M":{"X":[],"c":[]},"a6j":{"X":[],"c":[]},"a8h":{"X":[],"c":[]},"a4N":{"aj":[]},"a6k":{"aj":[]},"abZ":{"aj":[]}}'))
var y=(function rtii(){var x=A.ab
return{k:x("a0"),G:x("r"),V:x("A<bA>"),O:x("A<r>"),v:x("A<dS>"),s:x("A<m>"),p:x("A<c>"),n:x("A<M>"),H:x("f"),q:x("jC?"),c:x("rb?")}})();(function constants(){var x=a.makeConstList
D.Pv=new A.e5(-0.85,0.2)
D.Pw=new A.e5(0.5,0.38)
D.Px=new A.e5(0.7,0.65)
D.Py=new A.e5(-1.1,-1)
D.PA=new A.e5(0.5,-0.35)
D.Pu=new A.e5(0.55,0.95)
D.U_=new A.r(1,0.4196078431372549,0.3058823529411765,0.07058823529411765,B.i)
D.a76=x([D.U_,B.Tw,B.aV,B.p],y.O)
D.a42=x([0,0.28,0.55,1],y.n)
D.anM=new C.jC(D.Pu,1.45,B.b6,null,0,D.a76,D.a42,null)
D.Qz=new A.bc(null,null,null,null,null,D.anM,B.H)
D.Vx=new A.k8(D.Qz,B.ag,null,null)
D.Xm=new A.W(5.2,5.2,5.2,5.2)
D.Z_=new A.aT(983200,"MaterialIcons",!1)
D.yu=x([0,0.35,1],y.n)
D.a8l=x([0,0.32,0.68,1],y.n)
D.abV=x([0,0.25,0.55,1],y.n)
D.ajU=new A.yW(0.55,null)
D.ajX=new C.Yj(null)
D.akG=new A.f(0,10)
D.akJ=new A.f(0,14)
D.all=new A.f(-3,-4)
D.aEl=new C.a6j(null)
D.anA=new A.jB(0,0,0,0,null,null,D.aEl,null)
D.aE8=new C.a4M(null)
D.anB=new A.jB(0,0,0,0,null,null,D.aE8,null)
D.ajV=new A.yW(1.1,null)
D.anC=new A.jB(0,0,0,0,null,null,D.ajV,null)
D.a82=x([B.h,B.bD,B.aj,B.cC],y.O)
D.ast=new C.rb(B.J,0,6.283185307179586,B.b6,D.a82,null,null)
D.aEP=new C.a8h(null)})()};
(a=>{a["1KOYP5CbujfWOzXaqLiRoXgeytc="]=a.current})($__dart_deferred_initializers__);