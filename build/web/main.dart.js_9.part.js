((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={alJ:function alJ(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=null
_.a=!1},alQ:function alQ(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=null
_.a=!1},
b9f(d,e,f){var x,w,v,u,t,s,r
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3U(d.a,d.nQ(),e.a,e.nQ(),f)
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
b9Y(d,e,f){var x,w,v,u,t,s
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b3U(d.a,d.nQ(),e.a,e.nQ(),f)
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
av4:function av4(d){this.a=d},
rc:function rc(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.a=h
_.b=i
_.c=j},
aAP:function aAP(d){this.a=d},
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
UT:function UT(d,e,f,g){var _=this
_.e=d
_.f=e
_.c=f
_.a=g},
bmp(){return new C.uL(null)},
uL:function uL(d){this.a=d},
asn:function asn(){},
aso:function aso(){},
bdN(d){var x=null,w=A.b([new A.bx(0,B.a1,B.h.ae(0.5),B.k,6)],y.V)
return A.d5(x,A.ci(D.Zd,B.h,x,d*0.72),B.u,x,x,new A.b6(x,x,x,x,w,D.asO,B.h9),x,d,x,x,x,x,d)},
Yj:function Yj(d){this.a=d},
Yi:function Yi(d,e){this.c=d
this.a=e},
a4M:function a4M(d){this.a=d},
a6j:function a6j(d){this.a=d},
a8i:function a8i(d){this.a=d},
a4N:function a4N(d){this.a=d},
a6k:function a6k(d){this.a=d},
ac0:function ac0(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[6],C)
D=c[15]
C.alJ.prototype={
gSv(){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.z
if(l==null){x=A.b3M(n.e)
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
l=new A.ty()
v=$.bA.cg().Shader
u=A.af3(q,u)
q=A.b0t(w)
s=A.afq(s)
r=r!=null?A.afp(r):m
l.a=A.fi(v,"MakeRadialGradient",[u,t,x,q,s,r==null?m:r,0])
$.afH().jI(n,l,l)
n.z=l}else{$.a3()
v=l.a
l=l.b
p=new A.ty()
o=$.bA.cg().Shader
l=A.af3(v,l)
u=A.af3(q,u)
q=A.b0t(w)
s=A.afq(s)
v=r!=null?A.afp(r):m
if(v==null)v=m
p.a=A.fi(o,"MakeTwoPointConicalGradient",[l,n.y,u,t,x,q,s,v,0])
$.afH().jI(n,p,p)
n.z=p
l=p}}return l}}
C.alQ.prototype={
gSv(){var x,w,v,u,t,s,r,q=this,p=q.y
if(p==null){x=A.b3M(q.d)
w=new Float32Array(A.h7(q.e))
$.a3()
p=q.c
v=q.x
u=new A.ty()
t=$.bA.cg().Shader
s=A.b0t(w)
r=A.afq(q.f)
v=v!=null?A.afp(v):null
if(v==null)v=null
u.a=A.fi(t,"MakeSweepGradient",[p.a,p.b,x,s,r,v,0,q.r*180/3.141592653589793,q.w*180/3.141592653589793])
$.afH().jI(q,u,u)
q.y=u
p=u}return p}}
C.jD.prototype={
wh(d,e){var x,w,v=this,u=v.d.W(e).CY(d),t=d.geR(),s=v.a,r=v.nQ()
v.Qe(d,e)
x=v.r
x=x==null?null:x.W(e).CY(d)
w=d.geR()
A.b49(s,r)
return new C.alJ(u,v.e*t,s,r,v.f,null,x,v.w*w)},
te(d){return this.wh(d,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.av4(d),v),v.i("aE.E"))
return new C.jD(x.d,x.e,x.f,x.r,x.w,w,x.b,x.c)},
ID(d){var x=this
return new C.jD(x.d,x.e,x.f,x.r,x.w,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.q.b(d))return C.b9f(d,this,e)
return this.MA(d,e)},
dU(d,e){if(y.q.b(d))return C.b9f(this,d,e)
return this.MB(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a0(e)!==A.K(x))return!1
return e instanceof C.jD&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&A.d_(e.a,x.a)&&A.d_(e.b,x.b)&&J.e(e.r,x.r)&&e.w===x.w},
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
wh(d,e){var x=this,w=x.d.W(e).CY(d),v=x.a,u=x.nQ()
x.Qe(d,e)
A.b49(v,u)
return new C.alQ(w,v,u,x.r,x.e,x.f,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.aAP(d),v),v.i("aE.E"))
return new C.rc(x.d,x.e,x.f,x.r,w,x.b,x.c)},
ID(d){var x=this
return new C.rc(x.d,x.e,x.f,x.r,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.c.b(d))return C.b9Y(d,this,e)
return this.MA(d,e)},
dU(d,e){if(y.c.b(d))return C.b9Y(this,d,e)
return this.MB(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a0(e)!==A.K(x))return!1
return e instanceof C.rc&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&e.r===x.r&&A.d_(e.a,x.a)&&A.d_(e.b,x.b)},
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
return w+t.gCG().jH(y.H.a(u.a9(0,v))).b},
c5(){var x=this,w=x.B$,v=y.k
if(w!=null){w.cT(x.zh(v.a(A.y.prototype.ga0.call(x))),!0)
x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.B$.gt())
x.Ak()}else x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.zh(v.a(A.y.prototype.ga0.call(x))).bK(B.a_))}}
C.UT.prototype={
ba(d){var x=new C.HN(this.e,this.f,B.J,A.dn(d),null,new A.aY(),A.an())
x.b8()
x.sbF(null)
return x},
be(d,e){e.sfW(B.J)
e.sYL(this.e)
e.sVj(this.f)
e.sck(A.dn(d))}}
C.uL.prototype={
A(d){var x=null,w=A.b([new A.bx(4,B.a1,B.bE.ae(0.55),B.k,42),new A.bx(0,B.a1,B.h.ae(0.2),D.alF,18),new A.bx(0,B.a1,B.p.ae(0.7),D.al2,28)],y.V),v=y.p
return A.fN(x,B.aW,A.eZ(B.bO,A.b([D.akg,A.hP(!0,A.cu(A.ev(new A.ck(B.oe,A.af(A.b([A.cu(A.d5(x,A.o_("imagens/brasao_perfectgestdev.png",B.J,x,x,x,B.bv,B.cp,x,240),B.u,x,x,new A.b6(x,x,x,x,w,x,B.H),x,x,x,x,x,x,x),x,x),B.r,A.j("Refer\xeancia (render 3D)",x,x,x,x,A.bo().$2$color$fontSize(B.cD,11),x,x,x),B.dd,new C.Yi(A.af(A.b([A.bq(A.b([A.c1(A.af(A.b([A.b_u("Perfect Gest Dev",30,4),A.bq(A.b([A.bdL("DEV",22,3.5),B.eV,C.bdN(24)],v),B.e7,x,B.j,B.l,0)],v),B.G,B.j,B.l),1),A.dP(!1,x,x,x,A.ci(B.q_,B.h.ae(0.95),x,x),x,x,new C.asn(),x,x,x,"Voltar ao site")],v),B.z,x,B.j,B.l,0),B.a9,A.j("Amostra v3 \u2014 UI com o mesmo brilho",x,x,x,x,A.bo().$4$color$fontSize$letterSpacing$shadows(B.bF,12,0.5,A.b_y(1)),x,x,x),B.bM,A.bq(A.b([A.b_u("PLAY",20,3),B.cL,C.bdN(20),B.k_,A.c1(A.b_u("Codificando o Amanh\xe3",20,3),1)],v),B.z,x,B.j,B.l,0),B.K,A.j("Cromado com bandas de luz, cobre polido, ouro ambiente e verniz \u2014 mais perto da vividez do badge acima.",x,x,x,x,A.bo().$5$color$fontSize$fontWeight$height$shadows(B.bF.ae(0.95),14,B.aN,1.55,A.b_y(1.2)),x,x,x),B.eW,A.bdM(x,"Bot\xe3o cromado envernizado",new C.aso()),B.bm,A.j("Teste local (8080). Aprovar antes de aplicar ao site completo.",x,x,x,x,A.bo().$3$color$fontSize$fontStyle(B.cD,11,B.dN),x,x,x)],v),B.O,B.j,B.l),x)],v),B.z,B.j,B.l),x),x,B.vC,B.a7),x,x),!1,B.ae,!0)],v),B.t,B.ni,x),x,x,x,x)}}
C.Yj.prototype={
A(d){var x=null,w=y.O
return A.eZ(B.bO,A.b([D.VF,A.cv(x,new A.b6(x,x,x,x,x,new C.jD(D.PF,0.95,B.b6,x,0,A.b([B.bE.ae(0.42),B.aj.ae(0.18),B.v],w),D.yy,x),B.H),B.ab),A.cv(x,new A.b6(x,x,x,x,x,new C.jD(D.PA,0.7,B.b6,x,0,A.b([B.h.ae(0.06),B.v],w),x,x),B.H),B.ab),new A.cj(B.cZ,x,x,new C.UT(1,0.38,A.cv(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.v,B.bE.ae(0.12),B.p.ae(0.75)],w),B.AS,x),B.H),B.ab),x),x),D.akd,D.aFf],y.p),B.t,B.ni,x)}}
C.Yi.prototype={
A(d){var x=null,w=A.be(22),v=A.b([new A.bx(2,B.a1,B.bE.ae(0.5),B.Ii,48),new A.bx(0,B.a1,B.aj.ae(0.35),B.hX,28),new A.bx(0,B.a1,B.p.ae(0.85),D.al_,24)],y.V),u=y.O
return A.d5(x,A.l2(A.be(18.88),A.eZ(B.bO,A.b([A.auT(0,A.cv(x,new A.b6(x,x,x,x,x,new C.jD(D.PB,1.05,B.b6,x,0,A.b([B.uK,B.uG,B.aW],u),x,x),B.H),B.ab)),D.anW,D.anX,A.ic(x,A.cv(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.h.ae(0.42),B.h.ae(0.16),B.h.ae(0.04),B.v],u),D.acb,x),B.H),B.ab),165,x,0,0,0,x),A.ic(x,A.d5(x,x,B.u,x,x,new A.b6(x,x,x,A.be(50),x,new C.jD(B.J,0.5,B.b6,x,0,A.b([B.h.ae(0.72),B.h.ae(0.22),B.v],u),D.yy,x),B.H),x,68,x,x,x,x,130),x,x,10,x,6,x),D.anV,A.auT(0,A.cv(x,new A.b6(x,x,x,x,x,new A.eH(D.PD,D.PC,B.b6,A.b([B.h.ae(0.22),B.v,B.v,B.p.ae(0.35)],u),D.a8C,x),B.H),B.ab)),A.ic(0,A.cv(x,new A.b6(x,x,x,x,x,new A.eH(B.cm,B.cZ,B.b6,A.b([B.v,B.p.ae(0.45)],u),x,x),B.H),B.ab),90,x,0,0,x,x),new A.Z(B.vF,this.c,x)],y.p),B.t,B.c0,x),B.bs),B.u,x,x,new A.b6(x,x,x,w,v,B.x_,B.H),x,x,x,D.Xx,x,x,x)}}
C.a4M.prototype={
A(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.a4N(x),B.jZ),x)}}
C.a6j.prototype={
A(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.a6k(x),B.jZ),x)}}
C.a8i.prototype={
A(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.ac0(x),B.jZ),x)}}
C.a4N.prototype={
b3(d,e){var x,w,v=new A.f(e.a*0.5,e.b*0.42),u=e.geR()*0.55
for(x=8;x<u;x+=5.5){$.a3()
w=new A.ji(B.co,B.c8,B.dW,B.en,B.cP)
w.b=B.bL
w.c=0.9
w.r=B.h.ae(0.028+B.e.ac(x,22)*0.001).gq()
d.m4(v,x,w)}},
eS(d){return!1}}
C.a6k.prototype={
b3(d,e){var x,w,v,u=null,t=new A.ch($.a3().r,B.af,u,u,A.b([],y.v)),s=e.b
t.aM(new A.eW(0,s*0.08))
x=e.a
t.aM(new A.cC(x*0.42,0))
t.aM(new A.cC(0,0))
t.aM(new A.tC())
w=A.b9()
w.sr2(new A.eH(B.bh,B.dE,B.b6,A.b([B.h.ae(0.55),B.h.ae(0.08),B.v],y.O),u,u).te(new A.z(0,0,0+x*0.5,0+s*0.2)))
d.ic(t,w)
v=A.b9()
v.r=B.h.ae(0.35).gq()
v.c=1.5
v.b=B.bL
d.ld(new A.f(4,4),new A.f(x*0.35,4),v)},
eS(d){return!1}}
C.ac0.prototype={
b3(d,e){var x,w,v,u=e.a,t=e.b,s=[new A.f(u*0.15,t*0.22),new A.f(u*0.82,t*0.18),new A.f(u*0.7,t*0.75)]
for(u=y.O,x=0;x<3;++x){w=s[x]
$.a3()
v=new A.ji(B.co,B.c8,B.dW,B.en,B.cP)
v.sr2(new C.jD(B.J,0.5,B.b6,null,0,A.b([B.h.ae(0.12),B.v],u),null,null).te(A.ou(w,40)))
d.m4(w,40,v)}},
eS(d){return!1}}
var z=a.updateTypes(["M(M)"])
C.av4.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:72}
C.aAP.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:72}
C.asn.prototype={
$0(){return A.b4B()},
$S:0}
C.aso.prototype={
$0(){},
$S:0};(function installTearOffs(){var x=a._instance_1u
var w
x(w=C.HN.prototype,"gcf","bV",0)
x(w,"gbZ","bT",0)
x(w,"gci","bU",0)
x(w,"gcu","bS",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.Ut,[C.alJ,C.alQ])
x(A.Ff,[C.jD,C.rc])
x(A.l4,[C.av4,C.aAP])
w(C.HN,A.HC)
w(C.UT,A.bd)
x(A.X,[C.uL,C.Yj,C.Yi,C.a4M,C.a6j,C.a8i])
x(A.l5,[C.asn,C.aso])
x(A.Eb,[C.a4N,C.a6k,C.ac0])})()
A.wI(b.typeUniverse,JSON.parse('{"HN":{"E":[],"aU":["E"],"y":[],"ar":[]},"UT":{"bd":[],"az":[],"c":[]},"uL":{"X":[],"c":[]},"Yj":{"X":[],"c":[]},"Yi":{"X":[],"c":[]},"a4M":{"X":[],"c":[]},"a6j":{"X":[],"c":[]},"a8i":{"X":[],"c":[]},"a4N":{"aj":[]},"a6k":{"aj":[]},"ac0":{"aj":[]}}'))
var y=(function rtii(){var x=A.ab
return{k:x("a1"),G:x("r"),V:x("A<bx>"),O:x("A<r>"),v:x("A<dS>"),s:x("A<m>"),p:x("A<c>"),n:x("A<M>"),H:x("f"),q:x("jD?"),c:x("rc?")}})();(function constants(){var x=a.makeConstList
D.PA=new A.e6(-0.85,0.2)
D.PB=new A.e6(0.5,0.38)
D.PC=new A.e6(0.7,0.65)
D.PD=new A.e6(-1.1,-1)
D.PF=new A.e6(0.5,-0.35)
D.Pz=new A.e6(0.55,0.95)
D.U5=new A.r(1,0.4196078431372549,0.3058823529411765,0.07058823529411765,B.i)
D.a7n=x([D.U5,B.iJ,B.aW,B.p],y.O)
D.a4i=x([0,0.28,0.55,1],y.n)
D.ao6=new C.jD(D.Pz,1.45,B.b6,null,0,D.a7n,D.a4i,null)
D.QE=new A.b6(null,null,null,null,null,D.ao6,B.H)
D.VF=new A.k9(D.QE,B.ab,null,null)
D.Xx=new A.W(5.2,5.2,5.2,5.2)
D.Zd=new A.aQ(983200,"MaterialIcons",!1)
D.yy=x([0,0.35,1],y.n)
D.a8C=x([0,0.32,0.68,1],y.n)
D.acb=x([0,0.25,0.55,1],y.n)
D.akd=new A.yY(0.55,null)
D.akg=new C.Yj(null)
D.al_=new A.f(0,10)
D.al2=new A.f(0,14)
D.alF=new A.f(-3,-4)
D.aEL=new C.a6j(null)
D.anV=new A.jC(0,0,0,0,null,null,D.aEL,null)
D.aEy=new C.a4M(null)
D.anW=new A.jC(0,0,0,0,null,null,D.aEy,null)
D.ake=new A.yY(1.1,null)
D.anX=new A.jC(0,0,0,0,null,null,D.ake,null)
D.a8j=x([B.h,B.bE,B.aj,B.cD],y.O)
D.asO=new C.rc(B.J,0,6.283185307179586,B.b6,D.a8j,null,null)
D.aFf=new C.a8i(null)})()};
(a=>{a["EfS6Zzig7TSwd7KSeWnihtQP4Mc="]=a.current})($__dart_deferred_initializers__);