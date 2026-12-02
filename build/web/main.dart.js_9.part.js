((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={alI:function alI(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=null
_.a=!1},alP:function alP(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=null
_.a=!1},
b9c(d,e,f){var x,w,v,u,t,s,r
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3R(d.a,d.nQ(),e.a,e.nQ(),f)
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
return new C.jD(w,v,t,s,r,x.a,x.b,u)},
b9V(d,e,f){var x,w,v,u,t,s
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3R(d.a,d.nQ(),e.a,e.nQ(),f)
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
return new C.rc(w,v,u,s,x.a,x.b,t)},
jD:function jD(d,e,f,g,h,i,j,k){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.a=i
_.b=j
_.c=k},
av3:function av3(d){this.a=d},
rc:function rc(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.a=h
_.b=i
_.c=j},
aAO:function aAO(d){this.a=d},
HN:function HN(d,e,f,g,h,i,j){var _=this
_.cr=d
_.cZ=e
_.v=null
_.a5=f
_.av=g
_.B$=h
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
US:function US(d,e,f,g){var _=this
_.e=d
_.f=e
_.c=f
_.a=g},
bmm(){return new C.uK(null)},
uK:function uK(d){this.a=d},
asm:function asm(){},
asn:function asn(){},
bdK(d){var x=null,w=A.b([new A.bx(0,B.a1,B.h.ad(0.5),B.k,6)],y.V)
return A.d5(x,A.ci(D.Zc,B.h,x,d*0.72),B.u,x,x,new A.b6(x,x,x,x,w,D.asN,B.h9),x,d,x,x,x,x,d)},
Yi:function Yi(d){this.a=d},
Yh:function Yh(d,e){this.c=d
this.a=e},
a4L:function a4L(d){this.a=d},
a6i:function a6i(d){this.a=d},
a8h:function a8h(d){this.a=d},
a4M:function a4M(d){this.a=d},
a6j:function a6j(d){this.a=d},
ac_:function ac_(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[6],C)
D=c[15]
C.alI.prototype={
gSt(){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.z
if(l==null){x=A.b3J(n.e)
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
v=$.bA.cg().Shader
u=A.af2(q,u)
q=A.b0r(w)
s=A.afp(s)
r=r!=null?A.afo(r):m
l.a=A.fi(v,"MakeRadialGradient",[u,t,x,q,s,r==null?m:r,0])
$.afG().jI(n,l,l)
n.z=l}else{$.a3()
v=l.a
l=l.b
p=new A.tx()
o=$.bA.cg().Shader
l=A.af2(v,l)
u=A.af2(q,u)
q=A.b0r(w)
s=A.afp(s)
v=r!=null?A.afo(r):m
if(v==null)v=m
p.a=A.fi(o,"MakeTwoPointConicalGradient",[l,n.y,u,t,x,q,s,v,0])
$.afG().jI(n,p,p)
n.z=p
l=p}}return l}}
C.alP.prototype={
gSt(){var x,w,v,u,t,s,r,q=this,p=q.y
if(p==null){x=A.b3J(q.d)
w=new Float32Array(A.h7(q.e))
$.a3()
p=q.c
v=q.x
u=new A.tx()
t=$.bA.cg().Shader
s=A.b0r(w)
r=A.afp(q.f)
v=v!=null?A.afo(v):null
if(v==null)v=null
u.a=A.fi(t,"MakeSweepGradient",[p.a,p.b,x,s,r,v,0,q.r*180/3.141592653589793,q.w*180/3.141592653589793])
$.afG().jI(q,u,u)
q.y=u
p=u}return p}}
C.jD.prototype={
wh(d,e){var x,w,v=this,u=v.d.W(e).CX(d),t=d.geR(),s=v.a,r=v.nQ()
v.Qc(d,e)
x=v.r
x=x==null?null:x.W(e).CX(d)
w=d.geR()
A.b46(s,r)
return new C.alI(u,v.e*t,s,r,v.f,null,x,v.w*w)},
te(d){return this.wh(d,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.av3(d),v),v.i("aE.E"))
return new C.jD(x.d,x.e,x.f,x.r,x.w,w,x.b,x.c)},
IB(d){var x=this
return new C.jD(x.d,x.e,x.f,x.r,x.w,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.q.b(d))return C.b9c(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.q.b(d))return C.b9c(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a0(e)!==A.K(x))return!1
return e instanceof C.jD&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&A.cZ(e.a,x.a)&&A.cZ(e.b,x.b)&&J.e(e.r,x.r)&&e.w===x.w},
gE(d){var x=this,w=A.bV(x.a),v=x.b
v=v==null?null:A.bV(v)
return A.U(x.d,x.e,x.f,x.c,w,v,x.r,x.w,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"radius: "+A.hZ(x.e),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.f.k(0))
v=x.r
if(v!=null)w.push("focal: "+v.k(0))
w.push("focalRadius: "+A.hZ(x.w))
return"RadialGradient("+B.c.bX(w,", ")+")"}}
C.rc.prototype={
wh(d,e){var x=this,w=x.d.W(e).CX(d),v=x.a,u=x.nQ()
x.Qc(d,e)
A.b46(v,u)
return new C.alP(w,v,u,x.r,x.e,x.f,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.aAO(d),v),v.i("aE.E"))
return new C.rc(x.d,x.e,x.f,x.r,w,x.b,x.c)},
IB(d){var x=this
return new C.rc(x.d,x.e,x.f,x.r,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.c.b(d))return C.b9V(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.c.b(d))return C.b9V(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a0(e)!==A.K(x))return!1
return e instanceof C.rc&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&e.r===x.r&&A.cZ(e.a,x.a)&&A.cZ(e.b,x.b)},
gE(d){var x=this,w=A.bV(x.a),v=x.b
v=v==null?null:A.bV(v)
return A.U(x.d,x.e,x.f,x.r,x.c,w,v,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"startAngle: "+A.hZ(x.e),"endAngle: "+A.hZ(x.f),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.r.k(0))
return"SweepGradient("+B.c.bX(w,", ")+")"}}
C.HN.prototype={
sYL(d){if(this.cr===d)return
this.cr=d
this.aa()},
sVj(d){if(this.cZ===d)return
this.cZ=d
this.aa()},
zh(d){var x=d.b*this.cr,w=d.d*this.cZ
return new A.a1(x,x,w,w)},
bV(d){var x,w,v=this,u=v.B$
if(u==null)x=v.a_J(d)
else{w=v.cZ
x=u.am(B.b9,d*w,u.gcf())}u=v.cr
return x/u},
bT(d){var x,w,v=this,u=v.B$
if(u==null)x=v.a_H(d)
else{w=v.cZ
x=u.am(B.aL,d*w,u.gbZ())}u=v.cr
return x/u},
bU(d){var x,w,v=this,u=v.B$
if(u==null)x=v.a_I(d)
else{w=v.cr
x=u.am(B.bg,d*w,u.gci())}u=v.cZ
return x/u},
bS(d){var x,w,v=this,u=v.B$
if(u==null)x=v.a_G(d)
else{w=v.cr
x=u.am(B.bN,d*w,u.gcu())}u=v.cZ
return x/u},
dd(d){var x=this.B$
if(x!=null)return d.bK(x.am(B.a2,this.zh(d),x.gcG()))
return d.bK(this.zh(d).bK(B.a_))},
dS(d,e){var x,w,v,u,t=this,s=t.B$
if(s==null)return null
x=t.zh(d)
w=s.eP(x,e)
if(w==null)return null
v=s.am(B.a2,x,s.gcG())
u=t.am(B.a2,d,t.gcG())
return w+t.gCF().jH(y.H.a(u.a9(0,v))).b},
c5(){var x=this,w=x.B$,v=y.k
if(w!=null){w.cT(x.zh(v.a(A.y.prototype.ga0.call(x))),!0)
x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.B$.gt())
x.Ak()}else x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.zh(v.a(A.y.prototype.ga0.call(x))).bK(B.a_))}}
C.US.prototype={
ba(d){var x=new C.HN(this.e,this.f,B.J,A.dn(d),null,new A.aY(),A.an())
x.b8()
x.sbF(null)
return x},
be(d,e){e.sfW(B.J)
e.sYL(this.e)
e.sVj(this.f)
e.sck(A.dn(d))}}
C.uK.prototype={
A(d){var x=null,w=A.b([new A.bx(4,B.a1,B.bE.ad(0.55),B.k,42),new A.bx(0,B.a1,B.h.ad(0.2),D.alE,18),new A.bx(0,B.a1,B.p.ad(0.7),D.al1,28)],y.V),v=y.p
return A.fN(x,B.aW,A.eZ(B.bO,A.b([D.akf,A.hP(!0,A.cy(A.ev(new A.cj(B.od,A.af(A.b([A.cy(A.d5(x,A.o_("imagens/brasao_perfectgestdev.png",B.J,x,x,x,B.bz,B.cp,x,240),B.u,x,x,new A.b6(x,x,x,x,w,x,B.H),x,x,x,x,x,x,x),x,x),B.r,A.j("Refer\xeancia (render 3D)",x,x,x,x,A.bo().$2$color$fontSize(B.cD,11),x,x,x),B.dd,new C.Yh(A.af(A.b([A.bq(A.b([A.c1(A.af(A.b([A.b_s("Perfect Gest Dev",30,4),A.bq(A.b([A.bdI("DEV",22,3.5),B.eV,C.bdK(24)],v),B.e7,x,B.j,B.l,0)],v),B.F,B.j,B.l),1),A.dP(!1,x,x,x,A.ci(B.pY,B.h.ad(0.95),x,x),x,x,new C.asm(),x,x,x,"Voltar ao site")],v),B.z,x,B.j,B.l,0),B.a9,A.j("Amostra v3 \u2014 UI com o mesmo brilho",x,x,x,x,A.bo().$4$color$fontSize$letterSpacing$shadows(B.bF,12,0.5,A.b_w(1)),x,x,x),B.bM,A.bq(A.b([A.b_s("PLAY",20,3),B.cL,C.bdK(20),B.k_,A.c1(A.b_s("Codificando o Amanh\xe3",20,3),1)],v),B.z,x,B.j,B.l,0),B.L,A.j("Cromado com bandas de luz, cobre polido, ouro ambiente e verniz \u2014 mais perto da vividez do badge acima.",x,x,x,x,A.bo().$5$color$fontSize$fontWeight$height$shadows(B.bF.ad(0.95),14,B.aN,1.55,A.b_w(1.2)),x,x,x),B.eW,A.bdJ(x,"Bot\xe3o cromado envernizado",new C.asn()),B.bm,A.j("Teste local (8080). Aprovar antes de aplicar ao site completo.",x,x,x,x,A.bo().$3$color$fontSize$fontStyle(B.cD,11,B.dN),x,x,x)],v),B.Q,B.j,B.l),x)],v),B.z,B.j,B.l),x),x,B.vD,B.a7),x,x),!1,B.af,!0)],v),B.t,B.k4,x),x,x,x,x)}}
C.Yi.prototype={
A(d){var x=null,w=y.O
return A.eZ(B.bO,A.b([D.VE,A.cu(x,new A.b6(x,x,x,x,x,new C.jD(D.PG,0.95,B.b6,x,0,A.b([B.bE.ad(0.42),B.ak.ad(0.18),B.v],w),D.yz,x),B.H),B.ac),A.cu(x,new A.b6(x,x,x,x,x,new C.jD(D.PB,0.7,B.b6,x,0,A.b([B.h.ad(0.06),B.v],w),x,x),B.H),B.ac),new A.cm(B.cZ,x,x,new C.US(1,0.38,A.cu(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.v,B.bE.ad(0.12),B.p.ad(0.75)],w),B.AT,x),B.H),B.ac),x),x),D.akc,D.aFe],y.p),B.t,B.k4,x)}}
C.Yh.prototype={
A(d){var x=null,w=A.be(22),v=A.b([new A.bx(2,B.a1,B.bE.ad(0.5),B.Ij,48),new A.bx(0,B.a1,B.ak.ad(0.35),B.hX,28),new A.bx(0,B.a1,B.p.ad(0.85),D.akZ,24)],y.V),u=y.O
return A.d5(x,A.l2(A.be(18.88),A.eZ(B.bO,A.b([A.auS(0,A.cu(x,new A.b6(x,x,x,x,x,new C.jD(D.PC,1.05,B.b6,x,0,A.b([B.uJ,B.uF,B.aW],u),x,x),B.H),B.ac)),D.anV,D.anW,A.ib(x,A.cu(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.h.ad(0.42),B.h.ad(0.16),B.h.ad(0.04),B.v],u),D.aca,x),B.H),B.ac),165,x,0,0,0,x),A.ib(x,A.d5(x,x,B.u,x,x,new A.b6(x,x,x,A.be(50),x,new C.jD(B.J,0.5,B.b6,x,0,A.b([B.h.ad(0.72),B.h.ad(0.22),B.v],u),D.yz,x),B.H),x,68,x,x,x,x,130),x,x,10,x,6,x),D.anU,A.auS(0,A.cu(x,new A.b6(x,x,x,x,x,new A.eH(D.PE,D.PD,B.b6,A.b([B.h.ad(0.22),B.v,B.v,B.p.ad(0.35)],u),D.a8B,x),B.H),B.ac)),A.ib(0,A.cu(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.v,B.p.ad(0.45)],u),x,x),B.H),B.ac),90,x,0,0,x,x),new A.Z(B.vG,this.c,x)],y.p),B.t,B.ca,x),B.bs),B.u,x,x,new A.b6(x,x,x,w,v,B.x0,B.H),x,x,x,D.Xw,x,x,x)}}
C.a4L.prototype={
A(d){var x=null
return new A.es(!0,A.hh(x,x,x,new C.a4M(x),B.jZ),x)}}
C.a6i.prototype={
A(d){var x=null
return new A.es(!0,A.hh(x,x,x,new C.a6j(x),B.jZ),x)}}
C.a8h.prototype={
A(d){var x=null
return new A.es(!0,A.hh(x,x,x,new C.ac_(x),B.jZ),x)}}
C.a4M.prototype={
b3(d,e){var x,w,v=new A.f(e.a*0.5,e.b*0.42),u=e.geR()*0.55
for(x=8;x<u;x+=5.5){$.a3()
w=new A.ji(B.co,B.c7,B.dW,B.en,B.cP)
w.b=B.bL
w.c=0.9
w.r=B.h.ad(0.028+B.e.ac(x,22)*0.001).gq()
d.m4(v,x,w)}},
eS(d){return!1}}
C.a6j.prototype={
b3(d,e){var x,w,v,u=null,t=new A.ch($.a3().r,B.ag,u,u,A.b([],y.v)),s=e.b
t.aM(new A.eW(0,s*0.08))
x=e.a
t.aM(new A.cC(x*0.42,0))
t.aM(new A.cC(0,0))
t.aM(new A.tB())
w=A.b9()
w.sr2(new A.eH(B.bh,B.dE,B.b6,A.b([B.h.ad(0.55),B.h.ad(0.08),B.v],y.O),u,u).te(new A.z(0,0,0+x*0.5,0+s*0.2)))
d.ic(t,w)
v=A.b9()
v.r=B.h.ad(0.35).gq()
v.c=1.5
v.b=B.bL
d.ld(new A.f(4,4),new A.f(x*0.35,4),v)},
eS(d){return!1}}
C.ac_.prototype={
b3(d,e){var x,w,v,u=e.a,t=e.b,s=[new A.f(u*0.15,t*0.22),new A.f(u*0.82,t*0.18),new A.f(u*0.7,t*0.75)]
for(u=y.O,x=0;x<3;++x){w=s[x]
$.a3()
v=new A.ji(B.co,B.c7,B.dW,B.en,B.cP)
v.sr2(new C.jD(B.J,0.5,B.b6,null,0,A.b([B.h.ad(0.12),B.v],u),null,null).te(A.ou(w,40)))
d.m4(w,40,v)}},
eS(d){return!1}}
var z=a.updateTypes(["M(M)"])
C.av3.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:71}
C.aAO.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:71}
C.asm.prototype={
$0(){return A.b4y()},
$S:0}
C.asn.prototype={
$0(){},
$S:0};(function installTearOffs(){var x=a._instance_1u
var w
x(w=C.HN.prototype,"gcf","bV",0)
x(w,"gbZ","bT",0)
x(w,"gci","bU",0)
x(w,"gcu","bS",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.Us,[C.alI,C.alP])
x(A.Ff,[C.jD,C.rc])
x(A.l4,[C.av3,C.aAO])
w(C.HN,A.HC)
w(C.US,A.bd)
x(A.X,[C.uK,C.Yi,C.Yh,C.a4L,C.a6i,C.a8h])
x(A.l5,[C.asm,C.asn])
x(A.Eb,[C.a4M,C.a6j,C.ac_])})()
A.wH(b.typeUniverse,JSON.parse('{"HN":{"E":[],"aU":["E"],"y":[],"ar":[]},"US":{"bd":[],"az":[],"c":[]},"uK":{"X":[],"c":[]},"Yi":{"X":[],"c":[]},"Yh":{"X":[],"c":[]},"a4L":{"X":[],"c":[]},"a6i":{"X":[],"c":[]},"a8h":{"X":[],"c":[]},"a4M":{"aj":[]},"a6j":{"aj":[]},"ac_":{"aj":[]}}'))
var y=(function rtii(){var x=A.ab
return{k:x("a1"),G:x("r"),V:x("A<bx>"),O:x("A<r>"),v:x("A<dS>"),s:x("A<m>"),p:x("A<c>"),n:x("A<M>"),H:x("f"),q:x("jD?"),c:x("rc?")}})();(function constants(){var x=a.makeConstList
D.PB=new A.e6(-0.85,0.2)
D.PC=new A.e6(0.5,0.38)
D.PD=new A.e6(0.7,0.65)
D.PE=new A.e6(-1.1,-1)
D.PG=new A.e6(0.5,-0.35)
D.PA=new A.e6(0.55,0.95)
D.U5=new A.r(1,0.4196078431372549,0.3058823529411765,0.07058823529411765,B.i)
D.a7m=x([D.U5,B.iJ,B.aW,B.p],y.O)
D.a4h=x([0,0.28,0.55,1],y.n)
D.ao5=new C.jD(D.PA,1.45,B.b6,null,0,D.a7m,D.a4h,null)
D.QF=new A.b6(null,null,null,null,null,D.ao5,B.H)
D.VE=new A.k9(D.QF,B.ac,null,null)
D.Xw=new A.W(5.2,5.2,5.2,5.2)
D.Zc=new A.aQ(983200,"MaterialIcons",!1)
D.yz=x([0,0.35,1],y.n)
D.a8B=x([0,0.32,0.68,1],y.n)
D.aca=x([0,0.25,0.55,1],y.n)
D.akc=new A.yW(0.55,null)
D.akf=new C.Yi(null)
D.akZ=new A.f(0,10)
D.al1=new A.f(0,14)
D.alE=new A.f(-3,-4)
D.aEK=new C.a6i(null)
D.anU=new A.jC(0,0,0,0,null,null,D.aEK,null)
D.aEx=new C.a4L(null)
D.anV=new A.jC(0,0,0,0,null,null,D.aEx,null)
D.akd=new A.yW(1.1,null)
D.anW=new A.jC(0,0,0,0,null,null,D.akd,null)
D.a8i=x([B.h,B.bE,B.ak,B.cD],y.O)
D.asN=new C.rc(B.J,0,6.283185307179586,B.b6,D.a8i,null,null)
D.aFe=new C.a8h(null)})()};
(a=>{a["fj3EMtUQPEdDu4TsE46tWGkuOAQ="]=a.current})($__dart_deferred_initializers__);