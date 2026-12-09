((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,C={akc:function akc(d,e,f,g,h,i,j,k){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=null
_.a=!1},akj:function akj(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=null
_.a=!1},
b63(d,e,f){var x,w,v,u,t,s,r
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b0N(d.a,d.nI(),e.a,e.nI(),f)
w=A.lK(d.d,e.d,f)
w.toString
v=A.a3(d.e,e.e,f)
v.toString
v=Math.max(0,v)
u=f<0.5
t=u?d.f:e.f
s=A.lK(d.r,e.r,f)
r=A.a3(d.w,e.w,f)
r.toString
r=Math.max(0,r)
u=u?d.c:e.c
return new C.jn(w,v,t,s,r,x.a,x.b,u)},
b6M(d,e,f){var x,w,v,u,t,s
if(d==e)return d
if(d==null)return e.b1(f)
if(e==null)return d.b1(1-f)
x=A.b0N(d.a,d.nI(),e.a,e.nI(),f)
w=A.lK(d.d,e.d,f)
w.toString
v=A.a3(d.e,e.e,f)
v.toString
v=Math.max(0,v)
u=A.a3(d.f,e.f,f)
u.toString
u=Math.max(0,u)
t=f<0.5
s=t?d.r:e.r
t=t?d.c:e.c
return new C.qW(w,v,u,s,x.a,x.b,t)},
jn:function jn(d,e,f,g,h,i,j,k){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.a=i
_.b=j
_.c=k},
ats:function ats(d){this.a=d},
qW:function qW(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.a=h
_.b=i
_.c=j},
ayX:function ayX(d){this.a=d},
H3:function H3(d,e,f,g,h,i,j){var _=this
_.cn=d
_.cX=e
_.v=null
_.a6=f
_.au=g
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
TR:function TR(d,e,f,g){var _=this
_.e=d
_.f=e
_.c=f
_.a=g},
bjd(){return new C.un(null)},
un:function un(d){this.a=d},
aqT:function aqT(){},
aqU:function aqU(){},
baA(d){var x=null,w=A.b([new A.bu(0,B.a_,B.h.aY(0.5),B.j,6)],y.V)
return A.ds(x,A.ea(D.XU,B.h,x,d*0.72),B.w,x,x,new A.bt(x,x,x,x,w,D.ar7,B.ik),x,d,x,x,x,x,d)},
Xg:function Xg(d){this.a=d},
Xf:function Xf(d,e){this.c=d
this.a=e},
a3F:function a3F(d){this.a=d},
a58:function a58(d){this.a=d},
a71:function a71(d){this.a=d},
a3G:function a3G(d){this.a=d},
a59:function a59(d){this.a=d},
aaz:function aaz(d){this.a=d}},D,E,F
J=c[1]
A=c[0]
B=c[2]
C=a.updateHolder(c[6],C)
D=c[16]
E=c[11]
F=c[14]
C.akc.prototype={
gR4(){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.z
if(l==null){x=A.b0F(n.e)
w=new Float32Array(A.h_(n.f))
l=n.x
if(l!=null)v=l.j(0,n.c)&&n.y===0
else v=!0
u=n.c
t=n.d
s=n.r
r=n.w
q=u.a
u=u.b
if(v){$.a0()
l=new A.tc()
v=$.bs.cd().Shader
u=A.adz(q,u)
q=A.aYl(w)
s=A.adX(s)
r=r!=null?A.adW(r):m
l.a=A.f9(v,"MakeRadialGradient",[u,t,x,q,s,r==null?m:r,0])
$.aed().jG(n,l,l)
n.z=l}else{$.a0()
v=l.a
l=l.b
p=new A.tc()
o=$.bs.cd().Shader
l=A.adz(v,l)
u=A.adz(q,u)
q=A.aYl(w)
s=A.adX(s)
v=r!=null?A.adW(r):m
if(v==null)v=m
p.a=A.f9(o,"MakeTwoPointConicalGradient",[l,n.y,u,t,x,q,s,v,0])
$.aed().jG(n,p,p)
n.z=p
l=p}}return l}}
C.akj.prototype={
gR4(){var x,w,v,u,t,s,r,q=this,p=q.y
if(p==null){x=A.b0F(q.d)
w=new Float32Array(A.h_(q.e))
$.a0()
p=q.c
v=q.x
u=new A.tc()
t=$.bs.cd().Shader
s=A.aYl(w)
r=A.adX(q.f)
v=v!=null?A.adW(v):null
if(v==null)v=null
u.a=A.f9(t,"MakeSweepGradient",[p.a,p.b,x,s,r,v,0,q.r*180/3.141592653589793,q.w*180/3.141592653589793])
$.aed().jG(q,u,u)
q.y=u
p=u}return p}}
C.jn.prototype={
w0(d,e){var x,w,v=this,u=v.d.a8(e).Cu(d),t=d.geN(),s=v.a,r=v.nI()
v.P6(d,e)
x=v.r
x=x==null?null:x.a8(e).Cu(d)
w=d.geN()
A.b11(s,r)
return new C.akc(u,v.e*t,s,r,v.f,null,x,v.w*w)},
t2(d){return this.w0(d,null)},
b1(d){var x=this,w=x.a,v=A.a8(w).i("am<1,q>")
w=A.Y(new A.am(w,new C.ats(d),v),v.i("aB.E"))
return new C.jn(x.d,x.e,x.f,x.r,x.w,w,x.b,x.c)},
HX(d){var x=this
return new C.jn(x.d,x.e,x.f,x.r,x.w,A.bF(x.a.length,d,!1,y.G),x.b,x.c)},
dP(d,e){if(y.q.b(d))return C.b63(d,this,e)
return this.Lu(d,e)},
dQ(d,e){if(y.q.b(d))return C.b63(this,d,e)
return this.Lv(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.Z(e)!==A.G(x))return!1
return e instanceof C.jn&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&A.cR(e.a,x.a)&&A.cR(e.b,x.b)&&J.d(e.r,x.r)&&e.w===x.w},
gD(d){var x=this,w=A.bR(x.a),v=x.b
v=v==null?null:A.bR(v)
return A.T(x.d,x.e,x.f,x.c,w,v,x.r,x.w,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"radius: "+A.hO(x.e),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.f.k(0))
v=x.r
if(v!=null)w.push("focal: "+v.k(0))
w.push("focalRadius: "+A.hO(x.w))
return"RadialGradient("+B.c.bW(w,", ")+")"}}
C.qW.prototype={
w0(d,e){var x=this,w=x.d.a8(e).Cu(d),v=x.a,u=x.nI()
x.P6(d,e)
A.b11(v,u)
return new C.akj(w,v,u,x.r,x.e,x.f,null)},
b1(d){var x=this,w=x.a,v=A.a8(w).i("am<1,q>")
w=A.Y(new A.am(w,new C.ayX(d),v),v.i("aB.E"))
return new C.qW(x.d,x.e,x.f,x.r,w,x.b,x.c)},
HX(d){var x=this
return new C.qW(x.d,x.e,x.f,x.r,A.bF(x.a.length,d,!1,y.G),x.b,x.c)},
dP(d,e){if(y.c.b(d))return C.b6M(d,this,e)
return this.Lu(d,e)},
dQ(d,e){if(y.c.b(d))return C.b6M(this,d,e)
return this.Lv(d,e)},
j(d,e){var x=this
if(e==null)return!1
if(x===e)return!0
if(J.Z(e)!==A.G(x))return!1
return e instanceof C.qW&&e.d.j(0,x.d)&&e.e===x.e&&e.f===x.f&&e.r===x.r&&A.cR(e.a,x.a)&&A.cR(e.b,x.b)},
gD(d){var x=this,w=A.bR(x.a),v=x.b
v=v==null?null:A.bR(v)
return A.T(x.d,x.e,x.f,x.r,x.c,w,v,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a,B.a)},
k(d){var x=this,w=A.b(["center: "+x.d.k(0),"startAngle: "+A.hO(x.e),"endAngle: "+A.hO(x.f),"colors: "+A.i(x.a)],y.s),v=x.b
if(v!=null)w.push("stops: "+A.i(v))
w.push("tileMode: "+x.r.k(0))
return"SweepGradient("+B.c.bW(w,", ")+")"}}
C.H3.prototype={
sW3(d){if(this.cn===d)return
this.cn=d
this.a9()},
sTw(d){if(this.cX===d)return
this.cX=d
this.a9()},
yU(d){var x=d.b*this.cn,w=d.d*this.cX
return new A.a1(x,x,w,w)},
bU(d){var x,w,v=this,u=v.B$
if(u==null)x=v.Y1(d)
else{w=v.cX
x=u.am(B.b7,d*w,u.gcb())}u=v.cn
return x/u},
bS(d){var x,w,v=this,u=v.B$
if(u==null)x=v.Y_(d)
else{w=v.cX
x=u.am(B.aJ,d*w,u.gbY())}u=v.cn
return x/u},
bT(d){var x,w,v=this,u=v.B$
if(u==null)x=v.Y0(d)
else{w=v.cn
x=u.am(B.bd,d*w,u.gce())}u=v.cX
return x/u},
bR(d){var x,w,v=this,u=v.B$
if(u==null)x=v.XZ(d)
else{w=v.cn
x=u.am(B.bD,d*w,u.gcp())}u=v.cX
return x/u},
dc(d){var x=this.B$
if(x!=null)return d.bK(x.am(B.a0,this.yU(d),x.gcH()))
return d.bK(this.yU(d).bK(B.Y))},
dW(d,e){var x,w,v,u,t=this,s=t.B$
if(s==null)return null
x=t.yU(d)
w=s.f0(x,e)
if(w==null)return null
v=s.am(B.a0,x,s.gcH())
u=t.am(B.a0,d,t.gcH())
return w+t.gCg().jF(y.H.a(u.a5(0,v))).b},
c8(){var x=this,w=x.B$,v=y.k
if(w!=null){w.cS(x.yU(v.a(A.t.prototype.ga0.call(x))),!0)
x.fy=v.a(A.t.prototype.ga0.call(x)).bK(x.B$.gu())
x.zX()}else x.fy=v.a(A.t.prototype.ga0.call(x)).bK(x.yU(v.a(A.t.prototype.ga0.call(x))).bK(B.Y))}}
C.TR.prototype={
ba(d){var x=new C.H3(this.e,this.f,B.P,A.dt(d),null,new A.aW(),A.al())
x.b9()
x.sbH(null)
return x},
bg(d,e){e.sho(B.P)
e.sW3(this.e)
e.sTw(this.f)
e.scl(A.dt(d))}}
C.un.prototype={
F(d){var x=null,w=A.b([new A.bu(4,B.a_,B.bG.aY(0.55),B.j,42),new A.bu(0,B.a_,B.h.aY(0.2),D.ajY,18),new A.bu(0,B.a_,B.p.aY(0.7),D.ajm,28)],y.V),v=y.p
return A.hZ(x,B.aX,A.fI(B.bX,A.b([D.aiB,A.jr(!0,A.cF(A.fG(new A.ci(B.nS,A.ay(A.b([A.cF(A.ds(x,A.nL("imagens/brasao_perfectgestdev.png",B.P,x,x,x,B.bR,B.cU,x,240),B.w,x,x,new A.bt(x,x,x,x,w,x,B.K),x,x,x,x,x,x,x),x,x),B.r,A.k("Refer\xeancia (render 3D)",x,x,x,x,A.cY().$2$color$fontSize(B.cx,11),x,x,x),B.d6,new C.Xf(A.ay(A.b([A.bQ(A.b([A.ch(A.ay(A.b([A.aXs("Perfect Gest Dev",30,4),A.bQ(A.b([A.bax("DEV",22,3.5),B.fF,C.baA(24)],v),B.e1,x,B.k,B.n,0)],v),B.R,B.k,B.n),1),A.hx(x,x,x,A.ea(B.w_,B.h.aY(0.95),x,x),x,x,new C.aqT(),x,x,x,"Voltar ao site")],v),B.A,x,B.k,B.n,0),B.ax,A.k("Amostra v3 \u2014 UI com o mesmo brilho",x,x,x,x,A.cY().$4$color$fontSize$letterSpacing$shadows(B.bH,12,0.5,A.aXw(1)),x,x,x),B.hX,A.bQ(A.b([A.aXs("PLAY",20,3),B.dO,C.baA(20),B.r7,A.ch(A.aXs("Codificando o Amanh\xe3",20,3),1)],v),B.A,x,B.k,B.n,0),B.N,A.k("Cromado com bandas de luz, cobre polido, ouro ambiente e verniz \u2014 mais perto da vividez do badge acima.",x,x,x,x,A.cY().$5$color$fontSize$fontWeight$height$shadows(B.bH.aY(0.95),14,B.aY,1.55,A.aXw(1.2)),x,x,x),F.mT,A.baz(x,"Bot\xe3o cromado envernizado",new C.aqU()),B.cm,A.k("Teste local (8080). Aprovar antes de aplicar ao site completo.",x,x,x,x,A.cY().$3$color$fontSize$fontStyle(B.cx,11,B.vK),x,x,x)],v),B.a1,B.k,B.n),x)],v),B.A,B.k,B.n),x),B.va),x,x),B.af,!0)],v),B.q,B.mW,x),x,x,x)}}
C.Xg.prototype={
F(d){var x=null,w=y.O
return A.fI(B.bX,A.b([D.UI,A.cS(x,new A.bt(x,x,x,x,x,new C.jn(D.OU,0.95,B.b5,x,0,A.b([B.bG.aY(0.42),B.an.aY(0.18),B.v],w),D.xU,x),B.K),B.am),A.cS(x,new A.bt(x,x,x,x,x,new C.jn(D.OP,0.7,B.b5,x,0,A.b([B.h.aY(0.06),B.v],w),x,x),B.K),B.am),new A.cu(B.cT,x,x,new C.TR(1,0.38,A.cS(x,new A.bt(x,x,x,x,x,new A.ez(B.cG,B.cT,B.b5,A.b([B.v,B.bG.aY(0.12),B.p.aY(0.75)],w),B.Ad,x),B.K),B.am),x),x),D.aiy,D.aCJ],y.p),B.q,B.mW,x)}}
C.Xf.prototype={
F(d){var x=null,w=A.bH(22),v=A.b([new A.bu(2,B.a_,B.bG.aY(0.5),B.HE,48),new A.bu(0,B.a_,B.an.aY(0.35),B.jj,28),new A.bu(0,B.a_,B.p.aY(0.85),D.ajj,24)],y.V),u=y.O
return A.ds(x,A.nk(A.bH(18.88),A.fI(B.bX,A.b([A.atg(0,A.cS(x,new A.bt(x,x,x,x,x,new C.jn(D.OQ,1.05,B.b5,x,0,A.b([B.un,D.Tu,B.aX],u),x,x),B.K),B.am)),D.amc,D.amd,A.mt(x,A.cS(x,new A.bt(x,x,x,x,x,new A.ez(B.cG,B.cT,B.b5,A.b([B.h.aY(0.42),B.h.aY(0.16),B.h.aY(0.04),B.v],u),D.aaz,x),B.K),B.am),165,x,0,0,0,x),A.mt(x,A.ds(x,x,B.w,x,x,new A.bt(x,x,x,A.bH(50),x,new C.jn(B.P,0.5,B.b5,x,0,A.b([B.h.aY(0.72),B.h.aY(0.22),B.v],u),D.xU,x),B.K),x,68,x,x,x,x,130),x,x,10,x,6,x),D.amb,A.atg(0,A.cS(x,new A.bt(x,x,x,x,x,new A.ez(D.OS,D.OR,B.b5,A.b([B.h.aY(0.22),B.v,B.v,B.p.aY(0.35)],u),D.a71,x),B.K),B.am)),A.mt(0,A.cS(x,new A.bt(x,x,x,x,x,new A.ez(B.cG,B.cT,B.b5,A.b([B.v,B.p.aY(0.45)],u),x,x),B.K),B.am),90,x,0,0,x,x),new A.a9(B.ve,this.c,x)],y.p),B.q,B.cn,x),B.bw),B.w,x,x,new A.bt(x,x,x,w,v,B.wl,B.K),x,x,x,D.Wq,x,x,x)}}
C.a3F.prototype={
F(d){var x=null
return new A.el(!0,A.h7(x,x,x,new C.a3G(x),B.jK),x)}}
C.a58.prototype={
F(d){var x=null
return new A.el(!0,A.h7(x,x,x,new C.a59(x),B.jK),x)}}
C.a71.prototype={
F(d){var x=null
return new A.el(!0,A.h7(x,x,x,new C.aaz(x),B.jK),x)}}
C.a3G.prototype={
b4(d,e){var x,w,v=new A.f(e.a*0.5,e.b*0.42),u=e.geN()*0.55
for(x=8;x<u;x+=5.5){$.a0()
w=new A.j2(B.cg,B.c0,B.dP,B.ei,B.cK)
w.b=B.bB
w.c=0.9
w.r=B.h.aY(0.028+B.e.ac(x,22)*0.001).gq()
d.m0(v,x,w)}},
eO(d){return!1}}
C.a59.prototype={
b4(d,e){var x,w,v,u=null,t=new A.c9($.a0().r,B.ab,u,u,A.b([],y.v)),s=e.b
t.aL(new A.eP(0,s*0.08))
x=e.a
t.aL(new A.cx(x*0.42,0))
t.aL(new A.cx(0,0))
t.aL(new A.tg())
w=A.b5()
w.sqQ(new A.ez(B.bO,B.dT,B.b5,A.b([B.h.aY(0.55),B.h.aY(0.08),B.v],y.O),u,u).t2(new A.z(0,0,0+x*0.5,0+s*0.2)))
d.i8(t,w)
v=A.b5()
v.r=B.h.aY(0.35).gq()
v.c=1.5
v.b=B.bB
d.l9(new A.f(4,4),new A.f(x*0.35,4),v)},
eO(d){return!1}}
C.aaz.prototype={
b4(d,e){var x,w,v,u=e.a,t=e.b,s=[new A.f(u*0.15,t*0.22),new A.f(u*0.82,t*0.18),new A.f(u*0.7,t*0.75)]
for(u=y.O,x=0;x<3;++x){w=s[x]
$.a0()
v=new A.j2(B.cg,B.c0,B.dP,B.ei,B.cK)
v.sqQ(new C.jn(B.P,0.5,B.b5,null,0,A.b([B.h.aY(0.12),B.v],u),null,null).t2(A.od(w,40)))
d.m0(w,40,v)}},
eO(d){return!1}}
var z=a.updateTypes(["L(L)"])
C.ats.prototype={
$1(d){var x=A.M(null,d,this.a)
x.toString
return x},
$S:67}
C.ayX.prototype={
$1(d){var x=A.M(null,d,this.a)
x.toString
return x},
$S:67}
C.aqT.prototype={
$0(){return E.baB()},
$S:0}
C.aqU.prototype={
$0(){},
$S:0};(function installTearOffs(){var x=a._instance_1u
var w
x(w=C.H3.prototype,"gcb","bU",0)
x(w,"gbY","bS",0)
x(w,"gce","bT",0)
x(w,"gcp","bR",0)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(A.Tr,[C.akc,C.akj])
x(A.EB,[C.jn,C.qW])
x(A.kV,[C.ats,C.ayX])
w(C.H3,A.GU)
w(C.TR,A.ba)
x(A.a_,[C.un,C.Xg,C.Xf,C.a3F,C.a58,C.a71])
x(A.lR,[C.aqT,C.aqU])
x(A.Dz,[C.a3G,C.a59,C.aaz])})()
A.wf(b.typeUniverse,JSON.parse('{"H3":{"C":[],"aP":["C"],"t":[],"aq":[]},"TR":{"ba":[],"av":[],"e":[]},"un":{"a_":[],"e":[]},"Xg":{"a_":[],"e":[]},"Xf":{"a_":[],"e":[]},"a3F":{"a_":[],"e":[]},"a58":{"a_":[],"e":[]},"a71":{"a_":[],"e":[]},"a3G":{"ak":[]},"a59":{"ak":[]},"aaz":{"ak":[]}}'))
var y=(function rtii(){var x=A.ac
return{k:x("a1"),G:x("q"),V:x("A<bu>"),O:x("A<q>"),v:x("A<dJ>"),s:x("A<m>"),p:x("A<e>"),n:x("A<L>"),H:x("f"),q:x("jn?"),c:x("qW?")}})();(function constants(){var x=a.makeConstList
D.OP=new A.dW(-0.85,0.2)
D.OQ=new A.dW(0.5,0.38)
D.OR=new A.dW(0.7,0.65)
D.OS=new A.dW(-1.1,-1)
D.OU=new A.dW(0.5,-0.35)
D.Tu=new A.q(1,0.09411764705882353,0.09411764705882353,0.09411764705882353,B.i)
D.OO=new A.dW(0.55,0.95)
D.Tc=new A.q(1,0.4196078431372549,0.3058823529411765,0.07058823529411765,B.i)
D.a5N=x([D.Tc,B.SJ,B.aX,B.p],y.O)
D.a2G=x([0,0.28,0.55,1],y.n)
D.amn=new C.jn(D.OO,1.45,B.b5,null,0,D.a5N,D.a2G,null)
D.PS=new A.bt(null,null,null,null,null,D.amn,B.K)
D.UI=new A.lY(D.PS,B.am,null,null)
D.Wq=new A.X(5.2,5.2,5.2,5.2)
D.XU=new A.bz(983200,"MaterialIcons",!1)
D.xU=x([0,0.35,1],y.n)
D.a71=x([0,0.32,0.68,1],y.n)
D.aaz=x([0,0.25,0.55,1],y.n)
D.aiy=new A.yq(0.55,null)
D.aiB=new C.Xg(null)
D.ajj=new A.f(0,10)
D.ajm=new A.f(0,14)
D.ajY=new A.f(-3,-4)
D.aCe=new C.a58(null)
D.amb=new A.jm(0,0,0,0,null,null,D.aCe,null)
D.aC1=new C.a3F(null)
D.amc=new A.jm(0,0,0,0,null,null,D.aC1,null)
D.aiz=new A.yq(1.1,null)
D.amd=new A.jm(0,0,0,0,null,null,D.aiz,null)
D.a6I=x([B.h,B.bG,B.an,B.cx],y.O)
D.ar7=new C.qW(B.P,0,6.283185307179586,B.b5,D.a6I,null,null)
D.aCJ=new C.a71(null)})()};
(a=>{a["Xegf1EYtpR3/4uo4LQSpZYyOU24="]=a.current})($__dart_deferred_initializers__);