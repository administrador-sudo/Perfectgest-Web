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
UU:function UU(d,e,f,g){var _=this
_.e=d
_.f=e
_.c=f
_.a=g},
bmq(){return new C.uK(null)},
uK:function uK(d){this.a=d},
asm:function asm(){},
asn:function asn(){},
bdN(d){var x=null,w=A.b([new A.bA(0,B.a2,B.h.af(0.5),B.k,6)],y.V)
return A.d4(x,A.ci(D.Z_,B.h,x,d*0.72),B.u,x,x,new A.bc(x,x,x,x,w,D.asu,B.h7),x,d,x,x,x,x,d)},
Yk:function Yk(d){this.a=d},
Yj:function Yj(d,e){this.c=d
this.a=e},
a4N:function a4N(d){this.a=d},
a6k:function a6k(d){this.a=d},
a8j:function a8j(d){this.a=d},
a4O:function a4O(d){this.a=d},
a6l:function a6l(d){this.a=d},
ac_:function ac_(d){this.a=d}},D
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[6],C)
D=c[15]
C.alI.prototype={
gSt(){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.z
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
v=$.bz.cg().Shader
u=A.af2(q,u)
q=A.b0t(w)
s=A.afp(s)
r=r!=null?A.afo(r):m
l.a=A.fi(v,"MakeRadialGradient",[u,t,x,q,s,r==null?m:r,0])
$.afG().jI(n,l,l)
n.z=l}else{$.a3()
v=l.a
l=l.b
p=new A.ty()
o=$.bz.cg().Shader
l=A.af2(v,l)
u=A.af2(q,u)
q=A.b0t(w)
s=A.afp(s)
v=r!=null?A.afo(r):m
if(v==null)v=m
p.a=A.fi(o,"MakeTwoPointConicalGradient",[l,n.y,u,t,x,q,s,v,0])
$.afG().jI(n,p,p)
n.z=p
l=p}}return l}}
C.alP.prototype={
gSt(){var x,w,v,u,t,s,r,q=this,p=q.y
if(p==null){x=A.b3M(q.d)
w=new Float32Array(A.h7(q.e))
$.a3()
p=q.c
v=q.x
u=new A.ty()
t=$.bz.cg().Shader
s=A.b0t(w)
r=A.afp(q.f)
v=v!=null?A.afo(v):null
if(v==null)v=null
u.a=A.fi(t,"MakeSweepGradient",[p.a,p.b,x,s,r,v,0,q.r*180/3.141592653589793,q.w*180/3.141592653589793])
$.afG().jI(q,u,u)
q.y=u
p=u}return p}}
C.jD.prototype={
wh(d,e){var x,w,v=this,u=v.d.W(e).CS(d),t=d.geR(),s=v.a,r=v.nQ()
v.Qc(d,e)
x=v.r
x=x==null?null:x.W(e).CS(d)
w=d.geR()
A.b49(s,r)
return new C.alI(u,v.e*t,s,r,v.f,null,x,v.w*w)},
te(d){return this.wh(d,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.av3(d),v),v.i("aE.E"))
return new C.jD(x.d,x.e,x.f,x.r,x.w,w,x.b,x.c)},
Iy(d){var x=this
return new C.jD(x.d,x.e,x.f,x.r,x.w,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.q.b(d))return C.b9f(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.q.b(d))return C.b9f(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a_(e)!==A.K(x))return!1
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
wh(d,e){var x=this,w=x.d.W(e).CS(d),v=x.a,u=x.nQ()
x.Qc(d,e)
A.b49(v,u)
return new C.alP(w,v,u,x.r,x.e,x.f,null)},
b1(d){var x=this,w=x.a,v=A.a9(w).i("am<1,r>")
w=A.a2(new A.am(w,new C.aAO(d),v),v.i("aE.E"))
return new C.rc(x.d,x.e,x.f,x.r,w,x.b,x.c)},
Iy(d){var x=this
return new C.rc(x.d,x.e,x.f,x.r,A.bL(x.a.length,d,!1,y.G),x.b,x.c)},
dT(d,e){if(y.c.b(d))return C.b9Y(d,this,e)
return this.My(d,e)},
dU(d,e){if(y.c.b(d))return C.b9Y(this,d,e)
return this.Mz(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.a_(e)!==A.K(x))return!1
return e instanceof C.rc&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&e.r===x.r&&A.cZ(e.a,x.a)&&A.cZ(e.b,x.b)},
gE(d){var x=this,w=A.bV(x.a),v=x.b
v=v==null?null:A.bV(v)
return A.U(x.d,x.e,x.f,x.r,x.c,w,v,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"startAngle: "+A.hZ(x.e),"endAngle: "+A.hZ(x.f),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.r.k(0))
return"SweepGradient("+B.c.bX(w,", ")+")"}}
C.HK.prototype={
sYC(d){if(this.cr===d)return
this.cr=d
this.aa()},
sVj(d){if(this.cZ===d)return
this.cZ=d
this.aa()},
zh(d){var x=d.b*this.cr,w=d.d*this.cZ
return new A.a0(x,x,w,w)},
bV(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_A(d)
else{w=v.cZ
x=u.am(B.bb,d*w,u.gcf())}u=v.cr
return x/u},
bT(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_y(d)
else{w=v.cZ
x=u.am(B.aL,d*w,u.gbZ())}u=v.cr
return x/u},
bU(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_z(d)
else{w=v.cr
x=u.am(B.bg,d*w,u.gci())}u=v.cZ
return x/u},
bS(d){var x,w,v=this,u=v.A$
if(u==null)x=v.a_x(d)
else{w=v.cr
x=u.am(B.bM,d*w,u.gcu())}u=v.cZ
return x/u},
dd(d){var x=this.A$
if(x!=null)return d.bK(x.am(B.a1,this.zh(d),x.gcI()))
return d.bK(this.zh(d).bK(B.a_))},
dS(d,e){var x,w,v,u,t=this,s=t.A$
if(s==null)return null
x=t.zh(d)
w=s.eP(x,e)
if(w==null)return null
v=s.am(B.a1,x,s.gcI())
u=t.am(B.a1,d,t.gcI())
return w+t.gCB().jH(y.H.a(u.a9(0,v))).b},
c6(){var x=this,w=x.A$,v=y.k
if(w!=null){w.cT(x.zh(v.a(A.y.prototype.ga0.call(x))),!0)
x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.A$.gt())
x.Aj()}else x.fy=v.a(A.y.prototype.ga0.call(x)).bK(x.zh(v.a(A.y.prototype.ga0.call(x))).bK(B.a_))}}
C.UU.prototype={
ba(d){var x=new C.HK(this.e,this.f,B.J,A.dm(d),null,new A.aY(),A.an())
x.b8()
x.sbF(null)
return x},
be(d,e){e.sfW(B.J)
e.sYC(this.e)
e.sVj(this.f)
e.sck(A.dm(d))}}
C.uK.prototype={
B(d){var x=null,w=A.b([new A.bA(4,B.a2,B.bD.af(0.55),B.k,42),new A.bA(0,B.a2,B.h.af(0.2),D.alm,18),new A.bA(0,B.a2,B.p.af(0.7),D.akK,28)],y.V),v=y.p
return A.fN(x,B.aV,A.eZ(B.bN,A.b([D.ajY,A.hP(!0,A.cx(A.ev(new A.cj(B.oa,A.af(A.b([A.cx(A.d4(x,A.o_("imagens/brasao_perfectgestdev.png",B.J,x,x,x,B.bH,B.cM,x,240),B.u,x,x,new A.bc(x,x,x,x,w,x,B.H),x,x,x,x,x,x,x),x,x),B.r,A.j("Refer\xeancia (render 3D)",x,x,x,x,A.bo().$2$color$fontSize(B.cC,11),x,x,x),B.dc,new C.Yj(A.af(A.b([A.bw(A.b([A.c3(A.af(A.b([A.b_v("Perfect Gest Dev",30,4),A.bw(A.b([A.bdL("DEV",22,3.5),B.eV,C.bdN(24)],v),B.e6,x,B.j,B.l,0)],v),B.G,B.j,B.l),1),A.dP(!1,x,x,x,A.ci(B.pX,B.h.af(0.95),x,x),x,x,new C.asm(),x,x,x,"Voltar ao site")],v),B.z,x,B.j,B.l,0),B.a9,A.j("Amostra v3 \u2014 UI com o mesmo brilho",x,x,x,x,A.bo().$4$color$fontSize$letterSpacing$shadows(B.bE,12,0.5,A.b_z(1)),x,x,x),B.bS,A.bw(A.b([A.b_v("PLAY",20,3),B.db,C.bdN(20),B.jY,A.c3(A.b_v("Codificando o Amanh\xe3",20,3),1)],v),B.z,x,B.j,B.l,0),B.L,A.j("Cromado com bandas de luz, cobre polido, ouro ambiente e verniz \u2014 mais perto da vividez do badge acima.",x,x,x,x,A.bo().$5$color$fontSize$fontWeight$height$shadows(B.bE.af(0.95),14,B.aN,1.55,A.b_z(1.2)),x,x,x),B.eW,A.bdM(x,"Bot\xe3o cromado envernizado",new C.asn()),B.bs,A.j("Teste local (8080). Aprovar antes de aplicar ao site completo.",x,x,x,x,A.bo().$3$color$fontSize$fontStyle(B.cC,11,B.dM),x,x,x)],v),B.R,B.j,B.l),x)],v),B.z,B.j,B.l),x),x,B.vA,B.a7),x,x),!1,B.ac,!0)],v),B.t,B.ne,x),x,x,x,x)}}
C.Yk.prototype={
B(d){var x=null,w=y.O
return A.eZ(B.bN,A.b([D.Vx,A.cB(x,new A.bc(x,x,x,x,x,new C.jD(D.PA,0.95,B.b8,x,0,A.b([B.bD.af(0.42),B.aj.af(0.18),B.v],w),D.yv,x),B.H),B.ag),A.cB(x,new A.bc(x,x,x,x,x,new C.jD(D.Pv,0.7,B.b8,x,0,A.b([B.h.af(0.06),B.v],w),x,x),B.H),B.ag),new A.cq(B.cX,x,x,new C.UU(1,0.38,A.cB(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b8,A.b([B.v,B.bD.af(0.12),B.p.af(0.75)],w),B.AP,x),B.H),B.ag),x),x),D.ajV,D.aEN],y.p),B.t,B.ne,x)}}
C.Yj.prototype={
B(d){var x=null,w=A.bi(22),v=A.b([new A.bA(2,B.a2,B.bD.af(0.5),B.If,48),new A.bA(0,B.a2,B.aj.af(0.35),B.jv,28),new A.bA(0,B.a2,B.p.af(0.85),D.akH,24)],y.V),u=y.O
return A.d4(x,A.l2(A.bi(18.88),A.eZ(B.bN,A.b([A.auS(0,A.cB(x,new A.bc(x,x,x,x,x,new C.jD(D.Pw,1.05,B.b8,x,0,A.b([B.uJ,B.uF,B.aV],u),x,x),B.H),B.ag)),D.anC,D.anD,A.ic(x,A.cB(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b8,A.b([B.h.af(0.42),B.h.af(0.16),B.h.af(0.04),B.v],u),D.abX,x),B.H),B.ag),165,x,0,0,0,x),A.ic(x,A.d4(x,x,B.u,x,x,new A.bc(x,x,x,A.bi(50),x,new C.jD(B.J,0.5,B.b8,x,0,A.b([B.h.af(0.72),B.h.af(0.22),B.v],u),D.yv,x),B.H),x,68,x,x,x,x,130),x,x,10,x,6,x),D.anB,A.auS(0,A.cB(x,new A.bc(x,x,x,x,x,new A.eH(D.Py,D.Px,B.b8,A.b([B.h.af(0.22),B.v,B.v,B.p.af(0.35)],u),D.a8m,x),B.H),B.ag)),A.ic(0,A.cB(x,new A.bc(x,x,x,x,x,new A.eH(B.cm,B.cX,B.b8,A.b([B.v,B.p.af(0.45)],u),x,x),B.H),B.ag),90,x,0,0,x,x),new A.a1(B.vD,this.c,x)],y.p),B.t,B.c0,x),B.bq),B.u,x,x,new A.bc(x,x,x,w,v,B.wX,B.H),x,x,x,D.Xm,x,x,x)}}
C.a4N.prototype={
B(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.a4O(x),B.jX),x)}}
C.a6k.prototype={
B(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.a6l(x),B.jX),x)}}
C.a8j.prototype={
B(d){var x=null
return new A.es(!0,A.hg(x,x,x,new C.ac_(x),B.jX),x)}}
C.a4O.prototype={
b3(d,e){var x,w,v=new A.f(e.a*0.5,e.b*0.42),u=e.geR()*0.55
for(x=8;x<u;x+=5.5){$.a3()
w=new A.ji(B.co,B.c8,B.dV,B.em,B.cN)
w.b=B.bL
w.c=0.9
w.r=B.h.af(0.028+B.e.ad(x,22)*0.001).gq()
d.m4(v,x,w)}},
eS(d){return!1}}
C.a6l.prototype={
b3(d,e){var x,w,v,u=null,t=new A.ch($.a3().r,B.ad,u,u,A.b([],y.v)),s=e.b
t.aM(new A.eW(0,s*0.08))
x=e.a
t.aM(new A.cD(x*0.42,0))
t.aM(new A.cD(0,0))
t.aM(new A.tC())
w=A.b8()
w.sr1(new A.eH(B.bB,B.dD,B.b8,A.b([B.h.af(0.55),B.h.af(0.08),B.v],y.O),u,u).te(new A.z(0,0,0+x*0.5,0+s*0.2)))
d.ic(t,w)
v=A.b8()
v.r=B.h.af(0.35).gq()
v.c=1.5
v.b=B.bL
d.ld(new A.f(4,4),new A.f(x*0.35,4),v)},
eS(d){return!1}}
C.ac_.prototype={
b3(d,e){var x,w,v,u=e.a,t=e.b,s=[new A.f(u*0.15,t*0.22),new A.f(u*0.82,t*0.18),new A.f(u*0.7,t*0.75)]
for(u=y.O,x=0;x<3;++x){w=s[x]
$.a3()
v=new A.ji(B.co,B.c8,B.dV,B.em,B.cN)
v.sr1(new C.jD(B.J,0.5,B.b8,null,0,A.b([B.h.af(0.12),B.v],u),null,null).te(A.ou(w,40)))
d.m4(w,40,v)}},
eS(d){return!1}}
var z=a.updateTypes(["M(M)"])
C.av3.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:66}
C.aAO.prototype={
$1(d){var x=A.N(null,d,this.a)
x.toString
return x},
$S:66}
C.asm.prototype={
$0(){return A.b4B()},
$S:0}
C.asn.prototype={
$0(){},
$S:0};(function installTearOffs(){var x=a._instance_1u
var w
x(w=C.HK.prototype,"gcf","bV",0)
x(w,"gbZ","bT",0)
x(w,"gci","bU",0)
x(w,"gcu","bS",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.Ut,[C.alI,C.alP])
x(A.Fc,[C.jD,C.rc])
x(A.l4,[C.av3,C.aAO])
w(C.HK,A.Hz)
w(C.UU,A.bd)
x(A.X,[C.uK,C.Yk,C.Yj,C.a4N,C.a6k,C.a8j])
x(A.l5,[C.asm,C.asn])
x(A.E9,[C.a4O,C.a6l,C.ac_])})()
A.wH(b.typeUniverse,JSON.parse('{"HK":{"E":[],"aU":["E"],"y":[],"ar":[]},"UU":{"bd":[],"az":[],"c":[]},"uK":{"X":[],"c":[]},"Yk":{"X":[],"c":[]},"Yj":{"X":[],"c":[]},"a4N":{"X":[],"c":[]},"a6k":{"X":[],"c":[]},"a8j":{"X":[],"c":[]},"a4O":{"aj":[]},"a6l":{"aj":[]},"ac_":{"aj":[]}}'))
var y=(function rtii(){var x=A.ab
return{k:x("a0"),G:x("r"),V:x("A<bA>"),O:x("A<r>"),v:x("A<dS>"),s:x("A<m>"),p:x("A<c>"),n:x("A<M>"),H:x("f"),q:x("jD?"),c:x("rc?")}})();(function constants(){var x=a.makeConstList
D.Pv=new A.e6(-0.85,0.2)
D.Pw=new A.e6(0.5,0.38)
D.Px=new A.e6(0.7,0.65)
D.Py=new A.e6(-1.1,-1)
D.PA=new A.e6(0.5,-0.35)
D.Pu=new A.e6(0.55,0.95)
D.U_=new A.r(1,0.4196078431372549,0.3058823529411765,0.07058823529411765,B.i)
D.a77=x([D.U_,B.Tw,B.aV,B.p],y.O)
D.a43=x([0,0.28,0.55,1],y.n)
D.anN=new C.jD(D.Pu,1.45,B.b8,null,0,D.a77,D.a43,null)
D.Qz=new A.bc(null,null,null,null,null,D.anN,B.H)
D.Vx=new A.k8(D.Qz,B.ag,null,null)
D.Xm=new A.W(5.2,5.2,5.2,5.2)
D.Z_=new A.aT(983200,"MaterialIcons",!1)
D.yv=x([0,0.35,1],y.n)
D.a8m=x([0,0.32,0.68,1],y.n)
D.abX=x([0,0.25,0.55,1],y.n)
D.ajV=new A.yW(0.55,null)
D.ajY=new C.Yk(null)
D.akH=new A.f(0,10)
D.akK=new A.f(0,14)
D.alm=new A.f(-3,-4)
D.aEj=new C.a6k(null)
D.anB=new A.jC(0,0,0,0,null,null,D.aEj,null)
D.aE6=new C.a4N(null)
D.anC=new A.jC(0,0,0,0,null,null,D.aE6,null)
D.ajW=new A.yW(1.1,null)
D.anD=new A.jC(0,0,0,0,null,null,D.ajW,null)
D.a83=x([B.h,B.bD,B.aj,B.cC],y.O)
D.asu=new C.rc(B.J,0,6.283185307179586,B.b8,D.a83,null,null)
D.aEN=new C.a8j(null)})()};
(a=>{a["fsdImBOnGZz7z3zrL8cgNYNBl6w="]=a.current})($__dart_deferred_initializers__);