(function dartProgram(){function copyProperties(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
b[q]=a[q]}}function mixinPropertiesHard(a,b){var s=Object.keys(a)
for(var r=0;r<s.length;r++){var q=s[r]
if(!b.hasOwnProperty(q)){b[q]=a[q]}}}function mixinPropertiesEasy(a,b){Object.assign(b,a)}var z=function(){var s=function(){}
s.prototype={p:{}}
var r=new s()
if(!(Object.getPrototypeOf(r)&&Object.getPrototypeOf(r).p===s.prototype.p))return false
try{if(typeof navigator!="undefined"&&typeof navigator.userAgent=="string"&&navigator.userAgent.indexOf("Chrome/")>=0)return true
if(typeof version=="function"&&version.length==0){var q=version()
if(/^\d+\.\d+\.\d+\.\d+$/.test(q))return true}}catch(p){}return false}()
function inherit(a,b){a.prototype.constructor=a
a.prototype["$i"+a.name]=a
if(b!=null){if(z){Object.setPrototypeOf(a.prototype,b.prototype)
return}var s=Object.create(b.prototype)
copyProperties(a.prototype,s)
a.prototype=s}}function inheritMany(a,b){for(var s=0;s<b.length;s++){inherit(b[s],a)}}function mixinEasy(a,b){mixinPropertiesEasy(b.prototype,a.prototype)
a.prototype.constructor=a}function mixinHard(a,b){mixinPropertiesHard(b.prototype,a.prototype)
a.prototype.constructor=a}function lazy(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){a[b]=d()}a[c]=function(){return this[b]}
return a[b]}}function lazyFinal(a,b,c,d){var s=a
a[b]=s
a[c]=function(){if(a[b]===s){var r=d()
if(a[b]!==s){A.yR(b)}a[b]=r}var q=a[b]
a[c]=function(){return q}
return q}}function makeConstList(a,b){if(b!=null)A.i(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var s=0;s<a.length;++s){convertToFastObject(a[s])}}var y=0
function instanceTearOffGetter(a,b){var s=null
return a?function(c){if(s===null)s=A.pa(b)
return new s(c,this)}:function(){if(s===null)s=A.pa(b)
return new s(this,null)}}function staticTearOffGetter(a){var s=null
return function(){if(s===null)s=A.pa(a).prototype
return s}}var x=0
function tearOffParameters(a,b,c,d,e,f,g,h,i,j){if(typeof h=="number"){h+=x}return{co:a,iS:b,iI:c,rC:d,dV:e,cs:f,fs:g,fT:h,aI:i||0,nDA:j}}function installStaticTearOff(a,b,c,d,e,f,g,h){var s=tearOffParameters(a,true,false,c,d,e,f,g,h,false)
var r=staticTearOffGetter(s)
a[b]=r}function installInstanceTearOff(a,b,c,d,e,f,g,h,i,j){c=!!c
var s=tearOffParameters(a,false,c,d,e,f,g,h,i,!!j)
var r=instanceTearOffGetter(c,s)
a[b]=r}function setOrUpdateInterceptorsByTag(a){var s=v.interceptorsByTag
if(!s){v.interceptorsByTag=a
return}copyProperties(a,s)}function setOrUpdateLeafTags(a){var s=v.leafTags
if(!s){v.leafTags=a
return}copyProperties(a,s)}function updateTypes(a){var s=v.types
var r=s.length
s.push.apply(s,a)
return r}function updateHolder(a,b){copyProperties(b,a)
return a}var hunkHelpers=function(){var s=function(a,b,c,d,e){return function(f,g,h,i){return installInstanceTearOff(f,g,a,b,c,d,[h],i,e,false)}},r=function(a,b,c,d){return function(e,f,g,h){return installStaticTearOff(e,f,a,b,c,[g],h,d)}}
return{inherit:inherit,inheritMany:inheritMany,mixin:mixinEasy,mixinHard:mixinHard,installStaticTearOff:installStaticTearOff,installInstanceTearOff:installInstanceTearOff,_instance_0u:s(0,0,null,["$0"],0),_instance_1u:s(0,1,null,["$1"],0),_instance_2u:s(0,2,null,["$2"],0),_instance_0i:s(1,0,null,["$0"],0),_instance_1i:s(1,1,null,["$1"],0),_instance_2i:s(1,2,null,["$2"],0),_static_0:r(0,null,["$0"],0),_static_1:r(1,null,["$1"],0),_static_2:r(2,null,["$2"],0),makeConstList:makeConstList,lazy:lazy,lazyFinal:lazyFinal,updateHolder:updateHolder,convertToFastObject:convertToFastObject,updateTypes:updateTypes,setOrUpdateInterceptorsByTag:setOrUpdateInterceptorsByTag,setOrUpdateLeafTags:setOrUpdateLeafTags}}()
function initializeDeferredHunk(a){x=v.types.length
a(hunkHelpers,v,w,$)}var J={
pj(a,b,c,d){return{i:a,p:b,e:c,x:d}},
nT(a){var s,r,q,p,o,n="_$dart_js",m=a[v.dispatchPropertyName]
if(m==null)if($.ph==null){A.yh()
m=a[v.dispatchPropertyName]}if(m!=null){s=m.p
if(!1===s)return m.i
if(!0===s)return a
r=Object.getPrototypeOf(a)
if(s===r)return m.i
if(m.e===r)throw A.d(A.qA("Return interceptor for "+A.y(s(a,m))))}q=a.constructor
if(q==null)p=null
else{o=$.mE
if(o==null)o=$.mE=A.nS(n)
p=q[o]}if(p!=null)return p
p=A.yo(a)
if(p!=null)return p
if(typeof a=="function")return B.fg
s=Object.getPrototypeOf(a)
if(s==null)return B.cV
if(s===Object.prototype)return B.cV
if(typeof q=="function"){o=$.mE
if(o==null)o=$.mE=A.nS(n)
Object.defineProperty(q,o,{value:B.bl,enumerable:false,writable:true,configurable:true})
return B.bl}return B.bl},
ol(a,b){if(a<0||a>4294967295)throw A.d(A.aO(a,0,4294967295,"length",null))
return J.q5(new Array(a),b)},
aN(a,b){if(a<0||a>4294967295)throw A.d(A.aO(a,0,4294967295,"length",null))
return J.q5(new Array(a),b)},
iW(a,b){if(a<0)throw A.d(A.aV("Length must be a non-negative integer: "+a))
return A.i(new Array(a),b.l("m<0>"))},
dh(a,b){if(a<0)throw A.d(A.aV("Length must be a non-negative integer: "+a))
return A.i(new Array(a),b.l("m<0>"))},
q5(a,b){var s=A.i(a,b.l("m<0>"))
s.$flags=1
return s},
u0(a,b){var s=t.bP
return J.td(s.a(a),s.a(b))},
q6(a){if(a<256)switch(a){case 9:case 10:case 11:case 12:case 13:case 32:case 133:case 160:return!0
default:return!1}switch(a){case 5760:case 8192:case 8193:case 8194:case 8195:case 8196:case 8197:case 8198:case 8199:case 8200:case 8201:case 8202:case 8232:case 8233:case 8239:case 8287:case 12288:case 65279:return!0
default:return!1}},
u1(a,b){var s,r
for(s=a.length;b<s;){r=a.charCodeAt(b)
if(r!==32&&r!==13&&!J.q6(r))break;++b}return b},
u2(a,b){var s,r,q
for(s=a.length;b>0;b=r){r=b-1
if(!(r<s))return A.a(a,r)
q=a.charCodeAt(r)
if(q!==32&&q!==13&&!J.q6(q))break}return b},
dS(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.fD.prototype
return J.iY.prototype}if(typeof a=="string")return J.di.prototype
if(a==null)return J.fE.prototype
if(typeof a=="boolean")return J.iX.prototype
if(Array.isArray(a))return J.m.prototype
if(typeof a!="object"){if(typeof a=="function")return J.c7.prototype
if(typeof a=="symbol")return J.ep.prototype
if(typeof a=="bigint")return J.eo.prototype
return a}if(a instanceof A.E)return a
return J.nT(a)},
P(a){if(typeof a=="string")return J.di.prototype
if(a==null)return a
if(Array.isArray(a))return J.m.prototype
if(typeof a!="object"){if(typeof a=="function")return J.c7.prototype
if(typeof a=="symbol")return J.ep.prototype
if(typeof a=="bigint")return J.eo.prototype
return a}if(a instanceof A.E)return a
return J.nT(a)},
aM(a){if(a==null)return a
if(Array.isArray(a))return J.m.prototype
if(typeof a!="object"){if(typeof a=="function")return J.c7.prototype
if(typeof a=="symbol")return J.ep.prototype
if(typeof a=="bigint")return J.eo.prototype
return a}if(a instanceof A.E)return a
return J.nT(a)},
yb(a){if(typeof a=="number")return J.en.prototype
if(typeof a=="string")return J.di.prototype
if(a==null)return a
if(!(a instanceof A.E))return J.eF.prototype
return a},
bm(a){if(a==null)return a
if(typeof a!="object"){if(typeof a=="function")return J.c7.prototype
if(typeof a=="symbol")return J.ep.prototype
if(typeof a=="bigint")return J.eo.prototype
return a}if(a instanceof A.E)return a
return J.nT(a)},
aT(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.dS(a).S(a,b)},
e(a,b){if(typeof b==="number")if(Array.isArray(a)||typeof a=="string"||A.yl(a,a[v.dispatchPropertyName]))if(b>>>0===b&&b<a.length)return a[b]
return J.P(a).i(a,b)},
J(a,b,c){return J.aM(a).h(a,b,c)},
kp(a,b){return J.aM(a).t(a,b)},
tb(a){return J.bm(a).hn(a)},
pv(a,b,c){return J.bm(a).dQ(a,b,c)},
kq(a,b,c){return J.bm(a).ho(a,b,c)},
pw(a,b,c){return J.bm(a).hp(a,b,c)},
o6(a,b,c){return J.bm(a).hq(a,b,c)},
kr(a,b,c){return J.bm(a).hr(a,b,c)},
tc(a){return J.bm(a).hs(a)},
px(a,b,c){return J.bm(a).dR(a,b,c)},
aD(a,b,c){return J.bm(a).ht(a,b,c)},
ak(a){return J.bm(a).hu(a)},
U(a,b,c){return J.bm(a).cW(a,b,c)},
aU(a,b){return J.aM(a).dS(a,b)},
td(a,b){return J.yb(a).aJ(a,b)},
te(a,b){return J.P(a).a7(a,b)},
ks(a,b){return J.aM(a).aK(a,b)},
bQ(a,b,c,d){return J.aM(a).a_(a,b,c,d)},
o7(a){return J.bm(a).gu(a)},
bz(a){return J.dS(a).gI(a)},
o8(a){return J.P(a).gR(a)},
py(a){return J.P(a).gbY(a)},
aw(a){return J.aM(a).gG(a)},
bn(a){return J.P(a).gn(a)},
tf(a){return J.bm(a).ghQ(a)},
pz(a){return J.dS(a).gaG(a)},
tg(a,b,c){return J.aM(a).dj(a,b,c)},
kt(a,b,c){return J.aM(a).cH(a,b,c)},
th(a,b){return J.P(a).sn(a,b)},
pA(a,b,c){return J.bm(a).bT(a,b,c)},
ti(a,b,c,d,e){return J.aM(a).a1(a,b,c,d,e)},
ku(a,b){return J.aM(a).bF(a,b)},
o9(a,b,c){return J.aM(a).aX(a,b,c)},
tj(a,b){return J.aM(a).i_(a,b)},
cO(a){return J.dS(a).D(a)},
iJ:function iJ(){},
iX:function iX(){},
fE:function fE(){},
fF:function fF(){},
ct:function ct(){},
jp:function jp(){},
eF:function eF(){},
c7:function c7(){},
eo:function eo(){},
ep:function ep(){},
m:function m(a){this.$ti=a},
iV:function iV(){},
lk:function lk(a){this.$ti=a},
cP:function cP(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
en:function en(){},
fD:function fD(){},
iY:function iY(){},
di:function di(){}},A={om:function om(){},
i8(a,b,c){if(t.O.b(a))return new A.hB(a,b.l("@<0>").aA(c).l("hB<1,2>"))
return new A.cQ(a,b.l("@<0>").aA(c).l("cQ<1,2>"))},
u4(a){return new A.eq("Field '"+a+"' has been assigned during initialization.")},
ls(a){return new A.eq("Field '"+a+"' has not been initialized.")},
u5(a){return new A.eq("Field '"+a+"' has already been initialized.")},
ce(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
m_(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
rp(a,b,c){return a},
pi(a){var s,r
for(s=$.bl.length,r=0;r<s;++r)if(a===$.bl[r])return!0
return!1},
dG(a,b,c,d){A.bt(b,"start")
if(c!=null){A.bt(c,"end")
if(b>c)A.D(A.aO(b,0,c,"start",null))}return new A.hk(a,b,c,d.l("hk<0>"))},
u8(a,b,c,d){if(t.O.b(a))return new A.fh(a,b,c.l("@<0>").aA(d).l("fh<1,2>"))
return new A.dl(a,b,c.l("@<0>").aA(d).l("dl<1,2>"))},
qv(a,b,c){var s="count"
if(t.O.b(a)){A.kv(b,s,t.p)
A.bt(b,s)
return new A.e2(a,b,c.l("e2<0>"))}A.kv(b,s,t.p)
A.bt(b,s)
return new A.cc(a,b,c.l("cc<0>"))},
iU(){return new A.eC("No element")},
q4(){return new A.eC("Too few elements")},
k_:function k_(a){this.a=0
this.b=a},
eN:function eN(a){this.a=0
this.b=a},
cI:function cI(){},
f1:function f1(a,b){this.a=a
this.$ti=b},
cQ:function cQ(a,b){this.a=a
this.$ti=b},
hB:function hB(a,b){this.a=a
this.$ti=b},
hA:function hA(){},
c_:function c_(a,b){this.a=a
this.$ti=b},
cR:function cR(a,b){this.a=a
this.$ti=b},
kD:function kD(a,b){this.a=a
this.b=b},
kC:function kC(a){this.a=a},
eq:function eq(a){this.a=a},
bC:function bC(a){this.a=a},
lY:function lY(){},
F:function F(){},
a9:function a9(){},
hk:function hk(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.$ti=d},
an:function an(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
dl:function dl(a,b,c){this.a=a
this.b=b
this.$ti=c},
fh:function fh(a,b,c){this.a=a
this.b=b
this.$ti=c},
fJ:function fJ(a,b,c){var _=this
_.a=null
_.b=a
_.c=b
_.$ti=c},
af:function af(a,b,c){this.a=a
this.b=b
this.$ti=c},
hx:function hx(a,b,c){this.a=a
this.b=b
this.$ti=c},
hy:function hy(a,b,c){this.a=a
this.b=b
this.$ti=c},
cc:function cc(a,b,c){this.a=a
this.b=b
this.$ti=c},
e2:function e2(a,b,c){this.a=a
this.b=b
this.$ti=c},
hh:function hh(a,b,c){this.a=a
this.b=b
this.$ti=c},
fi:function fi(a){this.$ti=a},
fj:function fj(a){this.$ti=a},
aa:function aa(){},
bW:function bW(){},
eG:function eG(){},
hf:function hf(a,b){this.a=a
this.$ti=b},
hV:function hV(){},
rF(a){var s=A.rE(a)
if(s!=null)return s
return"minified:"+a},
yl(a,b){var s
if(b!=null){s=b.x
if(s!=null)return s}return t.dX.b(a)},
y(a){var s
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
s=J.cO(a)
return s},
hc(a){var s,r=$.qn
if(r==null)r=$.qn=Symbol("identityHashCode")
s=a[r]
if(s==null){s=Math.random()*0x3fffffff|0
a[r]=s}return s},
un(a,b){var s,r=/^\s*[+-]?((0x[a-f0-9]+)|(\d+)|([a-z0-9]+))\s*$/i.exec(a)
if(r==null)return null
if(3>=r.length)return A.a(r,3)
s=r[3]
if(s!=null)return parseInt(a,10)
if(r[2]!=null)return parseInt(a,16)
return null},
js(a){var s,r,q,p
if(a instanceof A.E)return A.b1(A.at(a),null)
s=J.dS(a)
if(s===B.ff||s===B.fh||t.cx.b(a)){r=B.br(a)
if(r!=="Object"&&r!=="")return r
q=a.constructor
if(typeof q=="function"){p=q.name
if(typeof p=="string"&&p!=="Object"&&p!=="")return p}}return A.b1(A.at(a),null)},
qo(a){var s,r,q
if(a==null||typeof a=="number"||A.kg(a))return J.cO(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.cl)return a.D(0)
if(a instanceof A.b_)return a.hf(!0)
s=$.t9()
for(r=0;r<1;++r){q=s[r].mo(a)
if(q!=null)return q}return"Instance of '"+A.js(a)+"'"},
qm(a){var s,r,q,p,o=a.length
if(o<=500)return String.fromCharCode.apply(null,a)
for(s="",r=0;r<o;r=q){q=r+500
p=q<o?q:o
s+=String.fromCharCode.apply(null,a.slice(r,p))}return s},
uo(a){var s,r,q,p=A.i([],t.t)
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.I)(a),++r){q=a[r]
if(!A.kh(q))throw A.d(A.cL(q))
if(q<=65535)B.b.t(p,q)
else if(q<=1114111){B.b.t(p,55296+(B.a.k(q-65536,10)&1023))
B.b.t(p,56320+(q&1023))}else throw A.d(A.cL(q))}return A.qm(p)},
qp(a){var s,r,q
for(s=a.length,r=0;r<s;++r){q=a[r]
if(!A.kh(q))throw A.d(A.cL(q))
if(q<0)throw A.d(A.cL(q))
if(q>65535)return A.uo(a)}return A.qm(a)},
up(a,b,c){var s,r,q,p
if(c<=500&&b===0&&c===a.length)return String.fromCharCode.apply(null,a)
for(s=b,r="";s<c;s=q){q=s+500
p=q<c?q:c
r+=String.fromCharCode.apply(null,a.subarray(s,p))}return r},
ad(a){var s
if(a<=65535)return String.fromCharCode(a)
if(a<=1114111){s=a-65536
return String.fromCharCode((B.a.k(s,10)|55296)>>>0,s&1023|56320)}throw A.d(A.aO(a,0,1114111,null,null))},
kk(a){throw A.d(A.cL(a))},
a(a,b){if(a==null)J.bn(a)
throw A.d(A.nD(a,b))},
nD(a,b){var s,r="index"
if(!A.kh(b))return new A.bA(!0,b,r,null)
s=A.t(J.bn(a))
if(b<0||b>=s)return A.lh(b,s,a,r)
return A.qt(b,r)},
y0(a,b,c){if(a<0||a>c)return A.aO(a,0,c,"start",null)
if(b!=null)if(b<a||b>c)return A.aO(b,a,c,"end",null)
return new A.bA(!0,b,"end",null)},
cL(a){return new A.bA(!0,a,null,null)},
d(a){return A.as(a,new Error())},
as(a,b){var s
if(a==null)a=new A.ho()
b.dartException=a
s=A.yS
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:s})
b.name=""}else b.toString=s
return b},
yS(){return J.cO(this.dartException)},
D(a,b){throw A.as(a,b==null?new Error():b)},
b(a,b,c){var s
if(b==null)b=0
if(c==null)c=0
s=Error()
A.D(A.wh(a,b,c),s)},
wh(a,b,c){var s,r,q,p,o,n,m,l,k
if(typeof b=="string")s=b
else{r="[]=;add;removeWhere;retainWhere;removeRange;setRange;setInt8;setInt16;setInt32;setUint8;setUint16;setUint32;setFloat32;setFloat64".split(";")
q=r.length
p=b
if(p>q){c=p/q|0
p%=q}s=r[p]}o=typeof c=="string"?c:"modify;remove from;add to".split(";")[c]
n=t.j.b(a)?"list":"ByteData"
m=a.$flags|0
l="a "
if((m&4)!==0)k="constant "
else if((m&2)!==0){k="unmodifiable "
l="an "}else k=(m&1)!==0?"fixed-length ":""
return new A.hp("'"+s+"': Cannot "+o+" "+l+k+n)},
I(a){throw A.d(A.ax(a))},
cg(a){var s,r,q,p,o,n
a=A.yM(a.replace(String({}),"$receiver$"))
s=a.match(/\\\$[a-zA-Z]+\\\$/g)
if(s==null)s=A.i([],t.s)
r=s.indexOf("\\$arguments\\$")
q=s.indexOf("\\$argumentsExpr\\$")
p=s.indexOf("\\$expr\\$")
o=s.indexOf("\\$method\\$")
n=s.indexOf("\\$receiver\\$")
return new A.m4(a.replace(new RegExp("\\\\\\$arguments\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$argumentsExpr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$expr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$method\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$receiver\\\\\\$","g"),"((?:x|[^x])*)"),r,q,p,o,n)},
m5(a){return function($expr$){var $argumentsExpr$="$arguments$"
try{$expr$.$method$($argumentsExpr$)}catch(s){return s.message}}(a)},
qy(a){return function($expr$){try{$expr$.$method$}catch(s){return s.message}}(a)},
on(a,b){var s=b==null,r=s?null:b.method
return new A.j1(a,r,s?null:b.receiver)},
f0(a){if(a==null)return new A.lF(a)
if(typeof a!=="object")return a
if("dartException" in a)return A.dU(a,a.dartException)
return A.xH(a)},
dU(a,b){if(t.fz.b(b))if(b.$thrownJsError==null)b.$thrownJsError=a
return b},
xH(a){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(!("message" in a))return a
s=a.message
if("number" in a&&typeof a.number=="number"){r=a.number
q=r&65535
if((B.a.k(r,16)&8191)===10)switch(q){case 438:return A.dU(a,A.on(A.y(s)+" (Error "+q+")",null))
case 445:case 5007:A.y(s)
return A.dU(a,new A.fZ())}}if(a instanceof TypeError){p=$.rL()
o=$.rM()
n=$.rN()
m=$.rO()
l=$.rR()
k=$.rS()
j=$.rQ()
$.rP()
i=$.rU()
h=$.rT()
g=p.bP(s)
if(g!=null)return A.dU(a,A.on(A.aQ(s),g))
else{g=o.bP(s)
if(g!=null){g.method="call"
return A.dU(a,A.on(A.aQ(s),g))}else if(n.bP(s)!=null||m.bP(s)!=null||l.bP(s)!=null||k.bP(s)!=null||j.bP(s)!=null||m.bP(s)!=null||i.bP(s)!=null||h.bP(s)!=null){A.aQ(s)
return A.dU(a,new A.fZ())}}return A.dU(a,new A.jN(typeof s=="string"?s:""))}if(a instanceof RangeError){if(typeof s=="string"&&s.indexOf("call stack")!==-1)return new A.hi()
s=function(b){try{return String(b)}catch(f){}return null}(a)
return A.dU(a,new A.bA(!1,null,null,typeof s=="string"?s.replace(/^RangeError:\s*/,""):s))}if(typeof InternalError=="function"&&a instanceof InternalError)if(typeof s=="string"&&s==="too much recursion")return new A.hi()
return a},
pk(a){if(a==null)return J.bz(a)
if(typeof a=="object")return A.hc(a)
return J.bz(a)},
xP(a){if(typeof a=="number")return B.c.gI(a)
if(a instanceof A.ke)return A.hc(a)
if(a instanceof A.b_)return a.gI(a)
return A.pk(a)},
ru(a,b){var s,r,q,p=a.length
for(s=0;s<p;s=q){r=s+1
q=r+1
b.h(0,a[s],a[r])}return b},
y6(a,b){var s,r=a.length
for(s=0;s<r;++s)b.t(0,a[s])
return b},
wJ(a,b,c,d,e,f){t._.a(a)
switch(A.t(b)){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.d(new A.my("Unsupported number of arguments for wrapped closure"))},
xQ(a,b){var s=a.$identity
if(!!s)return s
s=A.xR(a,b)
a.$identity=s
return s},
xR(a,b){var s
switch(b){case 0:s=a.$0
break
case 1:s=a.$1
break
case 2:s=a.$2
break
case 3:s=a.$3
break
case 4:s=a.$4
break
default:s=null}if(s!=null)return s.bind(a)
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.wJ)},
ts(a2){var s,r,q,p,o,n,m,l,k,j,i=a2.co,h=a2.iS,g=a2.iI,f=a2.nDA,e=a2.aI,d=a2.fs,c=a2.cs,b=d[0],a=c[0],a0=i[b],a1=a2.fT
a1.toString
s=h?Object.create(new A.jH().constructor.prototype):Object.create(new A.e_(null,null).constructor.prototype)
s.$initialize=s.constructor
r=h?function static_tear_off(){this.$initialize()}:function tear_off(a3,a4){this.$initialize(a3,a4)}
s.constructor=r
r.prototype=s
s.$_name=b
s.$_target=a0
q=!h
if(q)p=A.pI(b,a0,g,f)
else{s.$static_name=b
p=a0}s.$S=A.to(a1,h,g)
s[a]=p
for(o=p,n=1;n<d.length;++n){m=d[n]
if(typeof m=="string"){l=i[m]
k=m
m=l}else k=""
j=c[n]
if(j!=null){if(q)m=A.pI(k,m,g,f)
s[j]=m}if(n===e)o=m}s.$C=o
s.$R=a2.rC
s.$D=a2.dV
return r},
to(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.d("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.tm)}throw A.d("Error in functionType of tearoff")},
tp(a,b,c,d){var s=A.pH
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,s)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,s)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,s)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,s)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,s)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,s)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,s)}},
pI(a,b,c,d){if(c)return A.tr(a,b,d)
return A.tp(b.length,d,a,b)},
tq(a,b,c,d){var s=A.pH,r=A.tn
switch(b?-1:a){case 0:throw A.d(new A.jE("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,r,s)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,r,s)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,r,s)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,r,s)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,r,s)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,r,s)
default:return function(e,f,g){return function(){var q=[g(this)]
Array.prototype.push.apply(q,arguments)
return e.apply(f(this),q)}}(d,r,s)}},
tr(a,b,c){var s,r
if($.pF==null)$.pF=A.pE("interceptor")
if($.pG==null)$.pG=A.pE("receiver")
s=b.length
r=A.tq(s,c,a,b)
return r},
pa(a){return A.ts(a)},
tm(a,b){return A.hU(v.typeUniverse,A.at(a.a),b)},
pH(a){return a.a},
tn(a){return a.b},
pE(a){var s,r,q,p=new A.e_("receiver","interceptor"),o=Object.getOwnPropertyNames(p)
o.$flags=1
s=o
for(o=s.length,r=0;r<o;++r){q=s[r]
if(p[q]===a)return q}throw A.d(A.aV("Field name "+a+" not found."))},
nS(a){return v.getIsolateTag(a)},
Az(a,b,c){Object.defineProperty(a,b,{value:c,enumerable:false,writable:true,configurable:true})},
yo(a){var s,r,q,p,o,n=A.aQ($.rw.$1(a)),m=$.nE[n]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.nY[n]
if(s!=null)return s
r=v.interceptorsByTag[n]
if(r==null){q=A.aK($.ro.$2(a,n))
if(q!=null){m=$.nE[q]
if(m!=null){Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}s=$.nY[q]
if(s!=null)return s
r=v.interceptorsByTag[q]
n=q}}if(r==null)return null
s=r.prototype
p=n[0]
if(p==="!"){m=A.o_(s)
$.nE[n]=m
Object.defineProperty(a,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
return m.i}if(p==="~"){$.nY[n]=s
return s}if(p==="-"){o=A.o_(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}if(p==="+")return A.rz(a,s)
if(p==="*")throw A.d(A.qA(n))
if(v.leafTags[n]===true){o=A.o_(s)
Object.defineProperty(Object.getPrototypeOf(a),v.dispatchPropertyName,{value:o,enumerable:false,writable:true,configurable:true})
return o.i}else return A.rz(a,s)},
rz(a,b){var s=Object.getPrototypeOf(a)
Object.defineProperty(s,v.dispatchPropertyName,{value:J.pj(b,s,null,null),enumerable:false,writable:true,configurable:true})
return b},
o_(a){return J.pj(a,!1,null,!!a.$ibf)},
ys(a,b,c){var s=b.prototype
if(v.leafTags[a]===true)return A.o_(s)
else return J.pj(s,c,null,null)},
yh(){if(!0===$.ph)return
$.ph=!0
A.yi()},
yi(){var s,r,q,p,o,n,m,l
$.nE=Object.create(null)
$.nY=Object.create(null)
A.yg()
s=v.interceptorsByTag
r=Object.getOwnPropertyNames(s)
if(typeof window!="undefined"){window
q=function(){}
for(p=0;p<r.length;++p){o=r[p]
n=$.rA.$1(o)
if(n!=null){m=A.ys(o,s[o],n)
if(m!=null){Object.defineProperty(n,v.dispatchPropertyName,{value:m,enumerable:false,writable:true,configurable:true})
q.prototype=n}}}}for(p=0;p<r.length;++p){o=r[p]
if(/^[A-Za-z_]/.test(o)){l=s[o]
s["!"+o]=l
s["~"+o]=l
s["-"+o]=l
s["+"+o]=l
s["*"+o]=l}}},
yg(){var s,r,q,p,o,n,m=B.dv()
m=A.eX(B.dw,A.eX(B.dx,A.eX(B.bs,A.eX(B.bs,A.eX(B.dy,A.eX(B.dz,A.eX(B.dA(B.br),m)))))))
if(typeof dartNativeDispatchHooksTransformer!="undefined"){s=dartNativeDispatchHooksTransformer
if(typeof s=="function")s=[s]
if(Array.isArray(s))for(r=0;r<s.length;++r){q=s[r]
if(typeof q=="function")m=q(m)||m}}p=m.getTag
o=m.getUnknownTag
n=m.prototypeForTag
$.rw=new A.nV(p)
$.ro=new A.nW(o)
$.rA=new A.nX(n)},
eX(a,b){return a(b)||b},
xV(a,b){var s=b.length,r=v.rttc[""+s+";"+a]
if(r==null)return null
if(s===0)return r
if(s===r.length)return r.apply(null,b)
return r(b)},
yQ(a,b,c){var s=a.indexOf(b,c)
return s>=0},
yM(a){if(/[[\]{}()*+?.\\^$|]/.test(a))return a.replace(/[[\]{}()*+?.\\^$|]/g,"\\$&")
return a},
ae:function ae(a,b){this.a=a
this.b=b},
eR:function eR(a,b){this.a=a
this.b=b},
hK:function hK(a,b){this.a=a
this.b=b},
dP:function dP(a,b){this.a=a
this.b=b},
eS:function eS(a,b){this.a=a
this.b=b},
hL:function hL(a,b){this.a=a
this.b=b},
hM:function hM(a,b,c){this.a=a
this.b=b
this.c=c},
e0:function e0(){},
cV:function cV(a,b,c){this.a=a
this.b=b
this.$ti=c},
hD:function hD(a,b){this.a=a
this.$ti=b},
dL:function dL(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
b4:function b4(a,b){this.a=a
this.$ti=b},
fe:function fe(){},
e1:function e1(a,b,c){this.a=a
this.b=b
this.$ti=c},
hg:function hg(){},
m4:function m4(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
fZ:function fZ(){},
j1:function j1(a,b,c){this.a=a
this.b=b
this.c=c},
jN:function jN(a){this.a=a},
lF:function lF(a){this.a=a},
cl:function cl(){},
i9:function i9(){},
ia:function ia(){},
jI:function jI(){},
jH:function jH(){},
e_:function e_(a,b){this.a=a
this.b=b},
jE:function jE(a){this.a=a},
bE:function bE(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
lu:function lu(a,b){var _=this
_.a=a
_.b=b
_.d=_.c=null},
bF:function bF(a,b){this.a=a
this.$ti=b},
a3:function a3(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
lv:function lv(a,b){this.a=a
this.$ti=b},
c8:function c8(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
aX:function aX(a,b){this.a=a
this.$ti=b},
dk:function dk(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
fG:function fG(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
nV:function nV(a){this.a=a},
nW:function nW(a){this.a=a},
nX:function nX(a){this.a=a},
b_:function b_(){},
bM:function bM(){},
eQ:function eQ(){},
yR(a){throw A.as(A.u4(a),new Error())},
c(){throw A.as(A.ls(""),new Error())},
bO(){throw A.as(A.u5(""),new Error())},
qL(){var s=new A.jZ("")
return s.b=s},
mw(a){var s=new A.jZ(a)
return s.b=s},
jZ:function jZ(a){this.a=a
this.b=null},
b0(a,b,c){},
A(a){var s,r,q
if(t.l_.b(a))return a
s=J.P(a)
r=A.S(s.gn(a),null,!1,t.z)
for(q=0;q<s.gn(a);++q)B.b.h(r,q,s.i(a,q))
return r},
ua(a){return new DataView(new ArrayBuffer(a))},
ub(a,b,c){A.b0(a,b,c)
return c==null?new DataView(a,b):new DataView(a,b,c)},
qi(a){return new Float32Array(a)},
uc(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Float32Array(a,b,c)},
ud(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,2)
return new Int16Array(a,b,c)},
ue(a){return new Int32Array(a)},
uf(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Int32Array(a,b,c)},
qj(a){return new Int8Array(a)},
ug(a,b,c){A.b0(a,b,c)
return c==null?new Int8Array(a,b):new Int8Array(a,b,c)},
uh(a){return new Uint16Array(a)},
ui(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,2)
return new Uint16Array(a,b,c)},
uj(a){return new Uint32Array(a)},
uk(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Uint32Array(a,b,c)},
es(a){return new Uint8Array(a)},
ot(a){return new Uint8Array(A.A(a))},
ul(a,b,c){A.b0(a,b,c)
return c==null?new Uint8Array(a,b):new Uint8Array(a,b,c)},
ck(a,b,c){if(a>>>0!==a||a>=c)throw A.d(A.nD(b,a))},
bj(a,b,c){var s
if(!(a>>>0!==a))if(b==null)s=a>c
else s=b>>>0!==b||a>b||b>c
else s=!0
if(s)throw A.d(A.y0(a,b,c))
if(b==null)return c
return b},
cy:function cy(){},
cx:function cx(){},
fT:function fT(){},
mO:function mO(a){this.a=a},
fN:function fN(){},
az:function az(){},
cz:function cz(){},
bg:function bg(){},
fO:function fO(){},
fP:function fP(){},
fQ:function fQ(){},
fR:function fR(){},
fS:function fS(){},
fU:function fU(){},
fV:function fV(){},
fW:function fW(){},
dn:function dn(){},
hF:function hF(){},
hG:function hG(){},
hH:function hH(){},
hI:function hI(){},
oN(a,b){var s=b.c
return s==null?b.c=A.hS(a,"pO",[b.x]):s},
qu(a){var s=a.w
if(s===6||s===7)return A.qu(a.x)
return s===11||s===12},
ur(a){return a.as},
O(a){return A.mN(v.typeUniverse,a,!1)},
dR(a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=a2.w
switch(a0){case 5:case 1:case 2:case 3:case 4:return a2
case 6:s=a2.x
r=A.dR(a1,s,a3,a4)
if(r===s)return a2
return A.qV(a1,r,!0)
case 7:s=a2.x
r=A.dR(a1,s,a3,a4)
if(r===s)return a2
return A.qU(a1,r,!0)
case 8:q=a2.y
p=A.eW(a1,q,a3,a4)
if(p===q)return a2
return A.hS(a1,a2.x,p)
case 9:o=a2.x
n=A.dR(a1,o,a3,a4)
m=a2.y
l=A.eW(a1,m,a3,a4)
if(n===o&&l===m)return a2
return A.p1(a1,n,l)
case 10:k=a2.x
j=a2.y
i=A.eW(a1,j,a3,a4)
if(i===j)return a2
return A.qW(a1,k,i)
case 11:h=a2.x
g=A.dR(a1,h,a3,a4)
f=a2.y
e=A.xA(a1,f,a3,a4)
if(g===h&&e===f)return a2
return A.qT(a1,g,e)
case 12:d=a2.y
a4+=d.length
c=A.eW(a1,d,a3,a4)
o=a2.x
n=A.dR(a1,o,a3,a4)
if(c===d&&n===o)return a2
return A.p2(a1,n,c,!0)
case 13:b=a2.x
if(b<a4)return a2
a=a3[b-a4]
if(a==null)return a2
return a
default:throw A.d(A.i1("Attempted to substitute unexpected RTI kind "+a0))}},
eW(a,b,c,d){var s,r,q,p,o=b.length,n=A.mS(o)
for(s=!1,r=0;r<o;++r){q=b[r]
p=A.dR(a,q,c,d)
if(p!==q)s=!0
n[r]=p}return s?n:b},
xB(a,b,c,d){var s,r,q,p,o,n,m=b.length,l=A.mS(m)
for(s=!1,r=0;r<m;r+=3){q=b[r]
p=b[r+1]
o=b[r+2]
n=A.dR(a,o,c,d)
if(n!==o)s=!0
l.splice(r,3,q,p,n)}return s?l:b},
xA(a,b,c,d){var s,r=b.a,q=A.eW(a,r,c,d),p=b.b,o=A.eW(a,p,c,d),n=b.c,m=A.xB(a,n,c,d)
if(q===r&&o===p&&m===n)return b
s=new A.k4()
s.a=q
s.b=o
s.c=m
return s},
i(a,b){a[v.arrayRti]=b
return a},
pb(a){var s=a.$S
if(s!=null){if(typeof s=="number")return A.yd(s)
return a.$S()}return null},
yj(a,b){var s
if(A.qu(b))if(a instanceof A.cl){s=A.pb(a)
if(s!=null)return s}return A.at(a)},
at(a){if(a instanceof A.E)return A.l(a)
if(Array.isArray(a))return A.ai(a)
return A.p7(J.dS(a))},
ai(a){var s=a[v.arrayRti],r=t.C
if(s==null)return r
if(s.constructor!==r.constructor)return r
return s},
l(a){var s=a.$ti
return s!=null?s:A.p7(a)},
p7(a){var s=a.constructor,r=s.$ccache
if(r!=null)return r
return A.wH(a,s)},
wH(a,b){var s=a instanceof A.cl?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,r=A.vH(v.typeUniverse,s.name)
b.$ccache=r
return r},
yd(a){var s,r=v.types,q=r[a]
if(typeof q=="string"){s=A.mN(v.typeUniverse,q,!1)
r[a]=s
return s}return q},
yc(a){return A.bX(A.l(a))},
p9(a){var s
if(a instanceof A.b_)return a.fP()
s=a instanceof A.cl?A.pb(a):null
if(s!=null)return s
if(t.aJ.b(a))return J.pz(a).a
if(Array.isArray(a))return A.ai(a)
return A.at(a)},
bX(a){var s=a.r
return s==null?a.r=new A.ke(a):s},
y5(a,b){var s,r,q=b,p=q.length
if(p===0)return t.aK
if(0>=p)return A.a(q,0)
s=A.hU(v.typeUniverse,A.p9(q[0]),"@<0>")
for(r=1;r<p;++r){if(!(r<q.length))return A.a(q,r)
s=A.qY(v.typeUniverse,s,A.p9(q[r]))}return A.hU(v.typeUniverse,s,a)},
bx(a){return A.bX(A.mN(v.typeUniverse,a,!1))},
wG(a){var s=this
s.b=A.xz(s)
return s.b(a)},
xz(a){var s,r,q,p,o
if(a===t.K)return A.wP
if(A.dT(a))return A.wV
s=a.w
if(s===6)return A.wE
if(s===1)return A.rd
if(s===7)return A.wK
r=A.xx(a)
if(r!=null)return r
if(s===8){q=a.x
if(a.y.every(A.dT)){a.f="$i"+q
if(q==="w")return A.wN
if(a===t.m)return A.wM
return A.wU}}else if(s===10){p=A.xV(a.x,a.y)
o=p==null?A.rd:p
return o==null?A.r3(o):o}return A.wC},
xx(a){if(a.w===8){if(a===t.p)return A.kh
if(a===t.i||a===t.H)return A.wO
if(a===t.N)return A.wT
if(a===t.y)return A.kg}return null},
wF(a){var s=this,r=A.wB
if(A.dT(s))r=A.vR
else if(s===t.K)r=A.r3
else if(A.f_(s)){r=A.wD
if(s===t.v)r=A.a5
else if(s===t.jv)r=A.aK
else if(s===t.fU)r=A.mU
else if(s===t.jh)r=A.b8
else if(s===t.jX)r=A.vP
else if(s===t.cV)r=A.vQ}else if(s===t.p)r=A.t
else if(s===t.N)r=A.aQ
else if(s===t.y)r=A.r1
else if(s===t.H)r=A.cK
else if(s===t.i)r=A.r2
else if(s===t.m)r=A.hW
s.a=r
return s.a(a)},
wC(a){var s=this
if(a==null)return A.f_(s)
return A.rx(v.typeUniverse,A.yj(a,s),s)},
wE(a){if(a==null)return!0
return this.x.b(a)},
wU(a){var s,r=this
if(a==null)return A.f_(r)
s=r.f
if(a instanceof A.E)return!!a[s]
return!!J.dS(a)[s]},
wN(a){var s,r=this
if(a==null)return A.f_(r)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
s=r.f
if(a instanceof A.E)return!!a[s]
return!!J.dS(a)[s]},
wM(a){var s=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.E)return!!a[s.f]
return!0}if(typeof a=="function")return!0
return!1},
rc(a){if(typeof a=="object"){if(a instanceof A.E)return t.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
wB(a){var s=this
if(a==null){if(A.f_(s))return a}else if(s.b(a))return a
throw A.as(A.r6(a,s),new Error())},
wD(a){var s=this
if(a==null||s.b(a))return a
throw A.as(A.r6(a,s),new Error())},
r6(a,b){return new A.eU("TypeError: "+A.qM(a,A.b1(b,null)))},
xO(a,b,c,d){if(A.rx(v.typeUniverse,a,b))return a
throw A.as(A.vz("The type argument '"+A.b1(a,null)+"' is not a subtype of the type variable bound '"+A.b1(b,null)+"' of type variable '"+c+"' in '"+d+"'."),new Error())},
qM(a,b){return A.ip(a)+": type '"+A.b1(A.p9(a),null)+"' is not a subtype of type '"+b+"'"},
vz(a){return new A.eU("TypeError: "+a)},
bw(a,b){return new A.eU("TypeError: "+A.qM(a,b))},
wK(a){var s=this
return s.x.b(a)||A.oN(v.typeUniverse,s).b(a)},
wP(a){return a!=null},
r3(a){if(a!=null)return a
throw A.as(A.bw(a,"Object"),new Error())},
wV(a){return!0},
vR(a){return a},
rd(a){return!1},
kg(a){return!0===a||!1===a},
r1(a){if(!0===a)return!0
if(!1===a)return!1
throw A.as(A.bw(a,"bool"),new Error())},
mU(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.as(A.bw(a,"bool?"),new Error())},
r2(a){if(typeof a=="number")return a
throw A.as(A.bw(a,"double"),new Error())},
vP(a){if(typeof a=="number")return a
if(a==null)return a
throw A.as(A.bw(a,"double?"),new Error())},
kh(a){return typeof a=="number"&&Math.floor(a)===a},
t(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.as(A.bw(a,"int"),new Error())},
a5(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.as(A.bw(a,"int?"),new Error())},
wO(a){return typeof a=="number"},
cK(a){if(typeof a=="number")return a
throw A.as(A.bw(a,"num"),new Error())},
b8(a){if(typeof a=="number")return a
if(a==null)return a
throw A.as(A.bw(a,"num?"),new Error())},
wT(a){return typeof a=="string"},
aQ(a){if(typeof a=="string")return a
throw A.as(A.bw(a,"String"),new Error())},
aK(a){if(typeof a=="string")return a
if(a==null)return a
throw A.as(A.bw(a,"String?"),new Error())},
hW(a){if(A.rc(a))return a
throw A.as(A.bw(a,"JSObject"),new Error())},
vQ(a){if(a==null)return a
if(A.rc(a))return a
throw A.as(A.bw(a,"JSObject?"),new Error())},
rl(a,b){var s,r,q
for(s="",r="",q=0;q<a.length;++q,r=", ")s+=r+A.b1(a[q],b)
return s},
xr(a,b){var s,r,q,p,o,n,m=a.x,l=a.y
if(""===m)return"("+A.rl(l,b)+")"
s=l.length
r=m.split(",")
q=r.length-s
for(p="(",o="",n=0;n<s;++n,o=", "){p+=o
if(q===0)p+="{"
p+=A.b1(l[n],b)
if(q>=0)p+=" "+r[q];++q}return p+"})"},
r7(a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=", ",a2=null
if(a5!=null){s=a5.length
if(a4==null)a4=A.i([],t.s)
else a2=a4.length
r=a4.length
for(q=s;q>0;--q)B.b.t(a4,"T"+(r+q))
for(p=t.X,o="<",n="",q=0;q<s;++q,n=a1){m=a4.length
l=m-1-q
if(!(l>=0))return A.a(a4,l)
o=o+n+a4[l]
k=a5[q]
j=k.w
if(!(j===2||j===3||j===4||j===5||k===p))o+=" extends "+A.b1(k,a4)}o+=">"}else o=""
p=a3.x
i=a3.y
h=i.a
g=h.length
f=i.b
e=f.length
d=i.c
c=d.length
b=A.b1(p,a4)
for(a="",a0="",q=0;q<g;++q,a0=a1)a+=a0+A.b1(h[q],a4)
if(e>0){a+=a0+"["
for(a0="",q=0;q<e;++q,a0=a1)a+=a0+A.b1(f[q],a4)
a+="]"}if(c>0){a+=a0+"{"
for(a0="",q=0;q<c;q+=3,a0=a1){a+=a0
if(d[q+1])a+="required "
a+=A.b1(d[q+2],a4)+" "+d[q]}a+="}"}if(a2!=null){a4.toString
a4.length=a2}return o+"("+a+") => "+b},
b1(a,b){var s,r,q,p,o,n,m,l=a.w
if(l===5)return"erased"
if(l===2)return"dynamic"
if(l===3)return"void"
if(l===1)return"Never"
if(l===4)return"any"
if(l===6){s=a.x
r=A.b1(s,b)
q=s.w
return(q===11||q===12?"("+r+")":r)+"?"}if(l===7)return"FutureOr<"+A.b1(a.x,b)+">"
if(l===8){p=A.xD(a.x)
o=a.y
return o.length>0?p+("<"+A.rl(o,b)+">"):p}if(l===10)return A.xr(a,b)
if(l===11)return A.r7(a,b,null)
if(l===12)return A.r7(a.x,b,a.y)
if(l===13){n=a.x
m=b.length
n=m-1-n
if(!(n>=0&&n<m))return A.a(b,n)
return b[n]}return"?"},
xD(a){var s=A.rE(a)
if(s!=null)return s
return"minified:"+a},
vI(a,b){var s=a.tR[b]
while(typeof s=="string")s=a.tR[s]
return s},
vH(a,b){var s,r,q,p,o,n=a.eT,m=n[b]
if(m==null)return A.mN(a,b,!1)
else if(typeof m=="number"){s=m
r=A.hT(a,5,"#")
q=A.mS(s)
for(p=0;p<s;++p)q[p]=r
o=A.hS(a,b,q)
n[b]=o
return o}else return m},
vG(a,b){return A.r_(a.tR,b)},
vF(a,b){return A.r_(a.eT,b)},
mN(a,b,c){var s,r=a.eC,q=r.get(b)
if(q!=null)return q
s=A.qX(a,null,b,!1)
r.set(b,s)
return s},
hU(a,b,c){var s,r,q=b.z
if(q==null)q=b.z=new Map()
s=q.get(c)
if(s!=null)return s
r=A.qX(a,b,c,!0)
q.set(c,r)
return r},
qY(a,b,c){var s,r,q,p=b.Q
if(p==null)p=b.Q=new Map()
s=c.as
r=p.get(s)
if(r!=null)return r
q=A.p1(a,b,c.w===9?c.y:[c])
p.set(s,q)
return q},
qX(a,b,c,d){return A.vx(A.vr(a,b,c,d))},
cJ(a,b){b.a=A.wF
b.b=A.wG
return b},
hT(a,b,c){var s,r,q=a.eC.get(c)
if(q!=null)return q
s=new A.bL(null,null)
s.w=b
s.as=c
r=A.cJ(a,s)
a.eC.set(c,r)
return r},
qV(a,b,c){var s,r=b.as+"?",q=a.eC.get(r)
if(q!=null)return q
s=A.vD(a,b,r,c)
a.eC.set(r,s)
return s},
vD(a,b,c,d){var s,r,q
if(d){s=b.w
r=!0
if(!A.dT(b))if(!(b===t.b||b===t.u))if(s!==6)r=s===7&&A.f_(b.x)
if(r)return b
else if(s===1)return t.b}q=new A.bL(null,null)
q.w=6
q.x=b
q.as=c
return A.cJ(a,q)},
qU(a,b,c){var s,r=b.as+"/",q=a.eC.get(r)
if(q!=null)return q
s=A.vB(a,b,r,c)
a.eC.set(r,s)
return s},
vB(a,b,c,d){var s,r
if(d){s=b.w
if(A.dT(b)||b===t.K)return b
else if(s===1)return A.hS(a,"pO",[b])
else if(b===t.b||b===t.u)return t.gK}r=new A.bL(null,null)
r.w=7
r.x=b
r.as=c
return A.cJ(a,r)},
vE(a,b){var s,r,q=""+b+"^",p=a.eC.get(q)
if(p!=null)return p
s=new A.bL(null,null)
s.w=13
s.x=b
s.as=q
r=A.cJ(a,s)
a.eC.set(q,r)
return r},
hR(a){var s,r,q,p=a.length
for(s="",r="",q=0;q<p;++q,r=",")s+=r+a[q].as
return s},
vA(a){var s,r,q,p,o,n=a.length
for(s="",r="",q=0;q<n;q+=3,r=","){p=a[q]
o=a[q+1]?"!":":"
s+=r+p+o+a[q+2].as}return s},
hS(a,b,c){var s,r,q,p=b
if(c.length>0)p+="<"+A.hR(c)+">"
s=a.eC.get(p)
if(s!=null)return s
r=new A.bL(null,null)
r.w=8
r.x=b
r.y=c
if(c.length>0)r.c=c[0]
r.as=p
q=A.cJ(a,r)
a.eC.set(p,q)
return q},
p1(a,b,c){var s,r,q,p,o,n
if(b.w===9){s=b.x
r=b.y.concat(c)}else{r=c
s=b}q=s.as+(";<"+A.hR(r)+">")
p=a.eC.get(q)
if(p!=null)return p
o=new A.bL(null,null)
o.w=9
o.x=s
o.y=r
o.as=q
n=A.cJ(a,o)
a.eC.set(q,n)
return n},
qW(a,b,c){var s,r,q="+"+(b+"("+A.hR(c)+")"),p=a.eC.get(q)
if(p!=null)return p
s=new A.bL(null,null)
s.w=10
s.x=b
s.y=c
s.as=q
r=A.cJ(a,s)
a.eC.set(q,r)
return r},
qT(a,b,c){var s,r,q,p,o,n=b.as,m=c.a,l=m.length,k=c.b,j=k.length,i=c.c,h=i.length,g="("+A.hR(m)
if(j>0){s=l>0?",":""
g+=s+"["+A.hR(k)+"]"}if(h>0){s=l>0?",":""
g+=s+"{"+A.vA(i)+"}"}r=n+(g+")")
q=a.eC.get(r)
if(q!=null)return q
p=new A.bL(null,null)
p.w=11
p.x=b
p.y=c
p.as=r
o=A.cJ(a,p)
a.eC.set(r,o)
return o},
p2(a,b,c,d){var s,r=b.as+("<"+A.hR(c)+">"),q=a.eC.get(r)
if(q!=null)return q
s=A.vC(a,b,c,r,d)
a.eC.set(r,s)
return s},
vC(a,b,c,d,e){var s,r,q,p,o,n,m,l
if(e){s=c.length
r=A.mS(s)
for(q=0,p=0;p<s;++p){o=c[p]
if(o.w===1){r[p]=o;++q}}if(q>0){n=A.dR(a,b,r,0)
m=A.eW(a,c,r,0)
return A.p2(a,n,m,c!==m)}}l=new A.bL(null,null)
l.w=12
l.x=b
l.y=c
l.as=d
return A.cJ(a,l)},
vr(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
vx(a){var s,r,q,p,o,n,m,l=a.r,k=a.s
for(s=l.length,r=0;r<s;){q=l.charCodeAt(r)
if(q>=48&&q<=57)r=A.vt(r+1,q,l,k)
else if((((q|32)>>>0)-97&65535)<26||q===95||q===36||q===124)r=A.qQ(a,r,l,k,!1)
else if(q===46)r=A.qQ(a,r,l,k,!0)
else{++r
switch(q){case 44:break
case 58:k.push(!1)
break
case 33:k.push(!0)
break
case 59:k.push(A.dN(a.u,a.e,k.pop()))
break
case 94:k.push(A.vE(a.u,k.pop()))
break
case 35:k.push(A.hT(a.u,5,"#"))
break
case 64:k.push(A.hT(a.u,2,"@"))
break
case 126:k.push(A.hT(a.u,3,"~"))
break
case 60:k.push(a.p)
a.p=k.length
break
case 62:A.vv(a,k)
break
case 38:A.vu(a,k)
break
case 63:p=a.u
k.push(A.qV(p,A.dN(p,a.e,k.pop()),a.n))
break
case 47:p=a.u
k.push(A.qU(p,A.dN(p,a.e,k.pop()),a.n))
break
case 40:k.push(-3)
k.push(a.p)
a.p=k.length
break
case 41:A.vs(a,k)
break
case 91:k.push(a.p)
a.p=k.length
break
case 93:o=k.splice(a.p)
A.qR(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-1)
break
case 123:k.push(a.p)
a.p=k.length
break
case 125:o=k.splice(a.p)
A.vy(a.u,a.e,o)
a.p=k.pop()
k.push(o)
k.push(-2)
break
case 43:n=l.indexOf("(",r)
k.push(l.substring(r,n))
k.push(-4)
k.push(a.p)
a.p=k.length
r=n+1
break
default:throw"Bad character "+q}}}m=k.pop()
return A.dN(a.u,a.e,m)},
vt(a,b,c,d){var s,r,q=b-48
for(s=c.length;a<s;++a){r=c.charCodeAt(a)
if(!(r>=48&&r<=57))break
q=q*10+(r-48)}d.push(q)
return a},
qQ(a,b,c,d,e){var s,r,q,p,o,n,m=b+1
for(s=c.length;m<s;++m){r=c.charCodeAt(m)
if(r===46){if(e)break
e=!0}else{if(!((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124))q=r>=48&&r<=57
else q=!0
if(!q)break}}p=c.substring(b,m)
if(e){s=a.u
o=a.e
if(o.w===9)o=o.x
n=A.vI(s,o.x)[p]
if(n==null)A.D('No "'+p+'" in "'+A.ur(o)+'"')
d.push(A.hU(s,o,n))}else d.push(p)
return m},
vv(a,b){var s,r=a.u,q=A.qP(a,b),p=b.pop()
if(typeof p=="string")b.push(A.hS(r,p,q))
else{s=A.dN(r,a.e,p)
switch(s.w){case 11:b.push(A.p2(r,s,q,a.n))
break
default:b.push(A.p1(r,s,q))
break}}},
vs(a,b){var s,r,q,p=a.u,o=b.pop(),n=null,m=null
if(typeof o=="number")switch(o){case-1:n=b.pop()
break
case-2:m=b.pop()
break
default:b.push(o)
break}else b.push(o)
s=A.qP(a,b)
o=b.pop()
switch(o){case-3:o=b.pop()
if(n==null)n=p.sEA
if(m==null)m=p.sEA
r=A.dN(p,a.e,o)
q=new A.k4()
q.a=s
q.b=n
q.c=m
b.push(A.qT(p,r,q))
return
case-4:b.push(A.qW(p,b.pop(),s))
return
default:throw A.d(A.i1("Unexpected state under `()`: "+A.y(o)))}},
vu(a,b){var s=b.pop()
if(0===s){b.push(A.hT(a.u,1,"0&"))
return}if(1===s){b.push(A.hT(a.u,4,"1&"))
return}throw A.d(A.i1("Unexpected extended operation "+A.y(s)))},
qP(a,b){var s=b.splice(a.p)
A.qR(a.u,a.e,s)
a.p=b.pop()
return s},
dN(a,b,c){if(typeof c=="string")return A.hS(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.vw(a,b,c)}else return c},
qR(a,b,c){var s,r=c.length
for(s=0;s<r;++s)c[s]=A.dN(a,b,c[s])},
vy(a,b,c){var s,r=c.length
for(s=2;s<r;s+=3)c[s]=A.dN(a,b,c[s])},
vw(a,b,c){var s,r,q=b.w
if(q===9){if(c===0)return b.x
s=b.y
r=s.length
if(c<=r)return s[c-1]
c-=r
b=b.x
q=b.w}else if(c===0)return b
if(q!==8)throw A.d(A.i1("Indexed base must be an interface type"))
s=b.y
if(c<=s.length)return s[c-1]
throw A.d(A.i1("Bad index "+c+" for "+b.D(0)))},
rx(a,b,c){var s,r=b.d
if(r==null)r=b.d=new Map()
s=r.get(c)
if(s==null){s=A.ar(a,b,null,c,null)
r.set(c,s)}return s},
ar(a,b,c,d,e){var s,r,q,p,o,n,m,l,k,j,i
if(b===d)return!0
if(A.dT(d))return!0
s=b.w
if(s===4)return!0
if(A.dT(b))return!1
if(b.w===1)return!0
r=s===13
if(r)if(A.ar(a,c[b.x],c,d,e))return!0
q=d.w
p=t.b
if(b===p||b===t.u){if(q===7)return A.ar(a,b,c,d.x,e)
return d===p||d===t.u||q===6}if(d===t.K){if(s===7)return A.ar(a,b.x,c,d,e)
return s!==6}if(s===7){if(!A.ar(a,b.x,c,d,e))return!1
return A.ar(a,A.oN(a,b),c,d,e)}if(s===6)return A.ar(a,p,c,d,e)&&A.ar(a,b.x,c,d,e)
if(q===7){if(A.ar(a,b,c,d.x,e))return!0
return A.ar(a,b,c,A.oN(a,d),e)}if(q===6)return A.ar(a,b,c,p,e)||A.ar(a,b,c,d.x,e)
if(r)return!1
p=s!==11
if((!p||s===12)&&d===t._)return!0
o=s===10
if(o&&d===t.lZ)return!0
if(q===12){if(b===t.dY)return!0
if(s!==12)return!1
n=b.y
m=d.y
l=n.length
if(l!==m.length)return!1
c=c==null?n:n.concat(c)
e=e==null?m:m.concat(e)
for(k=0;k<l;++k){j=n[k]
i=m[k]
if(!A.ar(a,j,c,i,e)||!A.ar(a,i,e,j,c))return!1}return A.rb(a,b.x,c,d.x,e)}if(q===11){if(b===t.dY)return!0
if(p)return!1
return A.rb(a,b,c,d,e)}if(s===8){if(q!==8)return!1
return A.wL(a,b,c,d,e)}if(o&&q===10)return A.wR(a,b,c,d,e)
return!1},
rb(a3,a4,a5,a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2
if(!A.ar(a3,a4.x,a5,a6.x,a7))return!1
s=a4.y
r=a6.y
q=s.a
p=r.a
o=q.length
n=p.length
if(o>n)return!1
m=n-o
l=s.b
k=r.b
j=l.length
i=k.length
if(o+j<n+i)return!1
for(h=0;h<o;++h){g=q[h]
if(!A.ar(a3,p[h],a7,g,a5))return!1}for(h=0;h<m;++h){g=l[h]
if(!A.ar(a3,p[o+h],a7,g,a5))return!1}for(h=0;h<i;++h){g=l[m+h]
if(!A.ar(a3,k[h],a7,g,a5))return!1}f=s.c
e=r.c
d=f.length
c=e.length
for(b=0,a=0;a<c;a+=3){a0=e[a]
for(;;){if(b>=d)return!1
a1=f[b]
b+=3
if(a0<a1)return!1
a2=f[b-2]
if(a1<a0){if(a2)return!1
continue}g=e[a+1]
if(a2&&!g)return!1
g=f[b-1]
if(!A.ar(a3,e[a+2],a7,g,a5))return!1
break}}while(b<d){if(f[b+1])return!1
b+=3}return!0},
wL(a,b,c,d,e){var s,r,q,p,o,n=b.x,m=d.x
while(n!==m){s=a.tR[n]
if(s==null)return!1
if(typeof s=="string"){n=s
continue}r=s[m]
if(r==null)return!1
q=r.length
p=q>0?new Array(q):v.typeUniverse.sEA
for(o=0;o<q;++o)p[o]=A.hU(a,b,r[o])
return A.r0(a,p,null,c,d.y,e)}return A.r0(a,b.y,null,c,d.y,e)},
r0(a,b,c,d,e,f){var s,r=b.length
for(s=0;s<r;++s)if(!A.ar(a,b[s],d,e[s],f))return!1
return!0},
wR(a,b,c,d,e){var s,r=b.y,q=d.y,p=r.length
if(p!==q.length)return!1
if(b.x!==d.x)return!1
for(s=0;s<p;++s)if(!A.ar(a,r[s],c,q[s],e))return!1
return!0},
f_(a){var s=a.w,r=!0
if(!(a===t.b||a===t.u))if(!A.dT(a))if(s!==6)r=s===7&&A.f_(a.x)
return r},
dT(a){var s=a.w
return s===2||s===3||s===4||s===5||a===t.X},
r_(a,b){var s,r,q=Object.keys(b),p=q.length
for(s=0;s<p;++s){r=q[s]
a[r]=b[r]}},
mS(a){return a>0?new Array(a):v.typeUniverse.sEA},
bL:function bL(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
k4:function k4(){this.c=this.b=this.a=null},
ke:function ke(a){this.a=a},
k0:function k0(){},
eU:function eU(a){this.a=a},
qS(a,b,c){return 0},
hQ:function hQ(a,b){var _=this
_.a=a
_.e=_.d=_.c=_.b=null
_.$ti=b},
eT:function eT(a,b){this.a=a
this.$ti=b},
u6(a,b){return new A.bE(a.l("@<0>").aA(b).l("bE<1,2>"))},
am(a,b,c){return b.l("@<0>").aA(c).l("oo<1,2>").a(A.ru(a,new A.bE(b.l("@<0>").aA(c).l("bE<1,2>"))))},
C(a,b){return new A.bE(a.l("@<0>").aA(b).l("bE<1,2>"))},
lx(a){return new A.dM(a.l("dM<0>"))},
u7(a,b){return b.l("qa<0>").a(A.y6(a,new A.dM(b.l("dM<0>"))))},
p_(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s},
op(a,b,c){var s=A.u6(b,c)
a.b7(0,new A.lw(s,b,c))
return s},
or(a){var s,r
if(A.pi(a))return"{...}"
s=new A.cd("")
try{r={}
B.b.t($.bl,a)
s.a+="{"
r.a=!0
a.b7(0,new A.lA(r,s))
s.a+="}"}finally{if(0>=$.bl.length)return A.a($.bl,-1)
$.bl.pop()}r=s.a
return r.charCodeAt(0)==0?r:r},
dM:function dM(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
k8:function k8(a){this.a=a
this.b=null},
hE:function hE(a,b,c){var _=this
_.a=a
_.b=b
_.d=_.c=null
_.$ti=c},
lw:function lw(a,b,c){this.a=a
this.b=b
this.c=c},
x:function x(){},
Y:function Y(){},
lz:function lz(a){this.a=a},
lA:function lA(a,b){this.a=a
this.b=b},
cE:function cE(){},
hO:function hO(){},
xb(a,b){var s,r,q,p=null
try{p=JSON.parse(a)}catch(r){s=A.f0(r)
q=A.M(String(s),null,null)
throw A.d(q)}q=A.n_(p)
return q},
n_(a){var s
if(a==null)return null
if(typeof a!="object")return a
if(!Array.isArray(a))return new A.k6(a,Object.create(null))
for(s=0;s<a.length;++s)a[s]=A.n_(a[s])
return a},
vK(a,b,c){var s,r,q,p,o=c-b
if(o<=4096)s=$.t2()
else s=new Uint8Array(o)
for(r=0;r<o;++r){q=b+r
if(!(q<a.length))return A.a(a,q)
p=a[q]
if((p&255)!==p)p=255
s[r]=p}return s},
vJ(a,b,c,d){var s=a?$.t1():$.t0()
if(s==null)return null
if(0===c&&d===b.length)return A.qZ(s,b)
return A.qZ(s,b.subarray(c,d))},
qZ(a,b){var s,r
try{s=a.decode(b)
return s}catch(r){}return null},
q8(a,b,c){return new A.fH(a,b)},
wf(a){return a.mB()},
vp(a,b){return new A.mF(a,[],A.xT())},
vq(a,b,c){var s,r=new A.cd(""),q=A.vp(r,b)
q.e4(a)
s=r.a
return s.charCodeAt(0)==0?s:s},
vL(a){switch(a){case 65:return"Missing extension byte"
case 67:return"Unexpected extension byte"
case 69:return"Invalid UTF-8 byte"
case 71:return"Overlong encoding"
case 73:return"Out of unicode range"
case 75:return"Encoded surrogate"
case 77:return"Unfinished UTF-8 octet sequence"
default:return""}},
k6:function k6(a,b){this.a=a
this.b=b
this.c=null},
k7:function k7(a){this.a=a},
mQ:function mQ(){},
mP:function mP(){},
mM:function mM(){},
kw:function kw(a){this.a=a},
mL:function mL(){},
cS:function cS(){},
ig:function ig(){},
io:function io(){},
fH:function fH(a,b){this.a=a
this.b=b},
j3:function j3(a,b){this.a=a
this.b=b},
j2:function j2(){},
lp:function lp(a){this.b=a},
lo:function lo(a){this.a=a},
mG:function mG(){},
mH:function mH(a,b){this.a=a
this.b=b},
mF:function mF(a,b,c){this.c=a
this.a=b
this.b=c},
j6:function j6(){},
lt:function lt(a,b){this.a=a
this.b=b},
jP:function jP(){},
m8:function m8(){},
mR:function mR(a){this.b=0
this.c=a},
jQ:function jQ(a){this.a=a},
eV:function eV(a){this.a=a
this.b=16
this.c=0},
aP(a,b){var s,r=b.length
for(;;){if(a>0){s=a-1
if(!(s<r))return A.a(b,s)
s=b[s]===0}else s=!1
if(!s)break;--a}return a},
oX(a,b,c,d){var s,r,q,p=new Uint16Array(d),o=c-b
for(s=a.length,r=0;r<o;++r){q=b+r
if(!(q>=0&&q<s))return A.a(a,q)
q=a[q]
if(!(r<d))return A.a(p,r)
p[r]=q}return p},
bh(a){var s
if(a===0)return $.by()
if(a===1)return $.bP()
if(a===2)return $.pp()
if(Math.abs(a)<4294967296)return A.jX(B.a.j(a))
s=A.vj(a)
return s},
jX(a){var s,r,q,p,o=a<0
if(o){if(a===-9223372036854776e3){s=new Uint16Array(4)
s[3]=32768
r=A.aP(4,s)
return new A.ah(r!==0,s,r)}a=-a}if(a<65536){s=new Uint16Array(1)
s[0]=a
r=A.aP(1,s)
return new A.ah(r===0?!1:o,s,r)}if(a<=4294967295){s=new Uint16Array(2)
s[0]=a&65535
s[1]=B.a.k(a,16)
r=A.aP(2,s)
return new A.ah(r===0?!1:o,s,r)}r=B.a.F(B.a.gcg(a)-1,16)+1
s=new Uint16Array(r)
for(q=0;a!==0;q=p){p=q+1
if(!(q<r))return A.a(s,q)
s[q]=a&65535
a=B.a.F(a,65536)}r=A.aP(r,s)
return new A.ah(r===0?!1:o,s,r)},
vj(a){var s,r,q,p,o,n,m,l
if(isNaN(a)||a==1/0||a==-1/0)throw A.d(A.aV("Value must be finite: "+a))
s=a<0
if(s)a=-a
a=Math.floor(a)
if(a===0)return $.by()
r=$.rX()
for(q=r.$flags|0,p=0;p<8;++p){q&2&&A.b(r)
if(!(p<8))return A.a(r,p)
r[p]=0}q=J.tb(B.d.gu(r))
q.$flags&2&&A.b(q,13)
q.setFloat64(0,a,!0)
o=(r[7]<<4>>>0)+(r[6]>>>4)-1075
n=new Uint16Array(4)
n[0]=(r[1]<<8>>>0)+r[0]
n[1]=(r[3]<<8>>>0)+r[2]
n[2]=(r[5]<<8>>>0)+r[4]
n[3]=r[6]&15|16
m=new A.ah(!1,n,4)
if(o<0)l=m.aP(0,-o)
else l=o>0?m.L(0,o):m
if(s)return l.au(0)
return l},
oY(a,b,c,d){var s,r,q,p,o
if(b===0)return 0
if(c===0&&d===a)return b
for(s=b-1,r=a.length,q=d.$flags|0;s>=0;--s){p=s+c
if(!(s<r))return A.a(a,s)
o=a[s]
q&2&&A.b(d)
if(!(p>=0&&p<d.length))return A.a(d,p)
d[p]=o}for(s=c-1;s>=0;--s){q&2&&A.b(d)
if(!(s<d.length))return A.a(d,s)
d[s]=0}return b+c},
qJ(a,b,c,d){var s,r,q,p,o,n,m,l=B.a.F(c,16),k=B.a.E(c,16),j=16-k,i=B.a.L(1,j)-1
for(s=b-1,r=a.length,q=d.$flags|0,p=0;s>=0;--s){if(!(s<r))return A.a(a,s)
o=a[s]
n=s+l+1
m=B.a.X(o,j)
q&2&&A.b(d)
if(!(n>=0&&n<d.length))return A.a(d,n)
d[n]=(m|p)>>>0
p=B.a.L(o&i,k)}q&2&&A.b(d)
if(!(l>=0&&l<d.length))return A.a(d,l)
d[l]=p},
qE(a,b,c,d){var s,r,q,p=B.a.F(c,16)
if(B.a.E(c,16)===0)return A.oY(a,b,p,d)
s=b+p+1
A.qJ(a,b,c,d)
for(r=d.$flags|0,q=p;--q,q>=0;){r&2&&A.b(d)
if(!(q<d.length))return A.a(d,q)
d[q]=0}r=s-1
if(!(r>=0&&r<d.length))return A.a(d,r)
if(d[r]===0)s=r
return s},
vm(a,b,c,d){var s,r,q,p,o,n,m=B.a.F(c,16),l=B.a.E(c,16),k=16-l,j=B.a.L(1,l)-1,i=a.length
if(!(m>=0&&m<i))return A.a(a,m)
s=B.a.X(a[m],l)
r=b-m-1
for(q=d.$flags|0,p=0;p<r;++p){o=p+m+1
if(!(o<i))return A.a(a,o)
n=a[o]
o=B.a.L(n&j,k)
q&2&&A.b(d)
if(!(p<d.length))return A.a(d,p)
d[p]=(o|s)>>>0
s=B.a.X(n,l)}q&2&&A.b(d)
if(!(r>=0&&r<d.length))return A.a(d,r)
d[r]=s},
ms(a,b,c,d){var s,r,q,p,o=b-d
if(o===0)for(s=b-1,r=a.length,q=c.length;s>=0;--s){if(!(s<r))return A.a(a,s)
p=a[s]
if(!(s<q))return A.a(c,s)
o=p-c[s]
if(o!==0)return o}return o},
vk(a,b,c,d,e){var s,r,q,p,o,n
for(s=a.length,r=c.length,q=e.$flags|0,p=0,o=0;o<d;++o){if(!(o<s))return A.a(a,o)
n=a[o]
if(!(o<r))return A.a(c,o)
p+=n+c[o]
q&2&&A.b(e)
if(!(o<e.length))return A.a(e,o)
e[o]=p&65535
p=p>>>16}for(o=d;o<b;++o){if(!(o>=0&&o<s))return A.a(a,o)
p+=a[o]
q&2&&A.b(e)
if(!(o<e.length))return A.a(e,o)
e[o]=p&65535
p=p>>>16}q&2&&A.b(e)
if(!(b>=0&&b<e.length))return A.a(e,b)
e[b]=p},
jY(a,b,c,d,e){var s,r,q,p,o,n
for(s=a.length,r=c.length,q=e.$flags|0,p=0,o=0;o<d;++o){if(!(o<s))return A.a(a,o)
n=a[o]
if(!(o<r))return A.a(c,o)
p+=n-c[o]
q&2&&A.b(e)
if(!(o<e.length))return A.a(e,o)
e[o]=p&65535
p=0-(B.a.k(p,16)&1)}for(o=d;o<b;++o){if(!(o>=0&&o<s))return A.a(a,o)
p+=a[o]
q&2&&A.b(e)
if(!(o<e.length))return A.a(e,o)
e[o]=p&65535
p=0-(B.a.k(p,16)&1)}},
qK(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k
if(a===0)return
for(s=b.length,r=d.length,q=d.$flags|0,p=0;--f,f>=0;e=l,c=o){o=c+1
if(!(c<s))return A.a(b,c)
n=b[c]
if(!(e>=0&&e<r))return A.a(d,e)
m=a*n+d[e]+p
l=e+1
q&2&&A.b(d)
d[e]=m&65535
p=B.a.F(m,65536)}for(;p!==0;e=l){if(!(e>=0&&e<r))return A.a(d,e)
k=d[e]+p
l=e+1
q&2&&A.b(d)
d[e]=k&65535
p=B.a.F(k,65536)}},
vl(a,b,c){var s,r,q,p=b.length
if(!(c>=0&&c<p))return A.a(b,c)
s=b[c]
if(s===a)return 65535
r=c-1
if(!(r>=0&&r<p))return A.a(b,r)
q=B.a.T((s<<16|b[r])>>>0,a)
if(q>65535)return 65535
return q},
yk(a){var s=A.un(a,null)
if(s!=null)return s
throw A.d(A.M(a,null,null))},
S(a,b,c,d){var s,r=c?J.iW(a,d):J.ol(a,d)
if(a!==0&&b!=null)for(s=0;s<r.length;++s)r[s]=b
return r},
oq(a,b,c){var s,r,q=A.i([],c.l("m<0>"))
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.I)(a),++r)B.b.t(q,c.a(a[r]))
if(b)return q
q.$flags=1
return q},
v(a,b){var s,r
if(Array.isArray(a))return A.i(a.slice(0),b.l("m<0>"))
s=A.i([],b.l("m<0>"))
for(r=J.aw(a);r.C();)B.b.t(s,r.gJ())
return s},
qb(a,b,c){var s,r=J.iW(a,c)
for(s=0;s<a;++s)B.b.h(r,s,b.$1(s))
return r},
qc(a,b){var s=A.oq(a,!1,b)
s.$flags=3
return s},
eE(a,b,c){var s,r,q,p,o
A.bt(b,"start")
s=c==null
r=!s
if(r){q=c-b
if(q<0)throw A.d(A.aO(c,b,null,"end",null))
if(q===0)return""}if(Array.isArray(a)){p=a
o=p.length
if(s)c=o
return A.qp(b>0||c<o?p.slice(b,c):p)}if(t.hD.b(a))return A.ut(a,b,c)
if(r)a=J.tj(a,c)
if(b>0)a=J.ku(a,b)
s=A.v(a,t.p)
return A.qp(s)},
ut(a,b,c){var s=a.length
if(b>=s)return""
return A.up(a,b,c==null||c>s?s:c)},
qx(a,b,c){var s=J.aw(b)
if(!s.C())return a
if(c.length===0){do a+=A.y(s.gJ())
while(s.C())}else{a+=A.y(s.gJ())
while(s.C())a=a+c+A.y(s.gJ())}return a},
ip(a){if(typeof a=="number"||A.kg(a)||a==null)return J.cO(a)
if(typeof a=="string")return JSON.stringify(a)
return A.qo(a)},
i1(a){return new A.i0(a)},
aV(a){return new A.bA(!1,null,null,a)},
tk(a,b,c){return new A.bA(!0,a,b,c)},
kv(a,b,c){return a},
oM(a){var s=null
return new A.ca(s,s,!1,s,s,a)},
qt(a,b){return new A.ca(null,null,!0,a,b,"Value not in range")},
aO(a,b,c,d,e){return new A.ca(b,c,!0,a,d,"Invalid value")},
b6(a,b,c){if(0>a||a>c)throw A.d(A.aO(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.d(A.aO(b,a,c,"end",null))
return b}return c},
bt(a,b){if(a<0)throw A.d(A.aO(a,0,null,b,null))
return a},
lh(a,b,c,d){return new A.iG(b,!0,a,d,"Index out of range")},
b7(a){return new A.hp(a)},
qA(a){return new A.jM(a)},
qw(a){return new A.eC(a)},
ax(a){return new A.ie(a)},
M(a,b,c){return new A.o(a,b,c)},
u_(a,b,c){var s,r
if(A.pi(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}s=A.i([],t.s)
B.b.t($.bl,a)
try{A.wW(a,s)}finally{if(0>=$.bl.length)return A.a($.bl,-1)
$.bl.pop()}r=A.qx(b,t.e7.a(s),", ")+c
return r.charCodeAt(0)==0?r:r},
ok(a,b,c){var s,r
if(A.pi(a))return b+"..."+c
s=new A.cd(b)
B.b.t($.bl,a)
try{r=s
r.a=A.qx(r.a,a,", ")}finally{if(0>=$.bl.length)return A.a($.bl,-1)
$.bl.pop()}s.a+=c
r=s.a
return r.charCodeAt(0)==0?r:r},
wW(a,b){var s,r,q,p,o,n,m,l=a.gG(a),k=0,j=0
for(;;){if(!(k<80||j<3))break
if(!l.C())return
s=A.y(l.gJ())
B.b.t(b,s)
k+=s.length+2;++j}if(!l.C()){if(j<=5)return
if(0>=b.length)return A.a(b,-1)
r=b.pop()
if(0>=b.length)return A.a(b,-1)
q=b.pop()}else{p=l.gJ();++j
if(!l.C()){if(j<=4){B.b.t(b,A.y(p))
return}r=A.y(p)
if(0>=b.length)return A.a(b,-1)
q=b.pop()
k+=r.length+2}else{o=l.gJ();++j
for(;l.C();p=o,o=n){n=l.gJ();++j
if(j>100){for(;;){if(!(k>75&&j>3))break
if(0>=b.length)return A.a(b,-1)
k-=b.pop().length+2;--j}B.b.t(b,"...")
return}}q=A.y(p)
r=A.y(o)
k+=r.length+q.length+4}}if(j>b.length+2){k+=5
m="..."}else m=null
for(;;){if(!(k>80&&b.length>3))break
if(0>=b.length)return A.a(b,-1)
k-=b.pop().length+2
if(m==null){k+=5
m="..."}}if(m!=null)B.b.t(b,m)
B.b.t(b,q)
B.b.t(b,r)},
qe(a,b,c,d,e){return new A.cR(a,b.l("@<0>").aA(c).aA(d).aA(e).l("cR<1,2,3,4>"))},
lG(a,b,c,d){var s
if(B.N===c){s=B.a.gI(a)
b=J.bz(b)
return A.m_(A.ce(A.ce($.ko(),s),b))}if(B.N===d){s=B.a.gI(a)
b=J.bz(b)
c=J.bz(c)
return A.m_(A.ce(A.ce(A.ce($.ko(),s),b),c))}s=B.a.gI(a)
b=J.bz(b)
c=J.bz(c)
d=J.bz(d)
d=A.m_(A.ce(A.ce(A.ce(A.ce($.ko(),s),b),c),d))
return d},
n(a){var s,r,q=$.ko()
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.I)(a),++r)q=A.ce(q,J.bz(a[r]))
return A.m_(q)},
o0(a){A.yK(a)},
ah:function ah(a,b,c){this.a=a
this.b=b
this.c=c},
mt:function mt(){},
mu:function mu(){},
mx:function mx(){},
a0:function a0(){},
i0:function i0(a){this.a=a},
ho:function ho(){},
bA:function bA(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ca:function ca(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
iG:function iG(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
hp:function hp(a){this.a=a},
jM:function jM(a){this.a=a},
eC:function eC(a){this.a=a},
ie:function ie(a){this.a=a},
jm:function jm(){},
hi:function hi(){},
my:function my(a){this.a=a},
o:function o(a,b,c){this.a=a
this.b=b
this.c=c},
iI:function iI(){},
f:function f(){},
Z:function Z(a,b,c){this.a=a
this.b=b
this.$ti=c},
fY:function fY(){},
E:function E(){},
cd:function cd(a){this.a=a},
mI:function mI(){this.b=this.a=0},
mD:function mD(a){this.a=a},
mA:function mA(){},
iz(a){var s=new A.la()
s.iD(a)
return s},
la:function la(){this.a=$
this.b=0
this.c=2147483647},
mp:function mp(){},
mT:function mT(){},
mq:function mq(){},
tu(a,b,c,d){var s=A.oZ(),r=A.oZ(),q=A.oZ(),p=new Uint16Array(16),o=new Uint32Array(573),n=new Uint8Array(573)
s=new A.kG(a,c,s,r,q,p,o,n)
s.km(b,d)
s.jU(B.ai)
return s},
pJ(a,b,c,d){var s,r=b*2,q=a.length
if(!(r>=0&&r<q))return A.a(a,r)
r=a[r]
s=c*2
if(!(s>=0&&s<q))return A.a(a,s)
s=a[s]
if(r>=s)if(r===s){if(!(b>=0&&b<573))return A.a(d,b)
r=d[b]
if(!(c>=0&&c<573))return A.a(d,c)
r=r<=d[c]}else r=!1
else r=!0
return r},
oZ(){return new A.mC()},
vn(a,b,c){var s,r,q,p,o,n,m,l=new Uint16Array(16)
for(s=0,r=1;r<=15;++r){s=s+c[r-1]<<1>>>0
if(!(r<16))return A.a(l,r)
l[r]=s}for(q=a.length,p=0;p<=b;++p){o=p*2
n=o+1
if(!(n<q))return A.a(a,n)
m=a[n]
if(m===0)continue
if(!(m<16))return A.a(l,m)
n=l[m]
if(!(m<16))return A.a(l,m)
l[m]=n+1
n=A.vo(n,m)
a.$flags&2&&A.b(a)
if(!(o<q))return A.a(a,o)
a[o]=n}},
vo(a,b){var s,r=0
do{s=A.bb(a,1)
r=(r|a&1)<<1>>>0
if(--b,b>0){a=s
continue}else break}while(!0)
return A.bb(r,1)},
qO(a){var s
if(a<256){if(!(a>=0))return A.a(B.at,a)
s=B.at[a]}else{s=256+A.bb(a,7)
if(!(s<512))return A.a(B.at,s)
s=B.at[s]}return s},
p0(a,b,c,d,e){return new A.mK(a,b,c,d,e)},
bb(a,b){if(a>=0)return B.a.aP(a,b)
else return B.a.aP(a,b)+B.a.N(2,(~b>>>0)+65536&65535)},
eO:function eO(a,b){this.a=a
this.b=b},
kG:function kG(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=null
_.e=_.d=0
_.x=_.w=_.r=_.f=$
_.y=2
_.id=_.go=_.fy=_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=_.ch=_.ay=_.ax=_.at=_.as=_.Q=$
_.k1=0
_.p3=_.p2=_.p1=_.ok=_.k4=_.k3=_.k2=$
_.p4=c
_.R8=d
_.RG=e
_.rx=f
_.ry=g
_.x1=_.to=$
_.x2=h
_.bf=_.aQ=_.bX=_.cj=_.bN=_.aL=_.bM=_.y2=_.y1=_.xr=$},
bv:function bv(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
mC:function mC(){this.c=this.b=this.a=$},
mK:function mK(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
li:function li(a,b){var _=this
_.a=a
_.b=null
_.c=b
_.e=_.d=0},
mo:function mo(){},
i7:function i7(a,b){this.a=a
this.b=b},
oh(a,b,c,d){var s,r,q=new A.fz(b)
if(d==null)d=0
if(c==null)c=a.length-d
s=a.length
if(d+c>s)c=s-d
r=t.D.b(a)?a:new Uint8Array(A.A(a))
s=J.U(B.d.gu(r),r.byteOffset+d,c)
q.b=s
q.d=s.length
return q},
fz:function fz(a){var _=this
_.b=null
_.c=0
_.d=$
_.a=a},
iH:function iH(){},
um(a,b){var s=b==null?32768:b
return new A.ev(new Uint8Array(s),a)},
ev:function ev(a,b){this.b=0
this.c=a
this.a=b},
jn:function jn(){},
xS(a,b){var s,r,q,p,o,n,m,l
if(a.length===0)A.D(B.o8)
if(!A.ym(a))A.D(B.o7)
s=A.i([],t.s)
r=null
try{p=A.yu(a)
o=A.yv(p.a)
A.wg(o.ch,new A.nz(s))
n=A.xX(o,p.b)
r=A.zy(A.xM(n.b,n.a,!1,b))}catch(m){q=A.f0(m)
l=A.y(q)
throw A.d(new A.er("No se pudo convertir el modelo: "+l))}if(J.bn(r)===0)throw A.d(B.o6)
return new A.lU(r,A.qc(s,t.N))},
ym(a){var s,r,q,p,o
if(a.length<12)return!1
s=A.eE(B.d.aX(a,0,4),0,null)
r=a[4]
q=a[5]
p=a[6]
o=a[7]
return s==="glTF"&&(r|q<<8|p<<16|o<<24)>>>0===2},
er:function er(a){this.a=a},
lU:function lU(a,b){this.a=a
this.b=b},
nz:function nz(a){this.a=a},
yr(){var s,r=A.hW(v.G.self)
if(typeof A.pg()=="function")A.D(A.aV("Attempting to rewrap a JS function."))
s=function(a,b){return function(c){return a(b,c,arguments.length)}}(A.w_,A.pg())
s[$.pm()]=A.pg()
r.onmessage=s},
x1(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=A.hW(a).data
if(e==null)return
s=A.hW(e)
try{k=s.buffer
k.toString
j=t.eb
r=j.a(k)
k=s.compress
k.toString
q=A.r1(k)
p=A.xS(B.o9.cW(r,0,null),q)
o=A.wv(p.a)
i={}
i.ok=!0
k=p.b
h=A.ai(k)
g=h.l("af<1,p>")
k=A.v(new A.af(k,h.l("p(1)").a(new A.nb()),g),g.l("a9.E"))
i.warnings=k
i.buffer=j.a(J.o7(o))
n=i
A.hW(v.G.self).postMessage(n,A.i([j.a(J.o7(o))],t.mk))}catch(f){m=A.f0(f)
i={}
i.ok=!1
i.error=J.cO(m)
l=i
A.hW(v.G.self).postMessage(l)}},
wv(a){if(a.byteOffset===0&&a.byteLength===J.tf(B.d.gu(a)))return a
return new Uint8Array(A.A(a))},
nb:function nb(){},
tZ(a,b){var s,r,q,p,o,n,m,l,k,j,i=b*72,h=a.byteLength
if(h<i)throw A.d(A.aV("interleaved holds "+h+" bytes; expected at least "+i+" for "+b+" unskinned vertices"))
s=J.U(B.aG.gu(a),a.byteOffset,a.byteLength)
h=12*b
r=new Uint8Array(h)
q=new Uint8Array(h)
h=8*b
p=new Uint8Array(h)
o=new Uint8Array(h)
h=16*b
n=new Uint8Array(h)
m=new Uint8Array(h)
for(l=0;l<b;++l){k=l*72
h=l*12
j=h+12
B.d.a1(r,h,j,s,k)
B.d.a1(q,h,j,s,k+12)
j=l*8
h=j+8
B.d.a1(p,j,h,s,k+24)
B.d.a1(o,j,h,s,k+32)
h=l*16
j=h+16
B.d.a1(n,h,j,s,k+40)
B.d.a1(m,h,j,s,k+56)}return new A.m6(r,q,p,o,n,m)},
m6:function m6(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
xM(b7,b8,b9,c0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5={},b6=new A.mI()
b6.iV(A.xw(b8))
b6=A.tv(b6)
s=A.tQ(6087909)
r=t.N
q=t.mU
p=A.C(q,t.h)
o=t.oI
n=A.i([],o)
m=A.i([],t.i5)
l=new A.lX(b6,A.lx(r),A.lx(r),new A.lZ(),s,A.C(q,t.J),p,n,A.C(q,t.E),A.C(q,t.M),A.C(q,t.U),m)
l.e="flutter_scene glTF importer"
b6=A.i([],o)
for(r=b7.c,q=s.a,k=0;k<r.length;++k)b6.push(new A.X(q,s.b++))
j=A.yf(b7)
s=A.i([],t.o6)
for(q=b7.x,m=j.length,k=0;k<q.length;++k){i=q[k]
if(!(k<m))return A.a(j,k)
s.push(A.vZ(l,i,b7,b8,!1,c0,j[k]))}q=A.i([],o)
for(m=b7.w,i=m.length,h=0;h<m.length;m.length===i||(0,A.I)(m),++h)q.push(A.vW(l,m[h],s))
b5.a=null
g=new A.ny(b5,q,l)
f=A.xL(b7,b8)
s=t.p
e=A.C(s,t.L)
d=A.lx(s)
for(k=0;k<r.length;++k){c=r[k]
b=c.b
if(b==null)continue
if(c.c!=null)J.kp(e.d8(b,new A.nx()),k)
else d.t(0,b)}a=A.C(t.iu,t.o3)
for(s=b7.d,a0=0;a0<s.length;++a0){A.yU(s[a0])
m=new A.nw(b7,a0,e,f,l,b8,g)
i=e.i(0,a0)
i=i==null?null:J.py(i)
a1=i===!0
if(d.a7(0,a0)||!a1)a.h(0,new A.ae(a0,!1),m.$1(!1))
if(a1)a.h(0,new A.ae(a0,!0),m.$1(!0))}m=A.i([],o)
for(i=b7.Q,a2=i.length,h=0;h<i.length;i.length===a2||(0,A.I)(i),++h)m.push(A.vY(l,i[h],b7,b8,b6,B.F))
for(i=t.aH,a2=b7.at,k=0;k<r.length;++k){c=r[k]
a3=A.i([],i)
a4=c.b
if(a4!=null&&a4<s.length){a5=a.i(0,new A.ae(a4,c.c!=null))
if(a5==null)a5=B.lQ
if(a5.length!==0)B.b.t(a3,A.x_(a5,c.y))}a6=c.d
if(a6!=null&&a6>=0&&a6<a2.length){if(a6>>>0!==a6||a6>=a2.length)return A.a(a2,a6)
a7=A.wY(a2[a6])
if(a7!=null)B.b.t(a3,a7)}if(!(k<b6.length))return A.a(b6,k)
a4=b6[k]
a8=A.rC(c.a,k)
a9=A.xC(c)
b0=A.i([],o)
for(b1=c.e,b2=b1.$ti,b1=new A.an(b1,b1.gn(0),b2.l("an<x.E>")),b2=b2.l("x.E");b1.C();){b3=b1.d
if(b3==null)b3=b2.a(b3)
if(b3>=0&&b3<b6.length){if(b3>>>0!==b3||b3>=b6.length)return A.a(b6,b3)
b0.push(b6[b3])}}b1=c.c
if(b1!=null&&b1<m.length){if(b1>>>0!==b1||b1>=m.length)return A.a(m,b1)
b1=m[b1]}else b1=null
p.h(0,a4,new A.et(a4,a8,a9,b0,a3,b1))}b4=b7.a
if(b4==null)b4=b7.b.length!==0?0:-1
s=b4>=0
if(s&&b4<b7.b.length){r=b7.b
if(!(b4>=0&&b4<r.length))return A.a(r,b4)
r=r[b4].b
p=r.$ti
r=new A.an(r,r.gn(0),p.l("an<x.E>"))
p=p.l("x.E")
while(r.C()){o=r.d
if(o==null)o=p.a(o)
if(o>=0&&o<b6.length){if(o>>>0!==o||o>=b6.length)return A.a(b6,o)
B.b.t(n,b6[o])}}}if(b7.ay.length!==0&&s&&b4<b7.b.length){s=b7.b
if(!(b4>=0&&b4<s.length))return A.a(s,b4)
A.wl(l,b7,q,b6,s[b4].b)}for(s=b7.as,r=s.length,h=0;h<s.length;s.length===r||(0,A.I)(s),++h)A.vT(l,s[h],b7,b8,b6,B.F)
return l},
vY(a,b,c,d,e,f){var s,r,q,p,o,n,m,l=b.b
if(l!=null){s=c.e
if(l>>>0!==l||l>=s.length)return A.a(s,l)
r=A.tM(f,A.bc(s[l],c.f,d))}else{l=b.d.a
s=J.P(l)
q=s.gn(l)*16
r=new Float32Array(q)
for(p=0;p<s.gn(l);++p){o=p*16
if(!(o<q))return A.a(r,o)
r[o]=1
n=o+5
if(!(n<q))return A.a(r,n)
r[n]=1
n=o+10
if(!(n<q))return A.a(r,n)
r[n]=1
o+=15
if(!(o<q))return A.a(r,o)
r[o]=1}}m=A.wz(a,r,B.od)
l=a.w.bh()
s=A.i([],t.oI)
for(q=b.d,o=q.$ti,q=new A.an(q,q.gn(0),o.l("an<x.E>")),o=o.l("x.E");q.C();){n=q.d
if(n==null)n=o.a(n)
if(n>=0&&n<e.length){if(n>>>0!==n||n>=e.length)return A.a(e,n)
s.push(e[n])}}q=b.c
if(q!=null&&q<e.length){if(q>>>0!==q||q>=e.length)return A.a(e,q)
q=e[q]}else q=null
a.Q.h(0,l,new A.eB(l,s,m,q))
return l},
vT(a9,b0,b1,b2,b3,b4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7=null,a8=A.i([],t.iw)
for(s=b0.b,r=s.length,q=b1.c,p=a9.w,o=p.a,n=a9.at,m=b0.c,l=b1.e,k=b1.f,j=0;j<s.length;s.length===r||(0,A.I)(s),++j){i=s[j]
h=i.b
if(h==null||h<0||h>=b3.length)continue
g=i.a
if(g<0||g>=m.length)continue
f=i.c
A:{if("translation"===f){e=B.dg
break A}if("rotation"===f){e=B.bn
break A}if("scale"===f){e=B.dh
break A}if("weights"===f){e=B.aK
break A}e=a7
break A}if(e==null)continue
if(!(g>=0&&g<m.length))return A.a(m,g)
d=m[g]
g=d.a
c=l.length
if(!(g>=0&&g<c))return A.a(l,g)
b=l[g]
g=d.b
if(!(g>=0&&g<c))return A.a(l,g)
a=l[g]
a0=A.bc(b,k,b2)
a1=A.bc(a,k,b2)
a2=d.c==="CUBICSPLINE"
B:{if(B.bn===e){g=4
break B}if(B.aK===e){g=a0.length
if(g===0)g=0
else{c=a2?3:1
c=B.a.T(a1.length,g*c)
g=c}break B}g=3
break B}if(e===B.aK&&g===0)continue
a3=A.tL(b4,A.yP(a1,g,a2),f)
if(h>>>0!==h||h>=b3.length)return A.a(b3,h)
g=b3[h]
if(h>>>0!==h||h>=q.length)return A.a(q,h)
c=A.rC(q[h].a,h)
a4=new Float32Array(A.A(a0))
a5=J.U(B.u.gu(a4),a4.byteOffset,a4.byteLength)
a4=new A.X(o,p.b++)
n.h(0,a4,new A.aJ(a4,B.bd,a7,a7,a7,a7,a5.length,a5))
a5=J.U(B.u.gu(a3),a3.byteOffset,a3.byteLength)
a6=new A.X(o,p.b++)
n.h(0,a6,new A.aJ(a6,B.bd,a7,a7,a7,a7,a5.length,a5))
B.b.t(a8,new A.i_(g,c,e,a4,a6))}if(a8.length===0)return
s=p.bh()
r=b0.a
if(r==null)r=""
a9.as.h(0,s,new A.dY(s,r,a8))},
wz(a,b,c){var s=null,r=J.U(B.u.gu(b),b.byteOffset,b.byteLength),q=a.w.bh()
a.at.h(0,q,new A.aJ(q,c,s,s,s,s,r.length,r))
return q},
x_(a,b){var s,r,q,p,o,n,m,l,k="morphWeights"
if(b==null)s=null
else{r=A.i([],t.A)
for(q=b.length,p=0;p<b.length;b.length===q||(0,A.I)(b),++p)r.push(new A.Q(b[p]))
s=new A.cu(r)}if(a.length===1){r=A.C(t.N,t.Z)
r.h(0,"geometry",new A.bK(B.b.gd0(a).a))
r.h(0,"material",new A.bK(B.b.gd0(a).b))
if(s!=null)r.h(0,k,s)
return A.id("mesh",r)}r=t.N
q=t.Z
o=A.C(r,q)
n=A.i([],t.A)
for(m=a.length,p=0;p<a.length;a.length===m||(0,A.I)(a),++p){l=a[p]
n.push(new A.cv(A.am(["geometry",new A.bK(l.a),"material",new A.bK(l.b)],r,q)))}o.h(0,"primitives",new A.cu(n))
if(s!=null)o.h(0,k,s)
return A.id("mesh",o)},
wY(a){var s,r="castsShadow",q=new A.R(new Float32Array(3))
q.bb(a.c)
s=A.am(["color",new A.eH(q),"intensity",new A.Q(A.ye(a))],t.N,t.Z)
switch(a.b){case"directional":s.h(0,r,B.bq)
return A.id("directionalLight",s)
case"point":q=a.e
s.h(0,"range",new A.Q(q==null?0:q))
return A.id("pointLight",s)
case"spot":q=new A.R(new Float32Array(3))
q.bc(0,0,1)
s.h(0,"direction",new A.eH(q))
q=a.e
s.h(0,"range",new A.Q(q==null?0:q))
s.h(0,"innerConeAngle",new A.Q(a.f))
s.h(0,"outerConeAngle",new A.Q(a.r))
s.h(0,r,B.bq)
return A.id("spotLight",s)}return null},
xC(a){var s,r,q,p,o,n=a.f
if(n!=null)return new A.fK(A.tN(B.F,n))
n=a.r
if(n==null)n=new A.R(new Float32Array(3))
n=n.a
s=n[0]
r=n[1]
n=n[2]
q=new A.R(new Float32Array(3))
q.bc(s,r,-n)
n=q
s=a.w
s=(s==null?A.oL():s).a
r=s[0]
q=s[1]
p=s[2]
s=s[3]
o=new A.bU(new Float32Array(4))
o.e8(-r,-q,p,s)
s=o
r=a.x
if(r==null){r=new A.R(new Float32Array(3))
r.bc(1,1,1)}q=new A.R(new Float32Array(3))
q.bb(r)
return A.uu(s,q,n)},
vU(a1,a2,a3,a4,a5,a6,a7,a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=null,a=A.yt(a3.e,a4,a3.f,B.F,a7,a2),a0=a.w
if(a.f){s=a.a
r="skinned_uv1_tangent"}else{s=a.a
if(a0!=null)r="unskinned_uv1_tangent"
else{q=A.tZ(A.a7(s,0,b),a.b)
p=q.a
o=p.length
n=q.b
m=o+n.length
l=q.c
k=m+l.length
j=q.d
i=k+j.length
h=q.e
g=i+h.length
q=q.f
f=new Uint8Array(g+q.length)
B.d.bT(f,0,p)
B.d.bT(f,o,n)
B.d.bT(f,m,l)
B.d.bT(f,k,j)
B.d.bT(f,i,h)
B.d.bT(f,g,q)
s=f
r="unskinned_soa_uv1_tangent"}}q=a1.w
p=q.bh()
o=a1.at
o.h(0,p,new A.aJ(p,B.ob,r,b,b,b,s.length,s))
n=q.bh()
m=a.e?"uint32":"uint16"
l=a.c
o.h(0,n,new A.aJ(n,B.oc,b,m,b,b,l.length,l))
if(a0!=null){e=new A.eN(A.i([],t.a))
m=new A.mW(e)
m.$1(a0.c)
l=a0.d
k=l!=null
if(k)m.$1(l)
l=a0.e
j=l!=null
if(j)m.$1(l)
d=e.cn()
m=q.bh()
o.h(0,m,new A.aJ(m,B.bd,b,b,b,b,d.length,d))
o=a0.a
c=new A.lE(m,o,k,j,a8,a6)}else c=b
return a1.cB(new A.cY(p,n,a5,c,q.bh()),t.fH).a},
xk(a,b,c,d,e,f){var s,r,q,p,o,n,m,l=null,k=a.a
if(!(k.W("JOINTS_0")&&k.W("WEIGHTS_0"))||f==null||J.o8(f))return A.xt(a,b)
s=new A.bY(0,0,0,0,0,0,!0)
for(k=J.aw(f);k.C();){r=e.i(0,k.gJ())
if(r!=null&&c<r.length){if(!(c<r.length))return A.a(r,c)
q=r[c]}else q=l
if(q==null||q.r)return l
s.hI(q)}if(s.r)return l
k=s.a
p=s.b
o=s.f
n=new A.R(new Float32Array(3))
n.bc(k,p,-o)
o=s.d
p=s.e
k=s.c
m=new A.R(new Float32Array(3))
m.bc(o,p,-k)
return new A.i6(n,m)},
xt(a,b){var s,r,q,p,o,n,m,l,k=a.a.i(0,"POSITION")
if(k==null)return null
s=b.e
if(k>>>0!==k||k>=s.length)return A.a(s,k)
r=s[k]
q=r.r
p=r.w
if(q!=null&&q.length>=3&&p!=null&&p.length>=3){s=q.length
if(0>=s)return A.a(q,0)
o=q[0]
if(1>=s)return A.a(q,1)
s=q[1]
if(2>=p.length)return A.a(p,2)
n=p[2]
m=new A.R(new Float32Array(3))
m.bc(o,s,-n)
n=p.length
if(0>=n)return A.a(p,0)
s=p[0]
if(1>=n)return A.a(p,1)
n=p[1]
if(2>=q.length)return A.a(q,2)
o=q[2]
l=new A.R(new Float32Array(3))
l.bc(s,n,-o)
return new A.i6(m,l)}return null},
vW(a4,a5,a6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=null,a0=a5.b,a1=a0==null,a2=a1?a:a0.a,a3=A.am(["baseColor",new A.cU(A.bi(a2,0,1),A.bi(a2,1,1),A.bi(a2,2,1),A.bi(a2,3,1)),"doubleSided",new A.dZ(a5.x),"alphaMode",new A.eD(a5.r.toLowerCase()),"alphaCutoff",new A.Q(a5.w)],t.N,t.Z)
A.aB(a3,"baseColorTexture",a1?a:a0.b,a6)
if(a5.y){a1=a4.w.bh()
s=a5.a
return a4.cB(A.os(a1,s==null?"":s,a3,"unlit"),t.l).a}s=a1?a:a0.c
a3.h(0,"metallic",new A.Q(s==null?0:s))
s=a1?a:a0.d
a3.h(0,"roughness",new A.Q(s==null?0.5:s))
s=a5.f
a3.h(0,"emissive",new A.cU(A.bi(s,0,0),A.bi(s,1,0),A.bi(s,2,0),1))
a3.h(0,"emissiveStrength",new A.Q(a5.ax))
s=a5.d
r=s==null?a:s.d
a3.h(0,"occlusionStrength",new A.Q(r==null?1:r))
r=a5.c
if((r==null?a:r.c)!=null){q=r.c
q.toString
a3.h(0,"normalScale",new A.Q(q))}A.aB(a3,"metallicRoughnessTexture",a1?a:a0.e,a6)
A.aB(a3,"normalTexture",r,a6)
A.aB(a3,"occlusionTexture",s,a6)
A.aB(a3,"emissiveTexture",a5.e,a6)
p=a5.z
a1=p==null
if(!a1){a3.h(0,"anisotropy",new A.Q(p.a))
a3.h(0,"anisotropyRotation",new A.Q(p.b))
A.aB(a3,"anisotropyTexture",p.c,a6)}o=a5.Q
s=o==null
if(!s){a3.h(0,"clearcoat",new A.Q(o.a))
a3.h(0,"clearcoatRoughness",new A.Q(o.c))
A.aB(a3,"clearcoatTexture",o.b,a6)
A.aB(a3,"clearcoatRoughnessTexture",o.d,a6)
r=o.e
A.aB(a3,"clearcoatNormalTexture",r,a6)
if((r==null?a:r.c)!=null){r=r.c
r.toString
q=new Float32Array(2)
q[1]=r
q[0]=r
a3.h(0,"clearcoatNormalScale",new A.dK(new A.eI(q)))}}n=a5.as
r=n==null
if(!r){a3.h(0,"diffuseTransmission",new A.Q(n.a))
a3.h(0,"diffuseTransmissionColor",A.mY(n.c,1))
A.aB(a3,"diffuseTransmissionTexture",n.b,a6)
A.aB(a3,"diffuseTransmissionColorTexture",n.d,a6)}q=a5.at
a3.h(0,"dispersion",new A.Q(q))
m=a5.ay
a3.h(0,"ior",new A.Q(m))
l=a5.ch
k=l==null
if(!k){a3.h(0,"iridescence",new A.Q(l.a))
a3.h(0,"iridescenceIor",new A.Q(l.c))
a3.h(0,"iridescenceThicknessMinimum",new A.Q(l.d))
a3.h(0,"iridescenceThicknessMaximum",new A.Q(l.e))
A.aB(a3,"iridescenceTexture",l.b,a6)
A.aB(a3,"iridescenceThicknessTexture",l.f,a6)}j=a5.CW
i=j==null
if(!i){a3.h(0,"sheenColor",A.mY(j.a,1))
a3.h(0,"sheenRoughness",new A.Q(j.c))
A.aB(a3,"sheenColorTexture",j.b,a6)
A.aB(a3,"sheenRoughnessTexture",j.d,a6)}h=a5.cx
g=h==null
if(!g){a3.h(0,"specular",new A.Q(h.a))
a3.h(0,"specularColor",A.mY(h.c,1))
A.aB(a3,"specularTexture",h.b,a6)
A.aB(a3,"specularColorTexture",h.d,a6)}f=a5.cy
e=f==null
if(!e){a3.h(0,"transmission",new A.Q(f.a))
A.aB(a3,"transmissionTexture",f.b,a6)}d=a5.db
c=d!=null
if(c){a3.h(0,"thickness",new A.Q(d.a))
b=d.c
if(isFinite(b))a3.h(0,"attenuationDistance",new A.Q(b))
a3.h(0,"attenuationColor",A.mY(d.d,1))
A.aB(a3,"thicknessTexture",d.b,a6)}b=a4.w.bh()
a1=!a1||!s||!r||q!==0||m!==1.5||!k||!i||!g||!e||c?"physical":"physicallyBased"
s=a5.a
return a4.cB(A.os(b,s==null?"":s,a3,a1),t.l).a},
aB(a,b,c,d){var s,r,q,p,o,n,m,l,k=null
if(c==null)return
s=c.a
if(s<0||s>=d.length)return
if(!(s>=0&&s<d.length))return A.a(d,s)
r=d[s]
if(r!=null)a.h(0,b,new A.bK(r))
q=c.e
s=q==null
p=s?k:q.d
if(p==null)p=c.b
if(!s||p!==0){o=A.bi(s?k:q.a,0,0)
n=A.bi(s?k:q.a,1,0)
m=new A.eI(new Float32Array(2))
m.f5(o,n)
o=A.bi(s?k:q.c,0,1)
n=A.bi(s?k:q.c,1,1)
l=new A.eI(new Float32Array(2))
l.f5(o,n)
s=s?k:q.b
if(s==null)s=0
a.h(0,b+"Transform",new A.cv(A.am(["offset",new A.dK(m),"scale",new A.dK(l),"rotation",new A.Q(s),"texCoord",new A.em(p)],t.N,t.Z)))}},
mY(a,b){return new A.cU(A.bi(a,0,1),A.bi(a,1,1),A.bi(a,2,1),b)},
vZ(a,b,c,d,e,f,a0){var s,r,q,p,o,n,m,l,k,j,i,h=null,g=b.c
if(g==null)g=b.a
if(g==null||g<0||g>=c.y.length)return h
s=c.y
if(g>>>0!==g||g>=s.length)return A.a(s,g)
r=s[g]
s=r.b
if(s!=null){q=c.f
if(s>>>0!==s||s>=q.length)return A.a(q,s)
p=q[s]
s=p.c
o=A.wc(A.a4(d,s,s+p.b),r.c,g)
if(o!=null){n=o.a
m=n.ig(B.a5)
l=a0===B.K&&!o.b?B.v:a0
if(f){s=n.gaR()
q=n.ga8()
q=!(B.a.E(s,4)===0&&B.a.E(q,4)===0)
s=q}else s=!1
if(s)A.o0("fscene: texture "+n.gaR()+"x"+n.ga8()+" is not a multiple of 4, storing it uncompressed. Resize it, or pass alignForCompression to resample it.")
if(f){s=n.gaR()
q=n.ga8()
k=B.a.E(s,4)===0&&B.a.E(q,4)===0}else k=!1
j=k?A.zz(A.y3(m,n.gaR(),n.ga8(),l,!0,!0)):m
s=a.w
q=s.bh()
i=k?"ktx2":"rgba8"
a.at.h(0,q,new A.aJ(q,B.cU,h,i,n.gaR(),n.ga8(),j.length,j))
return a.cB(new A.cF(q,h,a0.b,s.bh()),t.os).a}}s=r.a
if(s!=null)return a.cB(new A.cF(h,new A.i2(s),a0.b,a.w.bh()),t.os).a
return h},
wc(a,b,c){var s,r
if(A.yn(a)||b==="image/ktx2")return A.wb(a,c)
s=A.y7(a)
r=s==null?null:s.b6(a,null)
if(r==null)return null
return new A.dP(r.lq(B.f,4),!0)},
wb(a,b){var s,r,q,p,o,n,m,l,k,j,i,h="fsBlockFormat"
try{s=A.yO(a)
if(s.z.W(h)){n=s
m=n.z.i(0,h)
if(m!=null&&B.a3.be(m)!=="universal/1")A.D(A.au("Unsupported block format: "+B.a3.be(m)))
l=n.w.length
if(0>=l)A.D(A.au("No level 0 in texture"))
k=A.ry(n.c,Math.max(1,n.d),0)
l=k.b
j=k.a
r=new A.hM(j,A.y_(A.wX(n,0),l,j),l)
l=A.rk(r.b,r.c,r.a)
return new A.dP(l,!0)}q=A.xY(s)
p=B.b.gd0(q.a)
n=A.rk(p.c,p.a,p.b)
l=q.b
return new A.dP(n,l)}catch(i){o=A.f0(i)
A.o0("fscene: could not decode KTX2 glTF image "+b+" ("+A.y(o)+"), dropping the texture")
return null}},
rk(a,b,c){var s=null,r=new A.c6(s,s,s,s,0,B.i,0,0)
r.iM(s,B.d.gu(a),a.byteOffset,s,B.f,0,0,B.i,c,s,0,4,B.a5,s,B.f,s,s,b,!1)
return r},
bi(a,b,c){var s
if(a!=null&&a.length>b){if(!(b<a.length))return A.a(a,b)
s=a[b]}else s=c
return s},
xw(a){var s,r,q
for(s=a.length,r=2166136261,q=0;q<s;++q)r=((r^a[q])>>>0)*16777619>>>0
return r===0?1:r},
wl(a5,a6,a7,a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3="materialsVariants",a4=A.C(t.p,t.k1)
for(s=a6.c,r=a6.d,q=t.N,p=t.Z,o=0;o<s.length;++o){n=s[o].b
if(n==null||n<0||n>=r.length)continue
if(n>>>0!==n||n>=r.length)return A.a(r,n)
m=r[n].b
l=m.length
k=0
j=0
for(;j<m.length;m.length===l||(0,A.I)(m),++j){i=m[j]
if(i.d!==4)continue
h=i.e
if(h.a!==0){g=A.C(q,p)
for(h=new A.dk(h,h.r,h.e,A.l(h).l("dk<1,2>"));h.C();){f=h.d
e=f.b
if(e>=0&&e<a7.length){d=f.a
if(!(e>=0&&e<a7.length))return A.a(a7,e)
g.h(0,""+d,new A.bK(a7[e]))}}if(g.a!==0){c=i.c
h=a4.d8(o,new A.n4())
e=A.C(q,p)
if(!(o<a8.length))return A.a(a8,o)
e.h(0,"node",new A.fX(a8[o]))
e.h(0,"primitive",new A.em(k))
if(c!=null&&c>=0&&c<a7.length){if(c>>>0!==c||c>=a7.length)return A.a(a7,c)
e.h(0,"default",new A.bK(a7[c]))}e.h(0,"materials",new A.cv(g))
J.kp(h,new A.cv(e))}}++k}}if(a4.a===0)return
a5.c.t(0,a3)
r=t.A
m=A.i([],r)
for(l=a6.ay,h=l.length,j=0;j<l.length;l.length===h||(0,A.I)(l),++j)m.push(new A.eD(l[j]))
b=new A.cu(m)
for(m=a9.$ti,l=new A.an(a9,a9.gn(0),m.l("an<x.E>")),h=a5.y,g=t.t,m=m.l("x.E");l.C();){e=l.d
if(e==null)e=m.a(e)
if(e<0||e>=a8.length)continue
a=A.i([e],g)
a0=A.i([],r)
for(o=0;o<a.length;++o){d=a4.i(0,a[o])
B.b.eI(a0,d==null?B.lR:d)
if(!(o<a.length))return A.a(a,o)
d=a[o]
if(!(d>=0&&d<s.length))return A.a(s,d)
d=s[d].e
a1=d.$ti
d=new A.an(d,d.gn(0),a1.l("an<x.E>"))
a1=a1.l("x.E")
while(d.C()){a2=d.d
if(a2==null)a2=a1.a(a2)
if(a2>=0&&a2<s.length)B.b.t(a,a2)}}if(a0.length===0)continue
if(e>>>0!==e||e>=a8.length)return A.a(a8,e)
e=h.i(0,a8[e]).e
d=A.am(["variants",b,"bindings",new A.cu(a0)],q,p)
B.b.t(e,new A.fd(a3,d))}},
ny:function ny(a,b,c){this.a=a
this.b=b
this.c=c},
nx:function nx(){},
nw:function nw(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g},
mW:function mW(a){this.a=a},
n4:function n4(){},
xL(e1,e2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7=t.p,d8=A.C(d7,t.aq),d9=e1.c,e0=d9.length
if(e0===0)return d8
s=A.S(e0,-1,!1,d7)
for(r=0;r<d9.length;++r)for(q=d9[r].e,p=q.$ti,q=new A.an(q,q.gn(0),p.l("an<x.E>")),p=p.l("x.E");q.C();){o=q.d
if(o==null)o=p.a(o)
if(o>=0&&o<e0)B.b.h(s,o,r)}for(e0=e1.d,q=t.gq,p=t.oe,o=t.e6,n=t.a1,m=e1.as,l=e1.e,k=e1.f,j=t.i,i=t.o0,h=e1.Q,g=0;g<d9.length;++g){f=d9[g]
e=f.c
if(e==null||f.b==null)continue
d=f.b
d.toString
if(d<0||d>=e0.length)continue
if(e>>>0!==e||e>=h.length)return A.a(h,e)
c=h[e]
b=c.d
if(b.gn(0)===0)continue
e=A.C(d7,d7)
for(a=b.a,a0=J.P(a),a1=b.$ti,a2=a1.y[1],a3=0;a3<a0.gn(a);++a3)e.h(0,a2.a(a0.i(a,a3)),a3)
a4=A.xo(c,e1,e2)
a5=A.u7([0],j)
a6=A.i([],i)
for(a2=m.length,a7=0;a7<m.length;m.length===a2||(0,A.I)(m),++a7){a8=m[a7]
for(a9=a8.b,b0=a9.length,b1=a8.c,b2=0;b2<a9.length;a9.length===b0||(0,A.I)(a9),++b2){b3=a9[b2]
b4=b3.b
if(b4==null)continue
if(!e.W(b4))continue
b5=b3.a
if(b5<0||b5>=b1.length)continue
if(!(b5>=0&&b5<b1.length))return A.a(b1,b5)
b6=b1[b5]
b5=b6.a
b7=l.length
if(!(b5>=0&&b5<b7))return A.a(l,b5)
b8=l[b5]
b5=b6.b
if(!(b5>=0&&b5<b7))return A.a(l,b5)
b9=l[b5]
c0=A.bc(b8,k,e2)
c1=A.bc(b9,k,e2)
b5=b3.c
if(b5==="translation"||b5==="rotation"||b5==="scale"){B.b.t(a6,new A.dO(b4,b5,c0,c1,b6.c==="CUBICSPLINE"))
for(b4=c0.length,c2=0;c2<b4;++c2)a5.t(0,c0[c2])}}}c3=A.C(d7,n)
for(a2=a6.length,a7=0;a7<a6.length;a6.length===a2||(0,A.I)(a6),++a7){c4=a6[a7]
J.kp(c3.d8(c4.a,new A.nv()),c4)}c5=A.v(a5,a5.$ti.c)
B.b.dm(c5)
c6=A.C(d7,o)
for(a2=new A.an(b,b.gn(0),a1.l("an<x.E>")),a1=a1.l("x.E");a2.C();){a9=a2.d
A.w1(a9==null?a1.a(a9):a9,e1,s,e,c6)}c7=A.i([],p)
if(!(d>=0&&d<e0.length))return A.a(e0,d)
d=e0[d].b
a1=d.length
a7=0
for(;a7<d.length;d.length===a1||(0,A.I)(d),++a7){c8=d[a7]
if(c8.d!==4)continue
a2=c8.a
if(!a2.W("JOINTS_0")||!a2.W("WEIGHTS_0")){B.b.t(c7,null)
continue}c9=A.w4(c8,e1,e2,a0.gn(a))
d0=new A.bY(0,0,0,0,0,0,!0)
d1=a0.gn(a)
if(d1<0)A.D(A.aV("Length must be a non-negative integer: "+d1))
d2=A.i(new Array(d1),q)
for(d3=0;d3<d1;++d3)d2[d3]=A.lB()
d4=new A.bY(0,0,0,0,0,0,!0)
for(a2=c5.length,b2=0;b2<c5.length;c5.length===a2||(0,A.I)(c5),++b2){A.vV(c3,a4,e,b,d2,s,c6,c5[b2])
for(d5=0;d5<a0.gn(a);++d5){if(!(d5<c9.length))return A.a(c9,d5)
d6=c9[d5]
if(d6.r)continue
d4.a=d6.a
d4.b=d6.b
d4.c=d6.c
d4.d=d6.d
d4.e=d6.e
d4.f=d6.f
d4.r=!1
if(!(d5<d2.length))return A.a(d2,d5)
d4.mk(d2[d5])
d0.hI(d4)}}B.b.t(c7,d0.r?null:d0)}d8.h(0,g,c7)}return d8},
xy(a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=a2.length
if(0>=a1)return A.a(a2,0)
s=a2[0]
if(1>=a1)return A.a(a2,1)
r=a2[1]
if(2>=a1)return A.a(a2,2)
q=a2[2]
if(3>=a1)return A.a(a2,3)
p=a2[3]
a1=a3.length
if(0>=a1)return A.a(a3,0)
o=a3[0]
if(1>=a1)return A.a(a3,1)
n=a3[1]
if(2>=a1)return A.a(a3,2)
m=a3[2]
if(3>=a1)return A.a(a3,3)
l=a3[3]
k=s*o+r*n+q*m+p*l
if(k<0){o=-o
n=-n
m=-m
l=-l
k=-k}if(k>0.9995){j=s+(o-s)*a4
i=r+(n-r)*a4
h=q+(m-q)*a4
g=p+(l-p)*a4
f=1/Math.sqrt(j*j+i*i+h*h+g*g)
return A.i([j*f,i*f,h*f,g*f],t.n)}e=A.xv(k)
d=e*a4
c=Math.sin(d)
b=Math.sin(e)
a=Math.cos(d)-k*c/b
a0=c/b
return A.i([s*a+o*a0,r*a+n*a0,q*a+m*a0,p*a+l*a0],t.n)},
xv(a){if(a<=-1)return 3.141592653589793
if(a>=1)return 0
return Math.acos(a)},
w1(c2,c3,c4,c5,c6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9=c4.length,c0=c3.c,c1=c2
for(;;){if(!(c1>=0&&!c6.W(c1)))break
if(!(c1>=0&&c1<c0.length))return A.a(c0,c1)
s=c0[c1]
r=s.f
if(r!=null){q=new A.aI(new Float32Array(16))
q.bb(r)
p=new Float32Array(3)
o=new A.R(p)
n=new Float32Array(4)
m=new A.bU(n)
n[3]=1
l=new Float32Array(3)
k=new A.R(l)
l[2]=1
l[1]=1
l[0]=1
j=$.qh
if(j==null)j=$.qh=new A.R(new Float32Array(3))
i=r.a
h=i[0]
g=i[1]
f=i[2]
e=j.a
e.$flags&2&&A.b(e)
e[2]=f
e[1]=g
e[0]=h
d=Math.sqrt(j.gd4())
h=i[4]
g=i[5]
e[2]=i[6]
e[1]=g
e[0]=h
c=Math.sqrt(j.gd4())
h=i[8]
g=i[9]
e[2]=i[10]
e[1]=g
e[0]=h
b=Math.sqrt(j.gd4())
h=i[0]
g=i[5]
f=i[1]
e=i[4]
a=h*g-f*e
a0=i[6]
a1=i[2]
a2=h*a0-a1*e
a3=i[7]
a4=i[3]
a5=h*a3-a4*e
a6=f*a0-a1*g
a7=f*a3-a4*g
a8=a1*a3-a4*a0
a0=i[8]
a4=i[9]
a3=i[10]
a1=i[11]
g=i[12]
if(-(a4*a8-a3*a7+a1*a6)*g+(a0*a8-a3*a5+a1*a2)*i[13]-(a0*a7-a4*a5+a1*a)*i[14]+(a0*a6-a4*a2+a3*a)*i[15]<0)d=-d
p[0]=g
p[1]=i[13]
p[2]=i[14]
a9=1/d
b0=1/c
b1=1/b
b2=$.qf
if(b2==null)b2=$.qf=new A.aI(new Float32Array(16))
b2.bb(r)
r=b2.a
p=r[0]
r.$flags&2&&A.b(r)
r[0]=p*a9
r[1]=r[1]*a9
r[2]=r[2]*a9
r[4]=r[4]*b0
r[5]=r[5]*b0
r[6]=r[6]*b0
r[8]=r[8]*b1
r[9]=r[9]*b1
r[10]=r[10]*b1
b3=$.qg
if(b3==null)b3=$.qg=new A.j8(new Float32Array(9))
b4=b3.a
p=r[0]
b4.$flags&2&&A.b(b4)
b4[0]=p
b4[1]=r[1]
b4[2]=r[2]
b4[3]=r[4]
b4[4]=r[5]
b4[5]=r[6]
b4[6]=r[8]
b4[7]=r[9]
b4[8]=r[10]
r=b4[0]
p=b4[4]
i=b4[8]
h=0+r+p+i
if(h>0){b5=Math.sqrt(h+1)
n[3]=b5*0.5
b5=0.5/b5
n[0]=(b4[5]-b4[7])*b5
n[1]=(b4[6]-b4[2])*b5
n[2]=(b4[1]-b4[3])*b5}else{if(r<p)b6=p<i?2:1
else b6=r<i?2:0
b7=(b6+1)%3
b8=(b6+2)%3
r=b6*3
p=r+b6
if(!(p<9))return A.a(b4,p)
p=b4[p]
i=b7*3
h=i+b7
if(!(h<9))return A.a(b4,h)
h=b4[h]
g=b8*3
f=g+b8
if(!(f<9))return A.a(b4,f)
b5=Math.sqrt(p-h-b4[f]+1)
n[b6]=b5*0.5
b5=0.5/b5
f=i+b8
if(!(f<9))return A.a(b4,f)
f=b4[f]
h=g+b7
if(!(h<9))return A.a(b4,h)
n[3]=(f-b4[h])*b5
h=r+b7
if(!(h<9))return A.a(b4,h)
h=b4[h]
i+=b6
if(!(i<9))return A.a(b4,i)
n[b7]=(h+b4[i])*b5
r+=b8
if(!(r<9))return A.a(b4,r)
r=b4[r]
g+=b6
if(!(g<9))return A.a(b4,g)
n[b8]=(r+b4[g])*b5}l[0]=d
l[1]=c
l[2]=b}else{r=s.r
if(r==null)r=new A.R(new Float32Array(3))
o=new A.R(new Float32Array(3))
o.bb(r)
m=s.w
if(m==null){r=new Float32Array(4)
m=new A.bU(r)
r[3]=1}m.m1()
r=s.x
if(r==null){r=new Float32Array(3)
p=new A.R(r)
r[2]=1
r[1]=1
r[0]=1
r=p}k=new A.R(new Float32Array(3))
k.bb(r)
q=null}c6.h(0,c1,new A.kb(o,m,k,q))
if(!c5.W(c1))break
if(!(c1<b9))return A.a(c4,c1)
c1=c4[c1]}},
vV(a,b,c,d,e,f,g,a0){var s,r,q,p,o,n,m,l,k,j,i=t.md,h=new A.mX(A.C(t.p,i),g,a,a0)
for(s=d.a,r=J.P(s),q=f.length,p=d.$ti.y[1],o=0;o<r.gn(s);++o){n=p.a(r.i(s,o))
m=A.lB()
for(;;){if(!(n>=0&&c.W(n)))break
l=h.$1(n)
k=new A.aI(new Float32Array(16))
k.bb(l)
k.hS(m)
i.a(k)
if(!(n>=0&&n<q))return A.a(f,n)
n=f[n]
m=k}if(!(o<b.length))return A.a(b,o)
j=b[o]
k=new A.aI(new Float32Array(16))
k.bb(m)
k.hS(j)
i.a(k)
if(!(o<e.length))return A.a(e,o)
e[o].bb(k)}},
xo(a5,a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=A.i([],t.gq),a4=a5.b
if(a4==null){for(a4=a5.d.a,s=J.P(a4),r=0;r<s.gn(a4);++r)B.b.t(a3,A.lB())
return a3}s=a6.e
if(a4>>>0!==a4||a4>=s.length)return A.a(s,a4)
q=A.bc(s[a4],a6.f,a7)
for(a4=a5.d.a,s=J.P(a4),p=q.length,r=0;r<s.gn(a4);++r){o=r*16
if(!(o<p))return A.a(q,o)
n=q[o]
m=o+1
if(!(m<p))return A.a(q,m)
m=q[m]
l=o+2
if(!(l<p))return A.a(q,l)
l=q[l]
k=o+3
if(!(k<p))return A.a(q,k)
k=q[k]
j=o+4
if(!(j<p))return A.a(q,j)
j=q[j]
i=o+5
if(!(i<p))return A.a(q,i)
i=q[i]
h=o+6
if(!(h<p))return A.a(q,h)
h=q[h]
g=o+7
if(!(g<p))return A.a(q,g)
g=q[g]
f=o+8
if(!(f<p))return A.a(q,f)
f=q[f]
e=o+9
if(!(e<p))return A.a(q,e)
e=q[e]
d=o+10
if(!(d<p))return A.a(q,d)
d=q[d]
c=o+11
if(!(c<p))return A.a(q,c)
c=q[c]
b=o+12
if(!(b<p))return A.a(q,b)
b=q[b]
a=o+13
if(!(a<p))return A.a(q,a)
a=q[a]
a0=o+14
if(!(a0<p))return A.a(q,a0)
a0=q[a0]
a1=o+15
if(!(a1<p))return A.a(q,a1)
a1=q[a1]
a2=new A.aI(new Float32Array(16))
a2.f4(n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1)
B.b.t(a3,a2)}return a3},
w4(a3,a4,a5,a6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1={},a2=J.dh(a6,t.bK)
for(s=0;s<a6;++s)a2[s]=new A.bY(0,0,0,0,0,0,!0)
r=a4.e
a1.a=r
q=a4.f
a1.b=q
a1.c=a5
if(a3.f!=null){p=A.rr(r,a5,q,a3)
a1.a=p.a
a1.b=p.b
a1.c=p.c}o=new A.mZ(a1)
n=a3.a
m=n.i(0,"POSITION")
m.toString
l=o.$1(m)
m=n.i(0,"JOINTS_0")
m.toString
k=o.$1(m)
n=n.i(0,"WEIGHTS_0")
n.toString
j=o.$1(n)
n=l.length
i=n/3|0
for(m=k.length,h=j.length,g=0;g<i;++g){f=g*3
if(!(f<n))return A.a(l,f)
e=l[f]
d=f+1
if(!(d<n))return A.a(l,d)
c=l[d]
f+=2
if(!(f<n))return A.a(l,f)
b=l[f]
for(f=g*4,a=0;a<4;++a){d=f+a
if(!(d<h))return A.a(j,d)
if(j[d]<=0)continue
if(!(d<m))return A.a(k,d)
a0=B.c.j(k[d])
if(a0<0||a0>=a6)continue
if(!(a0>=0&&a0<a2.length))return A.a(a2,a0)
a2[a0].eS(e,c,b)}}return a2},
bY:function bY(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g},
nv:function nv(){},
dO:function dO(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
kb:function kb(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
mX:function mX(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
mZ:function mZ(a){this.a=a},
yP(a,b,c){var s,r,q,p,o,n,m
if(!c)return new Float32Array(A.A(a))
s=b*3
r=A.i([],t.n)
for(q=a.length,p=b*2,o=0;n=o+s,n<=q;o=n){m=o+b
B.b.eI(r,new Float32Array(a.subarray(m,A.bj(m,o+p,q))))}return new Float32Array(A.A(r))},
tN(a,b){var s,r,q,p,o,n=new Float32Array(16),m=new A.aI(n)
m.bb(b)
if(a!==B.F)return m
for(s=0;s<4;++s)for(r=s===2,q=s*4,p=0;p<4;++p)if(p===2!==r){o=q+p
if(!(o<16))return A.a(n,o)
n[o]=-n[o]}return m},
tM(a,b){var s,r,q,p,o,n,m,l,k,j,i=new Float32Array(A.A(b))
if(a!==B.F)return i
for(s=i.length,r=i.$flags|0,q=0;p=q+16,p<=s;q=p)for(o=0;o<4;++o)for(n=o===2,m=q+o*4,l=0;l<4;++l)if(l===2!==n){k=m+l
if(!(k<s))return A.a(i,k)
j=i[k]
r&2&&A.b(i)
i[k]=-j}return i},
tL(a,b,c){var s,r,q,p,o=new Float32Array(A.A(b))
if(a!==B.F)return o
switch(c){case"translation":for(s=o.length,r=o.$flags|0,q=2;q<s;q+=3){p=o[q]
r&2&&A.b(o)
o[q]=-p}break
case"rotation":for(s=o.length,r=o.$flags|0,q=0;q+3<s;q+=4){if(!(q<s))return A.a(o,q)
p=o[q]
r&2&&A.b(o)
o[q]=-p
p=q+1
if(!(p<s))return A.a(o,p)
o[p]=-o[p]}break}return o},
kX:function kX(a,b){this.a=a
this.b=b},
pB(a){var s=A.i([],t.t),r=A.i([],t.fC)
return new A.i3(a,s,r,new Int32Array(0))},
j7:function j7(a){this.a=a},
i3:function i3(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
cj:function cj(){var _=this
_.b=_.a=$
_.c=-1
_.d=null},
hN:function hN(){var _=this
_.e=null
_.b=_.a=$
_.c=-1
_.d=null},
ka:function ka(a){var _=this
_.y=a
_.e=null
_.b=_.a=$
_.c=-1
_.d=null},
k9:function k9(a){var _=this
_.y=a
_.e=null
_.b=_.a=$
_.c=-1
_.d=null},
ik:function ik(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.e=d
_.f=e
_.r=0
_.w=f
_.x=null},
lO:function lO(a,b,c){var _=this
_.a=a
_.b=b
_.d=c
_.e=null},
ky:function ky(a){this.a=-1
this.b=a
this.c=0},
eu:function eu(){var _=this
_.c=_.b=_.a=-1
_.d=1
_.e=-1},
kx:function kx(){this.a=-1},
eY(a){var s
if(a<0)s=-1
else s=B.a.E(a,3)===2?a-2:a+1
return s},
eZ(a){var s
if(a<0)s=-1
else s=B.a.E(a,3)===0?a+2:a-1
return s},
ff:function ff(){},
ih:function ih(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=0},
ja:function ja(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=null
_.r=0},
jb:function jb(a,b){this.a=a
this.b=b
this.c=0},
rs(a,b){return(a&255)<<8|b&255},
dV(a){var s=a>>>0
return s>=2147483648?s-4294967296:s},
k(a){return new A.o("Draco decode error, "+a,null,null)},
cm:function cm(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=c
_.e=!1
_.r=_.f=0},
jW:function jW(a,b){var _=this
_.a=-1
_.b=null
_.c=!0
_.d=a
_.e=b
_.f=0},
kd:function kd(){this.c=this.b=this.a=0},
im:function im(a,b,c,d,e,f,g,h){var _=this
_.x=_.w=$
_.y=a
_.z=b
_.Q=c
_.as=-1
_.at=$
_.ax=0
_.a=d
_.c=_.b=0
_.d=e
_.e=f
_.f=g
_.r=h},
fL:function fL(a){var _=this
_.a=$
_.c=_.b=null
_.d=a
_.e=0},
jc:function jc(a,b,c,d,e){var _=this
_.f=a
_.r=0
_.x=_.w=-1
_.y=b
_.z=c
_.Q=d
_.a=$
_.c=_.b=null
_.d=e
_.e=0},
rr(a8,a9,b0,b1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6=null,a7=b1.f
if(a7==null)throw A.d(B.f5)
s=a7.a
if(s<0||s>=b0.length)throw A.d(B.bA)
if(!(s>=0&&s<b0.length))return A.a(b0,s)
r=b0[s]
s=r.c
q=s+r.b
p=a9.length
if(q>p)throw A.d(B.bA)
o=A.xW(A.a4(a9,s,q))
n=A.v(a8,t.d)
m=A.v(b0,t.B)
l=new A.eN(A.i([],t.a))
for(s=b1.a,q=s.gci(),q=q.gG(q),k=a7.b,j=!1;q.C();){i=q.gJ()
h=i.a
if(k.W(h))continue
i=i.b
if(!(i>=0&&i<a8.length))return A.a(a8,i)
if(a8[i].d==null)throw A.d(A.M("Attribute "+h+" has no buffer view and no Draco data",a6,a6))
j=!0}if(j||b1.r.length!==0){l.t(0,a9)
g=B.a.E(4-B.a.E(p,4),4)
if(g!==0)l.t(0,new Uint8Array(g))}f=new A.nB(l,m)
e=b1.b
if(e==null)throw A.d(B.e7)
q=o.c
d=q.length
p=o.a
if(p<=65536){c=new Uint16Array(d)
for(b=0;b<d;++b){i=q[b]
if(!(b<d))return A.a(c,b)
c[b]=i}a=A.a4(c,0,a6)
a0=B.aW}else{a1=new Uint32Array(d)
for(b=0;b<d;++b){i=q[b]
if(!(b<d))return A.a(a1,b)
a1[b]=i}a=A.a4(a1,0,a6)
a0=B.an}B.b.h(n,e,new A.c2(a0,d,B.bE,f.$1(a),0,!1,a6,a6,a6))
for(q=k.gci(),q=q.gG(q);q.C();){k=q.gJ()
i=k.a
a2=s.i(0,i)
if(a2==null)continue
a3=o.lm(k.b)
if(a3==null)throw A.d(A.M("Draco stream is missing the "+i+" attribute",a6,a6))
if(a2>>>0!==a2||a2>=a8.length)return A.a(a8,a2)
a4=a8[a2]
k=a4.c
h=k.d
a5=a3.c
if(h!==a5)throw A.d(A.M("Draco "+i+" attribute has "+a5+" components, accessor expects "+h,a6,a6))
B.b.h(n,a2,new A.c2(A.w2(a3.b),p,k,f.$1(a3.m2(p)),0,a4.f,a4.r,a4.w,a6))}return new A.kJ(n,m,l.mi())},
w2(a){switch(a){case 1:return B.bG
case 2:return B.bH
case 3:return B.bI
case 4:return B.aW
case 6:return B.an
case 9:return B.bJ
default:throw A.d(A.k("data type "+a+" has no glTF component type"))}},
kJ:function kJ(a,b,c){this.a=a
this.b=b
this.c=c},
nB:function nB(a,b){this.a=a
this.b=b},
xW(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f="malformed stream",e=new A.cm(a,A.a7(a,0,null),0)
if(a.length<11)throw A.d(A.k("stream truncated"))
r=e.bz(5)
q=r.length
if(0>=q)return A.a(r,0)
p=!0
if(r[0]===68){if(1>=q)return A.a(r,1)
if(r[1]===82){if(2>=q)return A.a(r,2)
if(r[2]===65){if(3>=q)return A.a(r,3)
if(r[3]===67){if(4>=q)return A.a(r,4)
q=r[4]!==79}else q=p}else q=p}else q=p}else q=p
if(q)throw A.d(A.k("not a Draco stream"))
o=e.aM()
n=e.aM()
m=e.aM()
l=e.aM()
k=e.lH()
if(m!==1)throw A.d(A.k("only triangle meshes are supported"))
j=A.rs(o,n)
if(j!==A.rs(2,2))throw A.d(A.k("unsupported bitstream version "+o+"."+n+" (only 2.2 is supported)"))
e.d=j
if((k&32768)!==0)throw A.d(A.k("metadata is not supported"))
s=null
switch(l){case 0:s=new A.jF(e,new Int32Array(0),A.i([],t.mM),A.i([],t.nO),A.i([],t.t))
break
case 1:q=A.i([],t.g2)
p=A.i([],t.bR)
i=new Int32Array(0)
h=new Int32Array(0)
s=new A.im(q,p,new A.jb(i,h),e,new Int32Array(0),A.i([],t.mM),A.i([],t.nO),A.i([],t.t))
break
default:throw A.d(A.k("unknown mesh encoding method "+l))}try{q=s
q.hD()
q.lD()
p=q.b
i=q.d
q=q.e
return new A.kI(p,i,q)}catch(g){q=A.f0(g)
if(t.b0.b(q))throw A.d(A.k(f))
else if(q instanceof A.bA)throw A.d(A.k(f))
else throw g}},
kI:function kI(a,b,c){this.a=a
this.c=b
this.d=c},
il:function il(){},
jF:function jF(a,b,c,d,e){var _=this
_.a=a
_.c=_.b=0
_.d=b
_.e=c
_.f=d
_.r=e},
xU(a,b,c){var s,r=b.gaO()
if(r===2||r===3){if(a===6){t.bj.a(b)
return new A.jf(new A.eu(),new A.cD(new Uint8Array(0)),c,b)}return null}switch(a){case 1:return new A.jh(c,b)
case 2:return new A.jg(c,b)
case 4:return new A.jd(A.S(4,new Uint8Array(0),!1,t.D),c,b)
case 5:s=new Uint8Array(0)
return new A.ji(s,new Int32Array(2),c,b)
case 3:throw A.d(A.k("deprecated tex coords prediction is not supported"))
default:return null}},
p5(a,b,c,d,e,f,a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(!(b>=0&&b<c.length))return A.a(c,b)
s=c[b]
if(s<0)return!1
r=d.length
if(!(s<r))return A.a(d,s)
q=d[s]
p=e.length
if(!(q>=0&&q<p))return A.a(e,q)
o=e[q]
q=A.eY(s)
if(!(q>=0&&q<r))return A.a(d,q)
q=d[q]
if(!(q>=0&&q<p))return A.a(e,q)
n=e[q]
q=A.eZ(s)
if(!(q>=0&&q<r))return A.a(d,q)
q=d[q]
if(!(q>=0&&q<p))return A.a(e,q)
m=e[q]
if(o<a&&n<a&&m<a){l=o*a0
k=n*a0
j=m*a0
for(r=f.length,q=a1.$flags|0,i=0;i<a0;++i){p=k+i
if(!(p>=0&&p<r))return A.a(f,p)
p=f[p]
h=j+i
if(!(h>=0&&h<r))return A.a(f,h)
h=f[h]
g=l+i
if(!(g>=0&&g<r))return A.a(f,g)
g=f[g]
q&2&&A.b(a1)
if(!(i<a1.length))return A.a(a1,i)
a1[i]=p+h-g}return!0}return!1},
r4(a,b,c){var s,r,q,p,o,n,m,l,k,j=c*3,i=new Int32Array(j),h=a.d
for(s=h.length,r=a.e,q=r==null,p=b.length,o=0;o<c;++o){if(!(o<p))return A.a(b,o)
n=b[o]
if(!q){if(!(n>=0&&n<r.length))return A.a(r,n)
n=r[n]}m=n*3
l=o*3
if(!(m>=0&&m<s))return A.a(h,m)
n=h[m]
if(!(l<j))return A.a(i,l)
i[l]=n
n=l+1
k=m+1
if(!(k<s))return A.a(h,k)
k=h[k]
if(!(n<j))return A.a(i,n)
i[n]=k
k=l+2
n=m+2
if(!(n<s))return A.a(h,n)
n=h[n]
if(!(k<j))return A.a(i,k)
i[k]=n}return i},
u9(a){var s,r,q
if(a.aJ(0,$.pp())<0)return a
s=a.aj(0,$.bP()).aP(0,1)
for(r=a;s.aJ(0,r)<0;r=s,s=q){if(s.c===0)A.D(B.aO)
q=s.aj(0,a.ek(s)).aP(0,1)}return r},
lD:function lD(a,b,c){this.a=a
this.b=b
this.c=c},
je:function je(){},
jh:function jh(a,b){this.b=a
this.a=b},
jg:function jg(a,b){this.b=a
this.a=b},
jd:function jd(a,b,c){this.d=a
this.b=b
this.a=c},
ji:function ji(a,b,c,d){var _=this
_.d=null
_.e=a
_.f=0
_.r=b
_.b=c
_.a=d},
jf:function jf(a,b,c,d){var _=this
_.d=a
_.e=b
_.f=null
_.b=c
_.a=d},
bI:function bI(){},
fg:function fg(a){this.a=a},
dD:function dD(){},
jV:function jV(){var _=this
_.d=_.c=_.b=_.a=0},
dp:function dp(){},
jl:function jl(a,b){this.b=a
this.a=b},
jk:function jk(a,b){this.b=a
this.a=b},
r5(a){var s=B.a.F(3*a,2)
if(s<12)return 12
if(s>20)return 20
return s},
qs(a){var s=new Uint8Array(0)
return new A.lW(A.r5(a),B.a.N(1,A.r5(a)),s)},
cD:function cD(a){var _=this
_.a=a
_.e=_.d=_.c=_.b=0},
lW:function lW(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.f=_.e=_.d=$
_.r=c
_.x=_.w=0
_.y=$},
lC:function lC(a,b,c){this.a=a
this.b=b
this.c=c},
fM:function fM(){},
ii:function ii(){var _=this
_.d=_.c=_.b=_.a=$
_.e=0},
j9:function j9(a,b){var _=this
_.f=a
_.r=0
_.w=b
_.d=_.c=_.b=_.a=$
_.e=0},
jj:function jj(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=0},
ux(a){var s=A.ai(a)
return"glTF requires unsupported extension(s): "+new A.af(a,s.l("p(1)").a(new A.m7()),s.l("af<1,p>")).hP(0,", ")},
jO:function jO(a,b,c){this.a=a
this.b=b
this.c=c},
m7:function m7(){},
yu(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=null,d=a.length
if(d<12)throw A.d(B.eo)
s=A.a7(a,0,12)
r=s.getUint32(0,!0)
if(r!==1179937895)throw A.d(A.M("Not a GLB file: expected magic 0x"+B.a.c1(1179937895,16)+", got 0x"+B.a.c1(r,16),e,e))
q=s.getUint32(4,!0)
if(q!==2)throw A.d(A.M("Unsupported GLB version: "+q+" (only 2 is supported)",e,e))
p=s.getUint32(8,!0)
if(p>d)throw A.d(A.M("GLB header reports total length "+p+" but only "+d+" bytes are available",e,e))
for(o=t.L,n=t.f,m=e,l=m,k=12;k<p;k=f){j=k+8
if(j>p)throw A.d(B.es)
i=A.a7(a,k,j)
h=i.getUint32(0,!0)
g=i.getUint32(4,!0)
f=j+h
if(f>p)throw A.d(B.dT)
switch(g){case 1313821514:if(l!=null)throw A.d(B.eT)
j=o.a(new Uint8Array(a.subarray(j,A.bj(j,f,d))))
l=n.a(B.aP.ls(new A.eV(!1).dv(j,0,e,!0),e))
break
case 5130562:if(m!=null)throw A.d(B.el)
m=A.a4(a,j,f)
break
default:break}}if(l==null)throw A.d(B.eR)
if(m==null)d=new Uint8Array(0)
else d=m
return new A.kR(l,d)},
kR:function kR(a,b){this.a=a
this.b=b},
xX(a,b){var s,r,q,p,o,n,m,l,k,j=a.f
if(!B.b.eK(j,new A.nC()))return new A.eR(b,a)
s=new A.k_($.hZ())
s.t(0,b)
r=A.i([],t.g7)
q=A.lx(t.p)
for(p=j.length,o=0;o<j.length;j.length===p||(0,A.I)(j),++o){n=j[o]
m=n.e
if(m==null){B.b.t(r,n)
continue}l=A.w6(m,b)
while(B.a.E(s.gn(0),4)!==0)s.cV(0)
q.t(0,r.length)
B.b.t(r,new A.bp(l.length,s.gn(0),n.d,null))
s.t(0,l)}t.cU.a(r)
l=A.pR(a.e,a.as,r,a.r,B.lS,a.y,a.at,a.w,a.ay,a.d,a.c,a.z,a.a,a.b,a.Q,a.x,a.ch)
k=s.cn()
A.xI(l,q,k)
return new A.eR(k,l)},
w6(a,b){var s,r,q,p,o,n,m,l,k=null,j=a.a
if(j!==0)throw A.d(A.M("EXT_meshopt_compression sources compressed data from buffer "+j+"; only the primary buffer is supported",k,k))
j=a.e
if(j<0||a.d<=0)throw A.d(A.M("EXT_meshopt_compression view has count "+j+" and byteStride "+a.d,k,k))
p=a.b
o=p+a.c
if(p<0||o>b.length)throw A.d(A.M("EXT_meshopt_compression view spans bytes "+p+".."+o+" of a "+b.length+" byte buffer",k,k))
A.w0(a)
s=A.a4(b,p,o)
n=a.d
r=new Uint8Array(j*n)
try{m=a.f
switch(m){case"ATTRIBUTES":A.we(r,j,n,s)
A.vM(r,j,n,a.r)
break
case"TRIANGLES":A.w8(r,j,n,s)
break
case"INDICES":A.w9(r,j,n,s)
break
default:j=A.M('Unknown EXT_meshopt_compression mode "'+m+'"',k,k)
throw A.d(j)}}catch(l){j=A.f0(l)
if(t.lW.b(j))throw l
else{q=j
j=A.M("Malformed EXT_meshopt_compression "+a.f+" stream ("+A.y(q)+")",k,k)
throw A.d(j)}}return r},
w0(a){var s,r,q=null,p=a.r
if(p==="NONE")return
s=a.f
if(s!=="ATTRIBUTES")throw A.d(A.M("EXT_meshopt_compression "+s+' mode cannot carry the "'+p+'" filter',q,q))
r=a.d
switch(p){case"OCTAHEDRAL":if(r!==4&&r!==8)throw A.d(A.M("EXT_meshopt_compression octahedral filter needs a stride of 4 or 8, got "+r,q,q))
break
case"QUATERNION":if(r!==8)throw A.d(A.M("EXT_meshopt_compression quaternion filter needs a stride of 8, got "+r,q,q))
break
case"EXPONENTIAL":if(B.a.E(r,4)!==0)throw A.d(A.M("EXT_meshopt_compression exponential filter needs a stride that is a multiple of 4, got "+r,q,q))
break
default:throw A.d(A.M('Unknown EXT_meshopt_compression filter "'+p+'"',q,q))}},
xI(a4,a5,a6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=null
for(s=a4.e,r=s.length,q=a4.f,p=0;p<s.length;s.length===r||(0,A.I)(s),++p){o=s[p]
n=o.d
if(n==null||!a5.a7(0,n))continue
if(n>>>0!==n||n>=q.length)return A.a(q,n)
m=q[n]
l=o.c.d*o.a.d
k=m.d
if(k==null)k=l
j=o.b
i=j===0?0:o.e+(j-1)*k+l
j=m.b
if(i>j)throw A.d(A.M("glTF accessor needs "+i+" bytes of a "+j+" byte EXT_meshopt_compression view",a3,a3))}for(r=a4.d,j=r.length,p=0;p<r.length;r.length===j||(0,A.I)(r),++p)for(h=r[p].b,g=h.length,f=0;f<h.length;h.length===g||(0,A.I)(h),++f){e=h[f]
d=e.b
c=e.a.i(0,"POSITION")
if(d==null||c==null)continue
b=s.length
if(d>=b||c>=b)continue
if(d>>>0!==d||d>=b)return A.a(s,d)
o=s[d]
n=o.d
if(n==null||!a5.a7(0,n))continue
if(c>>>0!==c||c>=s.length)return A.a(s,c)
a=s[c].b
a0=A.rB(o,q,a6)
for(b=a0.length,a1=0;a1<b;++a1){a2=a0[a1]
if(a2>=a)throw A.d(A.M("Decoded EXT_meshopt_compression index "+a2+" addresses a primitive with "+a+" vertices",a3,a3))}}},
we(c1,c2,c3,c4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0=null
if(B.a.E(c3,4)!==0||c3>256)throw A.d(A.M("EXT_meshopt_compression attribute stride "+c3+" is not a multiple of 4 within 256 bytes",c0,c0))
s=c4.length
if(s!==0){if(0>=s)return A.a(c4,0)
r=c4[0]
r=r!==160&&r!==161}else r=!0
if(r){if(B.d.gR(c4))s=""
else{if(0>=s)return A.a(c4,0)
s=B.a.c1(c4[0],16)}throw A.d(A.M("EXT_meshopt_compression attribute stream has header byte 0x"+s+", expected 0xa0 or 0xa1",c0,c0))}if(0>=s)return A.a(c4,0)
r=c4[0]-160===0
q=r?c3:c3+B.a.F(c3,4)
p=r?32:24
o=Math.max(q,p)
if(s-1<o)throw A.d(A.M("EXT_meshopt_compression attribute stream is "+s+" bytes, too short to hold a "+A.y(o)+" byte tail",c0,c0))
n=s-q
p=n+c3
m=new Uint8Array(A.A(B.d.aX(c4,n,p)))
l=r?c0:A.a4(c4,p,s)
p=B.a.T(8192,c3)
k=Math.min(p-B.a.E(p,16),256)
p=k*c3
j=new Uint8Array(p)
i=new DataView(new ArrayBuffer(4))
for(h=m.length,g=m.$flags|0,f=c1.$flags|0,e=1,d=0;d<c2;d+=k,e=a0){c=Math.min(c2-d,k)
b=B.a.F(c+B.a.E(16-B.a.E(c,16),16),16)
a=B.a.F(b+B.a.E(4-B.a.E(b,4),4),4)
a0=e+(r?0:B.a.F(c3,4))
for(a1=0;a1<c3;++a1){a2=a1*c
if(r)a3=0
else{a4=e+(a1>>>2)
if(!(a4>=0&&a4<s))return A.a(c4,a4)
a3=B.a.Z(c4[a4],(a1&3)<<1)&3}if(a3===2){B.d.a_(j,a2,a2+c,0)
continue}if(a3===3){B.d.a1(j,a2,a2+c,c4,a0)
a0+=c
continue}a5=a0+a
for(a4=a3+1,a6=0;a6<b;++a6){a7=a0+(a6>>>2)
if(!(a7>=0&&a7<s))return A.a(c4,a7)
a7=B.a.Z(c4[a7],(a6&3)<<1)
a8=r?0:a4
if(!(a8<3))return A.a(B.cb,a8)
a9=a2+(a6<<4>>>0)
switch(B.cb[a8][a7&3]){case 0:B.d.a_(j,a9,a9+16,0)
break
case 1:b0=a5+2
for(b1=0;b1<16;++b1){a7=a5+(b1>>>3)
if(!(a7>=0&&a7<s))return A.a(c4,a7)
b2=c4[a7]>>>(b1&7)&1
if(b2===1){b3=b0+1
if(!(b0>=0&&b0<s))return A.a(c4,b0)
b2=c4[b0]
b0=b3}a7=a9+b1
if(!(a7>=0&&a7<p))return A.a(j,a7)
j[a7]=b2}a5=b0
break
case 2:b0=a5+4
for(b1=0;b1<16;++b1){a7=a5+(b1>>>2)
if(!(a7>=0&&a7<s))return A.a(c4,a7)
b2=B.a.X(c4[a7],6-((b1&3)<<1))&3
if(b2===3){b3=b0+1
if(!(b0>=0&&b0<s))return A.a(c4,b0)
b2=c4[b0]
b0=b3}a7=a9+b1
if(!(a7>=0&&a7<p))return A.a(j,a7)
j[a7]=b2}a5=b0
break
case 4:b0=a5+8
for(b1=0;b1<16;++b1){a7=a5+(b1>>>1)
if(!(a7>=0&&a7<s))return A.a(c4,a7)
b2=B.a.X(c4[a7],4-((b1&1)<<2))&15
if(b2===15){b3=b0+1
if(!(b0>=0&&b0<s))return A.a(c4,b0)
b2=c4[b0]
b0=b3}a7=a9+b1
if(!(a7>=0&&a7<p))return A.a(j,a7)
j[a7]=b2}a5=b0
break
default:B.d.a1(j,a9,a9+16,c4,a5)
a5+=16}}a0=a5}for(b4=0;b4<c;++b4){b5=(d+b4)*c3
for(a6=0;a6<c3;a6+=4){if(r)b6=0
else{a4=a6>>>2
if(!(a4<l.length))return A.a(l,a4)
b6=l[a4]&3}switch(b6){case 0:for(a4=a6+4,a1=a6;a1<a4;++a1){a7=a1*c+b4
if(!(a7>=0&&a7<p))return A.a(j,a7)
a7=j[a7]
b2=a7/2|0
if((a7&1)===1)b2=-(b2+1)
if(!(a1<h))return A.a(m,a1)
b7=m[a1]+b2&255
g&2&&A.b(m)
m[a1]=b7
a7=b5+a1
f&2&&A.b(c1)
if(!(a7>=0&&a7<c1.length))return A.a(c1,a7)
c1[a7]=b7}break
case 1:for(a4=a6+4,a1=a6;a1<a4;a1+=2){a7=a1*c+b4
if(!(a7>=0&&a7<p))return A.a(j,a7)
a7=j[a7]
a8=a1+1
b8=a8*c+b4
if(!(b8>=0&&b8<p))return A.a(j,b8)
b8=a7+(j[b8]<<8>>>0)
b2=(b8&1)===1?-(B.a.F(b8,2)+1):B.a.F(b8,2)
if(!(a1<h))return A.a(m,a1)
a7=m[a1]
if(!(a8<h))return A.a(m,a8)
b7=a7+(m[a8]<<8>>>0)+b2&65535
g&2&&A.b(m)
m[a1]=b7&255
m[a8]=b7>>>8
a7=b5+a1
b8=m[a1]
f&2&&A.b(c1)
b9=c1.length
if(!(a7>=0&&a7<b9))return A.a(c1,a7)
c1[a7]=b8;++a7
a8=m[a8]
if(!(a7<b9))return A.a(c1,a7)
c1[a7]=a8}break
case 2:a4=a6*c+b4
if(!(a4>=0&&a4<p))return A.a(j,a4)
i.setUint8(0,j[a4])
a4=(a6+1)*c+b4
if(!(a4>=0&&a4<p))return A.a(j,a4)
i.setUint8(1,j[a4])
a4=(a6+2)*c+b4
if(!(a4>=0&&a4<p))return A.a(j,a4)
i.setUint8(2,j[a4])
a4=(a6+3)*c+b4
if(!(a4>=0&&a4<p))return A.a(j,a4)
i.setUint8(3,j[a4])
a4=a6>>>2
if(!(a4<l.length))return A.a(l,a4)
a4=l[a4]
i.setUint32(0,A.xu(i.getUint32(0,!0),a4>>>4),!0)
for(a4=b5+a6,a1=0;a1<4;++a1){a7=a6+a1
if(!(a7<h))return A.a(m,a7)
b7=(m[a7]^i.getUint8(a1))>>>0
g&2&&A.b(m)
m[a7]=b7
a7=a4+a1
f&2&&A.b(c1)
if(!(a7>=0&&a7<c1.length))return A.a(c1,a7)
c1[a7]=b7}break
default:throw A.d(A.M("Unknown EXT_meshopt_compression channel mode "+b6,c0,c0))}}}}r=s-o
if(e!==r)throw A.d(A.M("EXT_meshopt_compression attribute stream ends at byte "+e+" of "+s+", expected "+r,c0,c0))},
xu(a,b){var s
if(b===0)return a
s=B.a.N(1,b)
return B.a.T(a,s)+B.a.E(a,s)*B.a.T(4294967296,s)},
w8(b5,b6,b7,b8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=null,b2=4294967295,b3=4294967296,b4={}
A.rj(b7)
if(B.a.E(b6,3)!==0)throw A.d(A.M("EXT_meshopt_compression triangle stream has "+b6+" indices, which is not a whole number of triangles",b1,b1))
s=B.a.F(b6,3)
r=b8.length
q=1+s
if(r<q+16)throw A.d(A.M("EXT_meshopt_compression triangle stream is "+r+" bytes, too short for "+s+" triangles",b1,b1))
if(0>=r)return A.a(b8,0)
p=b8[0]
if(p!==225)throw A.d(A.M("EXT_meshopt_compression triangle stream has header byte 0x"+B.a.c1(p,16)+", expected 0xe1",b1,b1))
o=r-16
n=new A.kc(b8,q)
m=new A.k5(A.a7(b5,0,b1),b7)
l=new Uint32Array(32)
B.l.a_(l,0,32,b2)
k=new Uint32Array(16)
B.l.a_(k,0,16,b2)
b4.a=b4.b=0
j=new A.n2(b4,l)
i=new A.n3(b4,k)
h=new A.n0(b4,l)
g=new A.n1(b4,k)
for(f=0,e=0,d=1,c=0;c<s;++c,d=b){b=d+1
if(!(d<r))return A.a(b8,d)
a=b8[d]
a0=a>>>4
a1=a&15
if(a0<15){q=a0<<1
a2=j.$1(q)
a3=j.$1(q+1)
if(a1===0){a4=f+1
g.$1(f)
a5=f
f=a4}else if(a1<13)a5=i.$1(a1)
else if(a1===13){a5=B.a.E(e-1,b3)
g.$1(a5)
e=a5}else if(a1===14){a5=B.a.E(e+1,b3)
g.$1(a5)
e=a5}else{if(n.b>=o)A.D(B.aV)
q=n.d9()
a5=B.a.E(e+((q&1)===1?-(B.a.F(q,2)+1):B.a.F(q,2)),b3)
g.$1(a5)
e=a5}h.$1(a3)
h.$1(a5)
h.$1(a5)
h.$1(a2)}else if(a1<14){q=o+a1
if(!(q>=0))return A.a(b8,q)
a6=b8[q]
a7=a6>>>4
a8=a6&15
a4=f+1
q=a7===0
if(q){a9=a4+1
a3=a4
a4=a9}else a3=i.$1(a7-1)
p=a8===0
if(p){a9=a4+1
a5=a4
a4=a9}else a5=i.$1(a8-1)
g.$1(f)
if(q)g.$1(a3)
if(p)g.$1(a5)
h.$1(f)
h.$1(a3)
h.$1(a3)
h.$1(a5)
h.$1(a5)
h.$1(f)
a2=f
f=a4}else{q=n.b
if(q>=o)A.D(B.aV)
n.b=q+1
if(!(q>=0&&q<r))return A.a(b8,q)
a6=b8[q]
if(a6===0)f=0
a7=a6>>>4
a8=a6&15
if(a1===14){a4=f+1
a2=f
f=a4}else{q=n.d9()
a2=B.a.E(e+((q&1)===1?-(B.a.F(q,2)+1):B.a.F(q,2)),b3)
e=a2}q=a7===0
if(q){a4=f+1
a3=f
f=a4}else if(a7===15){p=n.d9()
a3=B.a.E(e+((p&1)===1?-(B.a.F(p,2)+1):B.a.F(p,2)),b3)
e=a3}else a3=i.$1(a7-1)
p=a8===0
if(p){a4=f+1
a5=f
f=a4}else if(a8===15){b0=n.d9()
a5=B.a.E(e+((b0&1)===1?-(B.a.F(b0,2)+1):B.a.F(b0,2)),b3)
e=a5}else a5=i.$1(a8-1)
g.$1(a2)
if(q||a7===15)g.$1(a3)
if(p||a8===15)g.$1(a5)
h.$1(a2)
h.$1(a3)
h.$1(a3)
h.$1(a5)
h.$1(a5)
h.$1(a2)}m.e2(a2)
m.e2(a3)
m.e2(a5)}r=n.b
if(r!==o)throw A.d(A.M("EXT_meshopt_compression triangle stream leaves "+(o-r)+" bytes between its data and its lookup table",b1,b1))},
w9(a,b,c,d){var s,r,q,p,o,n,m,l,k,j=null
A.rj(c)
s=d.length
if(s<1+b+4)throw A.d(A.M("EXT_meshopt_compression index stream is "+s+" bytes, too short for "+b+" indices",j,j))
if(0>=s)return A.a(d,0)
r=d[0]
if(r!==209)throw A.d(A.M("EXT_meshopt_compression index stream has header byte 0x"+B.a.c1(r,16)+", expected 0xd1",j,j))
q=s-4
p=new A.kc(d,1)
o=new A.k5(A.a7(a,0,j),c)
n=new Uint32Array(2)
for(m=0;m<b;++m){if(p.b>=q)A.D(B.aV)
l=p.d9()
k=l&1
s=n[k]
r=B.a.F(l,2)
n[k]=s+((r&1)===1?-(B.a.F(r,2)+1):B.a.F(r,2))
o.e2(n[k])}s=p.b
if(s!==q)throw A.d(A.M("EXT_meshopt_compression index stream leaves "+(q-s)+" bytes between its data and its tail",j,j))},
rj(a){if(a!==2&&a!==4)throw A.d(A.M("EXT_meshopt_compression index stride "+a+" is neither 2 nor 4",null,null))},
vM(a,b,c,d){switch(d){case"OCTAHEDRAL":A.wx(a,b,c)
break
case"QUATERNION":A.wy(a,b)
break
case"EXPONENTIAL":A.ww(a,b,c)
break}},
wx(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h=c===8,g=A.a7(a,0,null),f=h?32767:127
for(s=0;s<b;++s){r=s*c
q=new A.n6(h,g,r)
p=new A.n7(h,g,r)
o=q.$1(2)
n=q.$1(0)
if(typeof n!=="number")return n.ic()
m=n/o
q=q.$1(1)
if(typeof q!=="number")return q.ic()
l=q/o
k=1-Math.abs(m)-Math.abs(l)
j=Math.max(-k,0)
m-=m>=0?j:-j
l-=l>=0?j:-j
i=f/Math.sqrt(m*m+l*l+k*k)
p.$2(0,m*i)
p.$2(1,l*i)
p.$2(2,k*i)}},
wy(a,b){var s,r,q,p,o,n,m,l,k,j,i=A.a7(a,0,null)
for(s=0;s<b;++s){r=s*8
q=i.getInt16(r+6,!0)
p=q&65535|3
o=0.7071067811865476/(p>=32768?p-65536:p)
n=i.getInt16(r,!0)*o
m=i.getInt16(r+2,!0)*o
l=i.getInt16(r+4,!0)*o
k=Math.sqrt(Math.max(0,1-n*n-m*m-l*l))
j=new A.n8(i,r,q&3)
j.$2(1,n)
j.$2(2,m)
j.$2(3,l)
j.$2(0,k)}},
ww(a,b,c){var s,r,q,p,o,n,m,l,k=A.a7(a,0,null),j=new DataView(new ArrayBuffer(4)),i=b*B.a.F(c,4)
for(s=k.$flags|0,r=0;r<i;++r){q=r*4
p=k.getInt8(q+3)
o=k.getUint8(q)
n=k.getUint8(q+1)
m=k.getInt8(q+2)
j.setUint32(0,B.a.E((p+127)*8388608,4294967296),!0)
l=j.getFloat32(0,!0)
s&2&&A.b(k,12)
k.setFloat32(q,l*(o+n*256+m*65536),!0)}},
nC:function nC(){},
n2:function n2(a,b){this.a=a
this.b=b},
n3:function n3(a,b){this.a=a
this.b=b},
n0:function n0(a,b){this.a=a
this.b=b},
n1:function n1(a,b){this.a=a
this.b=b},
kc:function kc(a,b){this.a=a
this.b=b},
k5:function k5(a,b){this.a=a
this.b=b
this.c=0},
n6:function n6(a,b,c){this.a=a
this.b=b
this.c=c},
n7:function n7(a,b,c){this.a=a
this.b=b
this.c=c},
n8:function n8(a,b,c){this.a=a
this.b=b
this.c=c},
yv(a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4=null,a5=t.g,a6=a5.a(a8.i(0,"extensionsRequired")),a7=a6==null?a4:J.aU(a6,t.N)
if(a7==null)a7=B.cy
a6=t.s
s=A.i([],a6)
for(r=J.aw(a7);r.C();){q=r.gJ()
if(!B.d6.a7(0,q))s.push(q)}if(s.length!==0)throw A.d(new A.jO(A.ux(s),a4,a4))
s=a5.a(a8.i(0,"extensionsUsed"))
p=s==null?a4:J.aU(s,t.N)
if(p==null)p=B.cy
s=A.i([],t.dA)
for(r=J.aw(p);r.C();){q=r.gJ()
if(!B.d6.a7(0,q))s.push(new A.e6(B.d7.a7(0,q)?'glTF uses extension "'+q+'" (support planned), ignoring':'glTF uses unrecognized extension "'+q+'", ignoring'))}r=t.Y
o=r.a(a8.i(0,"extensions"))
q=o==null
n=r.a(q?a4:o.i(0,"KHR_lights_punctual"))
m=r.a(q?a4:o.i(0,"KHR_materials_variants"))
l=r.a(q?a4:o.i(0,"EXT_lights_image_based"))
r=A.a5(a8.i(0,"scene"))
k=A.bk(a8.i(0,"scenes"),A.yH(),t.iU)
j=A.bk(a8.i(0,"nodes"),A.yE(),t.dc)
i=A.bk(a8.i(0,"meshes"),A.yD(),t.fn)
h=A.bk(a8.i(0,"accessors"),A.yw(),t.d)
g=A.bk(a8.i(0,"bufferViews"),A.yz(),t.B)
f=A.bk(a8.i(0,"buffers"),A.yy(),t.p6)
e=A.bk(a8.i(0,"materials"),A.yC(),t.dJ)
d=A.bk(a8.i(0,"textures"),A.yJ(),t.kp)
c=A.bk(a8.i(0,"images"),A.yA(),t.lN)
b=A.bk(a8.i(0,"samplers"),A.yG(),t.bw)
a=A.bk(a8.i(0,"skins"),A.yI(),t.nP)
a0=A.bk(a8.i(0,"animations"),A.yx(),t.hp)
q=n==null?a4:n.i(0,"lights")
q=A.bk(q,A.yF(),t.mL)
a1=l==null?a4:l.i(0,"lights")
a1=A.bk(a1,A.yB(),t.eY)
a6=A.i([],a6)
a5=a5.a(m==null?a4:m.i(0,"variants"))
a5=J.aw(a5==null?B.x:a5)
a2=t.I
while(a5.C()){a3=A.aK(a2.a(a5.gJ()).i(0,"name"))
a6.push(a3==null?"":a3)}return A.pR(h,a0,g,f,a1,c,q,e,a6,i,j,b,r,k,a,d,s)},
xf(a){var s,r,q,p,o,n,m,l,k,j=null
t.f.a(a)
s=t.j
if(s.b(a.i(0,"color"))){r=J.aU(s.a(a.i(0,"color")),t.H)
s=r.a
q=J.P(s)
p=r.$ti.y[1]
o=p.a(q.i(s,0))
n=p.a(q.i(s,1))
s=p.a(q.i(s,2))
m=new A.R(new Float32Array(3))
m.bc(o,n,s)}else m=j
l=t.Y.a(a.i(0,"spot"))
A.aK(a.i(0,"name"))
s=A.aK(a.i(0,"type"))
if(s==null)s="point"
q=A.b8(a.i(0,"intensity"))
if(q==null)q=j
if(q==null)q=1
p=A.b8(a.i(0,"range"))
if(p==null)p=j
o=l==null
n=A.b8(o?j:l.i(0,"innerConeAngle"))
if(n==null)n=j
if(n==null)n=0
k=A.b8(o?j:l.i(0,"outerConeAngle"))
o=k==null?j:k
if(o==null)o=0.7853981633974483
if(m==null){k=new A.R(new Float32Array(3))
k.bc(1,1,1)}else k=m
return new A.d5(s,k,q,p,n,o)},
xa(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f="rotation"
t.f.a(a)
s=t.j
if(s.b(a.i(0,f))){r=J.aU(s.a(a.i(0,f)),t.H)
q=r.a
p=J.P(q)
o=r.$ti.y[1]
n=o.a(p.i(q,0))
m=o.a(p.i(q,1))
l=o.a(p.i(q,2))
q=o.a(p.i(q,3))
k=new A.bU(new Float32Array(4))
k.e8(n,m,l,q)}else k=null
j=A.i([],t.oB)
q=t.g
p=q.a(a.i(0,"irradianceCoefficients"))
p=J.aw(p==null?B.x:p)
o=t.H
while(p.C()){i=J.aU(s.a(p.gJ()),o)
n=i.a
m=J.P(n)
l=i.$ti.y[1]
h=l.a(m.i(n,0))
g=l.a(m.i(n,1))
n=l.a(m.i(n,2))
m=new Float32Array(3)
m[2]=n
m[1]=g
m[0]=h
B.b.t(j,new A.R(m))}p=j.length
if(p!==0&&p!==9)throw A.d(A.M("EXT_lights_image_based irradianceCoefficients must hold 9 RGB triples, got "+p,null,null))
A.aK(a.i(0,"name"))
A.b8(a.i(0,"intensity"))
p=A.b8(a.i(0,"specularImageSize"))
if(p!=null)B.c.j(p)
p=A.i([],t.S)
q=q.a(a.i(0,"specularImages"))
q=J.aw(q==null?B.x:q)
while(q.C()){n=J.aU(s.a(q.gJ()),o)
m=n.$ti
l=m.l("af<x.E,h>")
n=A.v(new A.af(n,m.l("h(x.E)").a(new A.nh()),l),l.l("a9.E"))
p.push(n)}if(k==null)A.oL()
return new A.d1()},
bk(a,b,c){var s
if(a==null)return B.lU
s=J.kt(t.j.a(a),new A.n9(b,c),c)
s=A.v(s,s.$ti.l("a9.E"))
return s},
xh(a){var s,r,q
t.f.a(a)
s=t.Y
r=s.a(a.i(0,"extensions"))
q=s.a(r==null?null:r.i(0,"EXT_lights_image_based"))
A.aK(a.i(0,"name"))
s=t.g.a(a.i(0,"nodes"))
if(s==null)s=B.x
s=J.aU(s,t.p)
r=A.b8(q==null?null:q.i(0,"light"))
if(r!=null)B.c.j(r)
return new A.d7(s)},
xe(b1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8=null,a9="translation",b0="rotation"
t.f.a(b1)
s=t.j
if(s.b(b1.i(0,"matrix"))){r=J.aU(s.a(b1.i(0,"matrix")),t.H)
q=r.$ti
p=q.l("af<x.E,H>")
r=A.v(new A.af(r,q.l("H(x.E)").a(new A.nm()),p),p.l("a9.E"))
r.$flags=1
o=r
n=new A.aI(new Float32Array(16))
r=o.length
if(0>=r)return A.a(o,0)
q=o[0]
if(1>=r)return A.a(o,1)
p=o[1]
if(2>=r)return A.a(o,2)
m=o[2]
if(3>=r)return A.a(o,3)
l=o[3]
if(4>=r)return A.a(o,4)
k=o[4]
if(5>=r)return A.a(o,5)
j=o[5]
if(6>=r)return A.a(o,6)
i=o[6]
if(7>=r)return A.a(o,7)
h=o[7]
if(8>=r)return A.a(o,8)
g=o[8]
if(9>=r)return A.a(o,9)
f=o[9]
if(10>=r)return A.a(o,10)
e=o[10]
if(11>=r)return A.a(o,11)
d=o[11]
if(12>=r)return A.a(o,12)
c=o[12]
if(13>=r)return A.a(o,13)
b=o[13]
if(14>=r)return A.a(o,14)
a=o[14]
if(15>=r)return A.a(o,15)
n.f4(q,p,m,l,k,j,i,h,g,f,e,d,c,b,a,o[15])}else n=a8
if(s.b(b1.i(0,a9))){a0=J.aU(s.a(b1.i(0,a9)),t.H)
r=a0.a
q=J.P(r)
p=a0.$ti.y[1]
m=p.a(q.i(r,0))
l=p.a(q.i(r,1))
r=p.a(q.i(r,2))
a1=new A.R(new Float32Array(3))
a1.bc(m,l,r)}else a1=a8
if(s.b(b1.i(0,b0))){a2=J.aU(s.a(b1.i(0,b0)),t.H)
r=a2.a
q=J.P(r)
p=a2.$ti.y[1]
m=p.a(q.i(r,0))
l=p.a(q.i(r,1))
k=p.a(q.i(r,2))
r=p.a(q.i(r,3))
a3=new A.bU(new Float32Array(4))
a3.e8(m,l,k,r)}else a3=a8
if(s.b(b1.i(0,"scale"))){a4=J.aU(s.a(b1.i(0,"scale")),t.H)
s=a4.a
r=J.P(s)
q=a4.$ti.y[1]
p=q.a(r.i(s,0))
m=q.a(r.i(s,1))
s=q.a(r.i(s,2))
a5=new A.R(new Float32Array(3))
a5.bc(p,m,s)}else a5=a8
s=t.Y
a6=s.a(b1.i(0,"extensions"))
a7=s.a(a6==null?a8:a6.i(0,"KHR_lights_punctual"))
s=A.aK(b1.i(0,"name"))
r=A.a5(b1.i(0,"mesh"))
q=A.a5(b1.i(0,"skin"))
p=A.a5(a7==null?a8:a7.i(0,"light"))
m=t.g.a(b1.i(0,"children"))
if(m==null)m=B.x
return new A.d4(s,r,q,p,J.aU(m,t.p),n,a1,a3,a5,A.na(b1.i(0,"weights")))},
xd(a){var s,r,q,p,o,n
t.f.a(a)
s=t.g
r=s.a(a.i(0,"primitives"))
if(r==null)r=B.x
r=J.kt(r,new A.nl(),t.nW)
r=A.v(r,r.$ti.l("a9.E"))
r.$flags=1
q=t.Y.a(a.i(0,"extras"))
p=A.aK(a.i(0,"name"))
o=A.na(a.i(0,"weights"))
if(o==null)o=B.lT
n=A.i([],t.s)
s=s.a(q==null?null:q.i(0,"targetNames"))
s=J.aw(s==null?B.x:s)
while(s.C())n.push(A.aQ(s.gJ()))
return new A.d3(p,r,o,n)},
x3(a){var s,r,q,p,o,n
t.f.a(a)
s=A.pQ(A.t(a.i(0,"componentType")))
r=A.t(a.i(0,"count"))
q=A.tK(A.aQ(a.i(0,"type")))
p=A.a5(a.i(0,"bufferView"))
o=A.a5(a.i(0,"byteOffset"))
if(o==null)o=0
n=A.mU(a.i(0,"normalized"))
return new A.c2(s,r,q,p,o,n===!0,A.na(a.i(0,"min")),A.na(a.i(0,"max")),A.x4(a.i(0,"sparse")))},
x4(a){var s,r,q,p,o,n,m,l,k="bufferView",j="byteOffset"
if(!t.I.b(a))return null
s=t.f
r=s.a(a.i(0,"indices"))
q=s.a(a.i(0,"values"))
s=A.t(a.i(0,"count"))
p=A.t(r.i(0,k))
o=A.a5(r.i(0,j))
if(o==null)o=0
n=A.pQ(A.t(r.i(0,"componentType")))
m=A.t(q.i(0,k))
l=A.a5(q.i(0,j))
return new A.kS(s,p,o,n,m,l==null?0:l)},
na(a){var s,r
if(!t.j.b(a))return null
s=A.i([],t.n)
for(r=J.aw(a);r.C();)s.push(A.cK(r.gJ()))
return s},
x8(a){var s,r,q,p,o,n,m,l,k,j,i,h,g="byteLength",f="byteOffset",e="byteStride"
t.f.a(a)
s=A.b9(t.Y.a(a.i(0,"extensions")),"EXT_meshopt_compression")
A.t(a.i(0,"buffer"))
r=A.t(a.i(0,g))
q=A.a5(a.i(0,f))
if(q==null)q=0
p=A.a5(a.i(0,e))
if(s==null)o=null
else{o=s.a
n=s.$ti.l("4?")
m=A.t(n.a(o.i(0,"buffer")))
l=A.a5(n.a(o.i(0,f)))
if(l==null)l=0
k=A.t(n.a(o.i(0,g)))
j=A.t(n.a(o.i(0,e)))
i=A.t(n.a(o.i(0,"count")))
h=A.aQ(n.a(o.i(0,"mode")))
o=A.aK(n.a(o.i(0,"filter")))
o=new A.l7(m,l,k,j,i,h,o==null?"NONE":o)}return new A.bp(r,q,p,o)},
x7(a){var s
t.f.a(a)
s=A.b9(t.Y.a(a.i(0,"extensions")),"EXT_meshopt_compression")
A.t(a.i(0,"byteLength"))
A.aK(a.i(0,"uri"))
A.mU(s==null?null:s.$ti.l("4?").a(s.a.i(0,"fallback")))
return new A.d_()},
xc(b9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=null,b6="pbrMetallicRoughness",b7="baseColorFactor",b8=t.f
b8.a(b9)
if(t.I.b(b9.i(0,b6))){s=b8.a(b9.i(0,b6))
b8=t.j
if(b8.b(s.i(0,b7))){b8=J.aU(b8.a(s.i(0,b7)),t.H)
r=b8.$ti
q=r.l("af<x.E,H>")
b8=A.v(new A.af(b8,r.l("H(x.E)").a(new A.ni()),q),q.l("a9.E"))
b8.$flags=1
b8=b8}else b8=B.fU
r=A.aC(s.i(0,"baseColorTexture"))
q=A.b8(s.i(0,"metallicFactor"))
if(q==null)q=1
p=A.b8(s.i(0,"roughnessFactor"))
if(p==null)p=1
o=new A.l8(b8,r,q,p,A.aC(s.i(0,"metallicRoughnessTexture")))}else o=b5
n=b9.i(0,"emissiveFactor")
m=t.Y.a(b9.i(0,"extensions"))
l=A.b9(m,"KHR_materials_anisotropy")
k=A.b9(m,"KHR_materials_clearcoat")
j=A.b9(m,"KHR_materials_diffuse_transmission")
i=A.b9(m,"KHR_materials_dispersion")
h=A.b9(m,"KHR_materials_emissive_strength")
g=A.b9(m,"KHR_materials_ior")
f=A.b9(m,"KHR_materials_iridescence")
e=A.b9(m,"KHR_materials_sheen")
d=A.b9(m,"KHR_materials_specular")
c=A.b9(m,"KHR_materials_transmission")
b=A.b9(m,"KHR_materials_volume")
b8=A.aK(b9.i(0,"name"))
r=A.aC(b9.i(0,"normalTexture"))
q=A.aC(b9.i(0,"occlusionTexture"))
p=A.aC(b9.i(0,"emissiveTexture"))
if(t.j.b(n)){a=J.aU(n,t.H)
a0=a.$ti
a1=a0.l("af<x.E,H>")
a=A.v(new A.af(a,a0.l("H(x.E)").a(new A.nj()),a1),a1.l("a9.E"))
a.$flags=1
a=a}else a=B.bU
a0=A.aK(b9.i(0,"alphaMode"))
if(a0==null)a0="OPAQUE"
a1=A.b8(b9.i(0,"alphaCutoff"))
if(a1==null)a1=0.5
a2=A.mU(b9.i(0,"doubleSided"))
a3=m==null?b5:m.W("KHR_materials_unlit")
a4=l==null?b5:new A.l_(A.aL(l,"anisotropyStrength",0),A.aL(l,"anisotropyRotation",0),A.aC(l.$ti.l("4?").a(l.a.i(0,"anisotropyTexture"))))
if(k==null)a5=b5
else{a5=A.aL(k,"clearcoatFactor",0)
a6=k.a
a7=k.$ti.l("4?")
a6=new A.l0(a5,A.aC(a7.a(a6.i(0,"clearcoatTexture"))),A.aL(k,"clearcoatRoughnessFactor",0),A.aC(a7.a(a6.i(0,"clearcoatRoughnessTexture"))),A.aC(a7.a(a6.i(0,"clearcoatNormalTexture"))))
a5=a6}if(j==null)a6=b5
else{a6=A.aL(j,"diffuseTransmissionFactor",0)
a7=j.a
a8=j.$ti.l("4?")
a7=new A.l1(a6,A.aC(a8.a(a7.i(0,"diffuseTransmissionTexture"))),A.hX(j,"diffuseTransmissionColorFactor",B.b1),A.aC(a8.a(a7.i(0,"diffuseTransmissionColorTexture"))))
a6=a7}a7=A.aL(i,"dispersion",0)
a8=A.aL(h,"emissiveStrength",1)
a9=A.aL(g,"ior",1.5)
if(f==null)b0=b5
else{b0=A.aL(f,"iridescenceFactor",0)
b1=f.a
b2=f.$ti.l("4?")
b1=new A.l2(b0,A.aC(b2.a(b1.i(0,"iridescenceTexture"))),A.aL(f,"iridescenceIor",1.3),A.aL(f,"iridescenceThicknessMinimum",100),A.aL(f,"iridescenceThicknessMaximum",400),A.aC(b2.a(b1.i(0,"iridescenceThicknessTexture"))))
b0=b1}if(e==null)b1=b5
else{b1=A.hX(e,"sheenColorFactor",B.bU)
b2=e.a
b3=e.$ti.l("4?")
b2=new A.l3(b1,A.aC(b3.a(b2.i(0,"sheenColorTexture"))),A.aL(e,"sheenRoughnessFactor",0),A.aC(b3.a(b2.i(0,"sheenRoughnessTexture"))))
b1=b2}if(d==null)b2=b5
else{b2=A.aL(d,"specularFactor",1)
b3=d.a
b4=d.$ti.l("4?")
b3=new A.l4(b2,A.aC(b4.a(b3.i(0,"specularTexture"))),A.hX(d,"specularColorFactor",B.b1),A.aC(b4.a(b3.i(0,"specularColorTexture"))))
b2=b3}b3=c==null?b5:new A.l5(A.aL(c,"transmissionFactor",0),A.aC(c.$ti.l("4?").a(c.a.i(0,"transmissionTexture"))))
b4=b==null?b5:new A.l6(A.aL(b,"thicknessFactor",0),A.aC(b.$ti.l("4?").a(b.a.i(0,"thicknessTexture"))),A.aL(b,"attenuationDistance",1/0),A.hX(b,"attenuationColor",B.b1))
return new A.d2(b8,o,r,q,p,a,a0,a1,a2===!0,a3===!0,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4)},
b9(a,b){var s=a==null?null:a.i(0,b)
return t.I.b(s)?s.cC(0,t.N,t.X):null},
aL(a,b,c){var s=A.b8(a==null?null:a.$ti.l("4?").a(a.a.i(0,b)))
if(s==null)s=null
return s==null?c:s},
hX(a,b,c){var s,r,q,p=a.$ti.l("4?").a(a.a.i(0,b))
if(t.j.b(p)){s=J.aU(p,t.H)
r=s.$ti
q=r.l("af<x.E,H>")
s=A.v(new A.af(s,r.l("H(x.E)").a(new A.ns()),q),q.l("a9.E"))
s.$flags=1
s=s}else s=c
return s},
aC(a){var s,r,q,p,o,n=null,m="texCoord"
if(!t.I.b(a))return n
t.f.a(a)
s=A.b9(t.Y.a(a.i(0,"extensions")),"KHR_texture_transform")
r=A.t(a.i(0,"index"))
q=A.a5(a.i(0,m))
if(q==null)q=0
p=A.b8(a.i(0,"scale"))
if(p==null)p=n
o=A.b8(a.i(0,"strength"))
if(o==null)o=n
return new A.fq(r,q,p,o,s==null?n:new A.l9(A.hX(s,"offset",B.fn),A.aL(s,"rotation",0),A.hX(s,"scale",B.fS),A.a5(s.$ti.l("4?").a(s.a.i(0,m)))))},
xj(a){var s,r
t.f.a(a)
s=A.b9(t.Y.a(a.i(0,"extensions")),"KHR_texture_basisu")
r=A.a5(a.i(0,"source"))
A.a5(a.i(0,"sampler"))
return new A.d9(r,A.a5(s==null?null:s.$ti.l("4?").a(s.a.i(0,"source"))))},
x9(a){t.f.a(a)
return new A.d0(A.aK(a.i(0,"uri")),A.a5(a.i(0,"bufferView")),A.aK(a.i(0,"mimeType")))},
xg(a){t.f.a(a)
A.a5(a.i(0,"magFilter"))
A.a5(a.i(0,"minFilter"))
A.a5(a.i(0,"wrapS"))
A.a5(a.i(0,"wrapT"))
return new A.d6()},
xi(a){var s,r,q
t.f.a(a)
A.aK(a.i(0,"name"))
s=A.a5(a.i(0,"inverseBindMatrices"))
r=A.a5(a.i(0,"skeleton"))
q=t.g.a(a.i(0,"joints"))
if(q==null)q=B.x
return new A.d8(s,r,J.aU(q,t.p))},
x5(a){var s,r
t.f.a(a)
s=t.g
r=s.a(a.i(0,"channels"))
if(r==null)r=B.x
r=J.kt(r,new A.nf(),t.gb)
r=A.v(r,r.$ti.l("a9.E"))
r.$flags=1
s=s.a(a.i(0,"samplers"))
if(s==null)s=B.x
s=J.kt(s,new A.ng(),t.hI)
s=A.v(s,s.$ti.l("a9.E"))
s.$flags=1
return new A.cZ(A.aK(a.i(0,"name")),r,s)},
nh:function nh(){},
n9:function n9(a,b){this.a=a
this.b=b},
nm:function nm(){},
nl:function nl(){},
nk:function nk(a){this.a=a},
ni:function ni(){},
nj:function nj(){},
ns:function ns(){},
nf:function nf(){},
ng:function ng(){},
yt(e7,e8,e9,f0,f1,f2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,e0,e1,e2,e3,e4,e5="JOINTS_0",e6="WEIGHTS_0"
if(f2.f!=null){s=A.rr(e7,e8,e9,f2)
e7=s.a
e9=s.b
e8=s.c}r=f2.a
q=r.i(0,"POSITION")
if(q==null)throw A.d(B.eL)
if(q>>>0!==q||q>=e7.length)return A.a(e7,q)
p=A.bc(e7[q],e9,e8)
o=p.length
n=o/3|0
m=f2.b
if(m!=null){if(m>>>0!==m||m>=e7.length)return A.a(e7,m)
l=e7[m]
k=A.rB(l,e9,e8)
j=l.a===B.an}else{k=new Uint32Array(n)
for(i=0;i<n;++i)k[i]=i
j=!1}h=A.ri("TEXCOORD_0",f2,e7,e9,e8,n)
g=A.ri("TEXCOORD_1",f2,e7,e9,e8,n)
f=A.xp("COLOR_0",f2,e7,e9,e8,n)
e=A.xq("TANGENT",f2,e7,e9,e8,n)
d=f1&&r.W(e5)&&r.W(e6)
if(d){m=r.i(0,e5)
m.toString
if(!(m>=0&&m<e7.length))return A.a(e7,m)
c=A.bc(e7[m],e9,e8)}else c=null
if(d){m=r.i(0,e6)
m.toString
if(!(m>=0&&m<e7.length))return A.a(e7,m)
b=A.bc(e7[m],e9,e8)}else b=null
m=t.p
if(r.W("NORMAL")){r=r.i(0,"NORMAL")
r.toString
if(!(r>=0&&r<e7.length))return A.a(e7,r)
a=A.bc(e7[r],e9,e8)
a0=J.dh(n,m)
for(i=0;i<n;++i)a0[i]=i
a1=j
a2=k
a3=a0}else{r=k.length
a4=r/3|0
a5=a4*3
a3=A.S(a5,0,!1,m)
m=a5*3
a=new Float32Array(m)
for(a6=0;a6<a4;++a6){a7=a6*3
if(!(a7<r))return A.a(k,a7)
a8=k[a7]
a9=a7+1
if(!(a9<r))return A.a(k,a9)
b0=k[a9]
a9=a7+2
if(!(a9<r))return A.a(k,a9)
b1=k[a9]
a9=a8*3
if(!(a9<o))return A.a(p,a9)
b2=p[a9]
b3=a9+1
if(!(b3<o))return A.a(p,b3)
b4=p[b3]
a9+=2
if(!(a9<o))return A.a(p,a9)
b5=p[a9]
a9=b0*3
if(!(a9<o))return A.a(p,a9)
b6=p[a9]-b2
b3=a9+1
if(!(b3<o))return A.a(p,b3)
b7=p[b3]-b4
a9+=2
if(!(a9<o))return A.a(p,a9)
b8=p[a9]-b5
a9=b1*3
if(!(a9<o))return A.a(p,a9)
b9=p[a9]-b2
b3=a9+1
if(!(b3<o))return A.a(p,b3)
c0=p[b3]-b4
a9+=2
if(!(a9<o))return A.a(p,a9)
c1=p[a9]-b5
c2=b7*c1-b8*c0
c3=b8*b9-b6*c1
c4=b6*c0-b7*b9
c5=Math.sqrt(c2*c2+c3*c3+c4*c4)
if(c5>1e-12){c2/=c5
c3/=c5
c4/=c5}else{c2=0
c3=1
c4=0}for(c6=0;c6<3;++c6){c7=a7+c6
if(!(c7<r))return A.a(k,c7)
B.b.h(a3,c7,k[c7])
a9=c7*3
if(!(a9<m))return A.a(a,a9)
a[a9]=c2
b3=a9+1
if(!(b3<m))return A.a(a,b3)
a[b3]=c3
a9+=2
if(!(a9<m))return A.a(a,a9)
a[a9]=c4}}a2=new Uint32Array(a5)
for(c7=0;c7<a5;++c7)a2[c7]=c7
a1=a5>65536}c8=a3.length
c9=(d?104:72)/4|0
r=c8*c9
d0=new Float32Array(r)
for(m=a.length,a7=h.length,a9=g.length,b3=f.length,d1=e.length,c7=0;c7<c8;++c7){d2=c7*c9
d3=a3[c7]
d4=d3*3
if(!(d4<o))return A.a(p,d4)
d5=p[d4]
if(!(d2<r))return A.a(d0,d2)
d0[d2]=d5
d5=d2+1
d6=d4+1
if(!(d6<o))return A.a(p,d6)
d6=p[d6]
if(!(d5<r))return A.a(d0,d5)
d0[d5]=d6
d6=d2+2
d4+=2
if(!(d4<o))return A.a(p,d4)
d4=p[d4]
if(!(d6<r))return A.a(d0,d6)
d0[d6]=d4
d4=d2+3
d6=c7*3
if(!(d6<m))return A.a(a,d6)
d5=a[d6]
if(!(d4<r))return A.a(d0,d4)
d0[d4]=d5
d5=d2+4
d4=d6+1
if(!(d4<m))return A.a(a,d4)
d4=a[d4]
if(!(d5<r))return A.a(d0,d5)
d0[d5]=d4
d4=d2+5
d6+=2
if(!(d6<m))return A.a(a,d6)
d6=a[d6]
if(!(d4<r))return A.a(d0,d4)
d0[d4]=d6
d6=d2+6
d4=d3*2
if(!(d4<a7))return A.a(h,d4)
d5=h[d4]
if(!(d6<r))return A.a(d0,d6)
d0[d6]=d5
d5=d2+7
d6=d4+1
if(!(d6<a7))return A.a(h,d6)
d7=h[d6]
if(!(d5<r))return A.a(d0,d5)
d0[d5]=d7
d7=d2+8
if(!(d4<a9))return A.a(g,d4)
d4=g[d4]
if(!(d7<r))return A.a(d0,d7)
d0[d7]=d4
d4=d2+9
if(!(d6<a9))return A.a(g,d6)
d6=g[d6]
if(!(d4<r))return A.a(d0,d4)
d0[d4]=d6
d6=d2+10
d4=d3*4
if(!(d4<b3))return A.a(f,d4)
d7=f[d4]
if(!(d6<r))return A.a(d0,d6)
d0[d6]=d7
d7=d2+11
d6=d4+1
if(!(d6<b3))return A.a(f,d6)
d5=f[d6]
if(!(d7<r))return A.a(d0,d7)
d0[d7]=d5
d5=d2+12
d7=d4+2
if(!(d7<b3))return A.a(f,d7)
d8=f[d7]
if(!(d5<r))return A.a(d0,d5)
d0[d5]=d8
d8=d2+13
d5=d4+3
if(!(d5<b3))return A.a(f,d5)
d9=f[d5]
if(!(d8<r))return A.a(d0,d8)
d0[d8]=d9
d9=d2+14
if(!(d4<d1))return A.a(e,d4)
d8=e[d4]
if(!(d9<r))return A.a(d0,d9)
d0[d9]=d8
d8=d2+15
if(!(d6<d1))return A.a(e,d6)
d9=e[d6]
if(!(d8<r))return A.a(d0,d8)
d0[d8]=d9
d9=d2+16
if(!(d7<d1))return A.a(e,d7)
d8=e[d7]
if(!(d9<r))return A.a(d0,d9)
d0[d9]=d8
d8=d2+17
if(!(d5<d1))return A.a(e,d5)
d9=e[d5]
if(!(d8<r))return A.a(d0,d8)
d0[d8]=d9
if(d){e0=d2+18
d8=c.length
if(!(d4<d8))return A.a(c,d4)
d9=c[d4]
if(!(e0<r))return A.a(d0,e0)
d0[e0]=d9
d9=e0+1
if(!(d6<d8))return A.a(c,d6)
e1=c[d6]
if(!(d9<r))return A.a(d0,d9)
d0[d9]=e1
e1=e0+2
if(!(d7<d8))return A.a(c,d7)
d9=c[d7]
if(!(e1<r))return A.a(d0,e1)
d0[e1]=d9
d9=e0+3
if(!(d5<d8))return A.a(c,d5)
d8=c[d5]
if(!(d9<r))return A.a(d0,d9)
d0[d9]=d8
d8=e0+4
d9=b.length
if(!(d4<d9))return A.a(b,d4)
d4=b[d4]
if(!(d8<r))return A.a(d0,d8)
d0[d8]=d4
d4=e0+5
if(!(d6<d9))return A.a(b,d6)
d6=b[d6]
if(!(d4<r))return A.a(d0,d4)
d0[d4]=d6
d6=e0+6
if(!(d7<d9))return A.a(b,d7)
d7=b[d7]
if(!(d6<r))return A.a(d0,d6)
d0[d6]=d7
d7=e0+7
if(!(d5<d9))return A.a(b,d5)
d5=b[d5]
if(!(d7<r))return A.a(d0,d7)
d0[d7]=d5}}if(f0===B.F){for(d2=0;d2<r;d2+=c9){o=d2+2
if(!(o<r))return A.a(d0,o)
d0[o]=-d0[o]
o=d2+5
if(!(o<r))return A.a(d0,o)
d0[o]=-d0[o]
o=d2+16
if(!(o<r))return A.a(d0,o)
d0[o]=-d0[o]
o=d2+17
if(!(o<r))return A.a(d0,o)
d0[o]=-d0[o]}for(r=a2.length,o=a2.$flags|0,i=0;m=i+2,m<r;i+=3){a7=i+1
if(!(a7<r))return A.a(a2,a7)
e2=a2[a7]
a9=a2[m]
o&2&&A.b(a2)
a2[a7]=a9
a2[m]=e2}}if(a1)e3=J.U(B.l.gu(a2),a2.byteOffset,a2.byteLength)
else{r=a2.length
e4=new Uint16Array(r)
for(i=0;i<r;++i)e4[i]=a2[i]
e3=J.U(B.r.gu(e4),e4.byteOffset,e4.byteLength)}return new A.lK(J.U(B.u.gu(d0),d0.byteOffset,d0.byteLength),c8,e3,a1,d,A.x2(f2,e7,e9,e8,f0,n,a3))},
x2(a3,a4,a5,a6,a7,a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=a3.r
if(a2.length===0)return null
s=a3.a
r=s.W("NORMAL")
q=s.W("TANGENT")
p=B.b.eK(a2,new A.nc())
o=B.b.eK(a2,new A.nd())
if(p&&!r)A.o0("glTF morph targets carry NORMAL deltas but the base primitive has no authored normals; morphing keeps the generated flat normals")
if(o&&!q)A.o0("glTF morph targets carry TANGENT deltas but the base primitive has no authored tangents; ignoring them")
n=p&&r
m=o&&q&&r
l=a9.length
k=a2.length
s=k*l*3
j=new Float32Array(s)
if(n)i=new Float32Array(s)
else i=null
if(m)h=new Float32Array(s)
else h=null
g=new A.ne(a4,a8,a5,a6,l,a7,a9)
for(s=h!=null,f=i!=null,e=0;e<k;++e){if(!(e<a2.length))return A.a(a2,e)
d=a2[e]
c=d.a
b=d.$ti.l("4?")
a=b.a(c.i(0,"POSITION"))
if(a!=null)g.$3(j,e,a)
a0=b.a(c.i(0,"NORMAL"))
if(f&&a0!=null)g.$3(i,e,a0)
a1=b.a(c.i(0,"TANGENT"))
if(s&&a1!=null)g.$3(h,e,a1)}return new A.lJ(k,j,i,h)},
xq(a,b,c,d,e,f){var s=b.a.i(0,a)
if(s==null)return new Float32Array(f*4)
if(s>>>0!==s||s>=c.length)return A.a(c,s)
return A.bc(c[s],d,e)},
ri(a,b,c,d,e,f){var s=b.a.i(0,a)
if(s==null)return new Float32Array(f*2)
if(s>>>0!==s||s>=c.length)return A.a(c,s)
return A.bc(c[s],d,e)},
xp(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j,i=b.a.i(0,a)
if(i==null){s=f*4
r=new Float32Array(s)
for(q=0;q<f;++q){p=q*4
if(!(p<s))return A.a(r,p)
r[p]=1
o=p+1
if(!(o<s))return A.a(r,o)
r[o]=1
o=p+2
if(!(o<s))return A.a(r,o)
r[o]=1
p+=3
if(!(p<s))return A.a(r,p)
r[p]=1}return r}if(i>>>0!==i||i>=c.length)return A.a(c,i)
n=c[i]
m=A.bc(n,d,e)
if(n.c===B.bF)return m
s=f*4
r=new Float32Array(s)
for(p=m.length,q=0;q<f;++q){o=q*4
l=q*3
if(!(l<p))return A.a(m,l)
k=m[l]
if(!(o<s))return A.a(r,o)
r[o]=k
k=o+1
j=l+1
if(!(j<p))return A.a(m,j)
j=m[j]
if(!(k<s))return A.a(r,k)
r[k]=j
j=o+2
l+=2
if(!(l<p))return A.a(m,l)
l=m[l]
if(!(j<s))return A.a(r,j)
r[j]=l
o+=3
if(!(o<s))return A.a(r,o)
r[o]=1}return r},
lK:function lK(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.e=d
_.f=e
_.w=f},
lJ:function lJ(a,b,c,d){var _=this
_.a=a
_.c=b
_.d=c
_.e=d},
nc:function nc(){},
nd:function nd(){},
ne:function ne(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g},
pR(a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q){return new A.kY(m,n,k,j,a,c,d,h,p,f,l,o,b,g,i,q)},
rC(a,b){if(a!=null&&a.length!==0)return a
return"node_"+b},
yU(a){var s,r,q,p,o,n
for(s=a.b,r=s.length,q=null,p=0;p<r;++p){o=s[p]
if(o.d!==4)continue
n=o.r.length
if(q==null)q=n
if(n!==q){s=a.a
throw A.d(A.M('glTF mesh "'+(s==null?"":s)+'" has primitives with mismatched morph target counts ('+q+" vs "+n+"); all primitives of a mesh must share the same targets",null,null))}}},
pQ(a){return B.b.hJ(B.k5,new A.kV(a),new A.kW(a))},
tK(a){return B.b.hJ(B.jq,new A.kT(a),new A.kU(a))},
kY:function kY(a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j
_.z=k
_.Q=l
_.as=m
_.at=n
_.ay=o
_.ch=p},
d5:function d5(a,b,c,d,e,f){var _=this
_.b=a
_.c=b
_.d=c
_.e=d
_.f=e
_.r=f},
d1:function d1(){},
d7:function d7(a){this.b=a},
d4:function d4(a,b,c,d,e,f,g,h,i,j){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j},
d3:function d3(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
kZ:function kZ(a,b){this.a=a
this.b=b},
e7:function e7(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g},
bq:function bq(a,b,c,d){var _=this
_.c=a
_.d=b
_.a=c
_.b=d},
kV:function kV(a){this.a=a},
kW:function kW(a){this.a=a},
be:function be(a,b,c,d){var _=this
_.c=a
_.d=b
_.a=c
_.b=d},
kT:function kT(a){this.a=a},
kU:function kU(a){this.a=a},
c2:function c2(a,b,c,d,e,f,g,h,i){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i},
kS:function kS(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
bp:function bp(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=c
_.e=d},
l7:function l7(a,b,c,d,e,f,g){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g},
d_:function d_(){},
d2:function d2(a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,a0,a1){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j
_.z=k
_.Q=l
_.as=m
_.at=n
_.ax=o
_.ay=p
_.ch=q
_.CW=r
_.cx=s
_.cy=a0
_.db=a1},
l_:function l_(a,b,c){this.a=a
this.b=b
this.c=c},
l0:function l0(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
l1:function l1(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
l2:function l2(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
l3:function l3(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
l4:function l4(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
l5:function l5(a,b){this.a=a
this.b=b},
l6:function l6(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
l8:function l8(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
fq:function fq(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
l9:function l9(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
d9:function d9(a,b){this.a=a
this.c=b},
d0:function d0(a,b,c){this.a=a
this.b=b
this.c=c},
d6:function d6(){},
d8:function d8(a,b,c){this.b=a
this.c=b
this.d=c},
cZ:function cZ(a,b,c){this.a=a
this.b=b
this.c=c},
e4:function e4(a,b,c){this.a=a
this.b=b
this.c=c},
e5:function e5(a,b,c){this.a=a
this.b=b
this.c=c},
e6:function e6(a){this.a=a},
yf(a){var s,r,q,p,o,n,m=null,l=a.x,k=A.S(l.length,B.K,!1,t.eB),j=new A.nU(k,A.S(l.length,!1,!1,t.y))
for(l=a.w,s=l.length,r=0;r<l.length;l.length===s||(0,A.I)(l),++r){q=l[r]
p=q.b
o=p==null
j.$2(o?m:p.b,B.K)
j.$2(q.e,B.K)
j.$2(q.c,B.bg)
j.$2(o?m:p.e,B.v)
j.$2(q.d,B.v)
n=q.z
j.$2(n==null?m:n.c,B.v)
o=q.Q
n=o==null
j.$2(n?m:o.b,B.v)
j.$2(n?m:o.d,B.v)
j.$2(n?m:o.e,B.bg)
o=q.as
n=o==null
j.$2(n?m:o.b,B.v)
j.$2(n?m:o.d,B.K)
o=q.ch
n=o==null
j.$2(n?m:o.b,B.v)
j.$2(n?m:o.f,B.v)
o=q.CW
n=o==null
j.$2(n?m:o.b,B.K)
j.$2(n?m:o.d,B.v)
o=q.cx
n=o==null
j.$2(n?m:o.b,B.v)
j.$2(n?m:o.d,B.K)
o=q.cy
j.$2(o==null?m:o.b,B.v)
o=q.db
j.$2(o==null?m:o.b,B.v)}return k},
nU:function nU(a,b){this.a=a
this.b=b},
yn(a){var s
if(a.length<12)return!1
for(s=0;s<12;++s)if(a[s]!==B.b5[s])return!1
return!0},
xY(a){var s,r,q,p,o,n,m,l,k,j,i,h,g
if(a.r!==1||a.f>1||a.e>1)A.D(A.au("Only 2D non-array standard KTX2 textures are supported"))
s=a.c
r=Math.max(1,a.d)
if(s<1||s>16384||r>16384)A.D(A.au("Implausible dimensions "+s+"x"+A.y(r)))
q=A.yN(a)
p=q.b===2
o=q.a
switch(o){case 166:n=A.i([],t.F)
for(o=a.w,m=0;m<o.length;++m){l=Math.max(1,B.a.k(s,m))
k=Math.max(1,B.a.k(r,m))
B.b.t(n,new A.cw(l,k,A.xZ(A.re(a,m),l,k)))}q.ghL()
return new A.hj(n,p)
case 163:if(a.x!==B.bT)throw A.d(A.au("ETC1S color model without BasisLZ supercompression"))
o=a.w
l=o.length
j=new A.kK(A.i([],t.n5))
j.iy(a.Q,l)
n=A.i([],t.F)
for(m=0;m<o.length;++m){l=Math.max(1,B.a.k(s,m))
k=Math.max(1,B.a.k(r,m))
B.b.t(n,new A.cw(l,k,j.lA(o[m].a,m,l,k)))}q.ghL()
return new A.hj(n,p)
default:l=a.a
if(l===37||l===43){n=A.i([],t.F)
for(o=a.w,m=0;m<o.length;++m){k=Math.max(1,B.a.k(s,m))
i=Math.max(1,B.a.k(r,m))
h=A.re(a,m)
g=k*i*4
if(h.length<g)throw A.d(A.au("Truncated RGBA8 level "+m))
B.b.t(n,new A.cw(k,i,A.a4(h,0,g)))}return new A.hj(n,p||l===43)}throw A.d(A.au("Unsupported KTX2 color model "+o+" (vkFormat "+l+")"))}},
re(a,b){var s,r=a.w
if(!(b<r.length))return A.a(r,b)
s=r[b]
switch(a.x.a){case 0:return s.a
case 2:return A.zA(s.a,s.b)
case 3:throw A.d(A.au("Zlib supercompression is not supported"))
case 1:throw A.d(A.au("BasisLZ supercompression outside an ETC1S texture"))}},
hj:function hj(a,b){this.a=a
this.b=b},
qN(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=t.p,b=A.S(17,0,!1,c)
for(s=a.length,r=0,q=0,p=0;p<s;++p){o=a[p]
if(o>16)throw A.d(B.ed)
if(o>0){B.b.h(b,o,b[o]+1);++q
if(o>r)r=o}}if(q===0)return new A.hC(new Int32Array(1),0)
n=A.S(18,0,!1,c)
for(m=0,l=1;l<=16;){m=m+b[l]<<1>>>0;++l
B.b.h(n,l,m)}if(m!==131072&&q!==1)throw A.d(B.eN)
c=B.a.N(1,r)
k=new Int32Array(c)
B.m.a_(k,0,c,-1)
for(j=0;j<s;++j){o=a[j]
if(o===0)continue
if(!(o<18))return A.a(n,o)
i=n[o]
B.b.h(n,o,i+1)
for(h=i,g=0,f=0;f<o;++f){g=(g<<1|h&1)>>>0
h=h>>>1}e=(o<<16|j)>>>0
for(d=g;d<c;d+=B.a.N(1,o)){if(!(d>=0))return A.a(k,d)
if(k[d]!==-1)throw A.d(B.eW)
if(!(d<c))return A.a(k,d)
k[d]=e}}return new A.hC(k,r)},
eM:function eM(a){var _=this
_.a=a
_.d=_.c=_.b=0},
hC:function hC(a,b){this.a=a
this.b=b},
iq:function iq(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=c
_.e=d},
kK:function kK(a){var _=this
_.a=a
_.y=_.x=_.w=_.r=_.f=_.e=_.d=_.c=_.b=$},
kL:function kL(a){this.a=a},
hP:function hP(a,b){this.a=a
this.b=b},
xZ(a,b,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=B.a.k(b+3,2),c=B.a.k(a0+3,2)
if(a.length<d*c*16)throw A.d(B.ez)
s=new Uint8Array(b*a0*4)
r=new Uint8Array(64)
q=new Uint8Array(18)
p=new A.mv(q,new Uint8Array(32))
for(o=0;o<c;++o)for(q=o*4,n=a0-q,m=n<4,l=o*d,k=0;k<d;++k){A.x6(a,(l+k)*16,p)
A.vS(p,r)
j=m?n:4
i=k*4
h=b-i
for(g=(h<4?h:4)*4,f=0;f<j;++f){e=((q+f)*b+i)*4
B.d.a1(s,e,e+g,r,f*16)}}return s},
xG(a){return $.xE.d8(a,new A.nr(a))},
xF(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h,g,f
if(!(c<21))return A.a(B.a_,c)
s=B.a_[c]
r=s[0]
q=s[1]
p=s[2]
if(q===0&&p===0){for(o=0,n=8;n>0;){m=n<r?n:r
l=m<r?B.a.X(a,r-m):a
n-=m
o=(o|B.a.L(l,n))>>>0}return o}s=B.o4.i(0,c)
s.toString
k=(a&1)!==0?511:0
for(j=s.a,i=j.length,h=0,g=0;g<9;++g){h=h<<1>>>0
if(!(g<i))return A.a(j,g)
f=j.charCodeAt(g)
if(f!==48)h=(h|B.a.X(a,f-97)&1)>>>0}return(k&128|(b*s.b+h^k)>>>2)>>>0},
ba(a,b,c,d){var s,r,q,p,o
if(d===0)return 0
s=b+B.a.k(c,3)
r=c&7
q=a.length
if(!(s<q))return A.a(a,s)
p=a[s]
o=s+1
if(o<q)p|=a[o]<<8
if(d+r>16&&s+2<q){o=s+2
if(!(o<q))return A.a(a,o)
p|=a[o]<<16}return(p>>>r&B.a.L(1,d)-1)>>>0},
ra(a,b,c){return B.a.k(((a<<8|a)>>>0)*(64-c)+((b<<8|b)>>>0)*c+32,6)>>>8},
rf(a,b,c){if(b===3){if(c>=11)throw A.d(B.aT)
return new A.ae(B.jL[c],B.ku[c])}if(b===2){if(a===7){if(c>=19)throw A.d(B.aT)
return new A.ae(B.iU[c],B.ka[c])}if(c>=30)throw A.d(B.aT)
return new A.ae(B.k2[c],B.n0[c])}return B.oz},
x6(c1,c2,c3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0
if(!(c2<c1.length))return A.a(c1,c2)
s=B.lP[c1[c2]&127]
if(s>=19)throw A.d(B.ec)
c3.a=s
c3.c=c3.b=0
r=B.nj[s]
if(s===8){c3.d=A.ba(c1,c2,r,8)
c3.e=A.ba(c1,c2,r+8,8)
c3.f=A.ba(c1,c2,r+16,8)
c3.r=A.ba(c1,c2,r+24,8)
return}r+=B.mX[s]
q=B.b0[s]
A:{if(2===s||4===s||7===s||9===s||16===s){p=A.ba(c1,c2,r,5)
r+=5
break A}if(3===s){p=A.ba(c1,c2,r,4)
r+=4}else p=0}c3.b=p
o=A.rf(s,q,p).b
n=B.ce[s]===2
if(n)if(s===17)m=3
else{m=A.ba(c1,c2,r,2)
r+=2}else m=0
c3.c=m
l=B.bY[s]
k=B.cB[s]
j=l*2*q
if(!(k<21))return A.a(B.a_,k)
i=B.a_[k]
h=i[0]
g=i[1]
f=i[2]
i=g!==0
if(i){e=B.a.F(j+4,5)
d=5
c=3}else if(f!==0){e=B.a.F(j+2,3)
d=3
c=5}else{e=0
d=0
c=0}b=A.S(8,0,!1,t.p)
for(a=e-1,a0=j-a*d,a1=4===a0,a2=3===a0,a3=2===a0,a4=1===a0,a5=0;a5<e;++a5){a6=i?8:7
if(a5===a){a7=5
if(i){B:{if(a4){a8=2
break B}if(a3){a8=4
break B}if(a2){a8=a7
break B}if(a1){a8=7
break B}a8=a6
break B}a6=a8}else{C:{if(a4){a8=3
break C}if(a3){a8=a7
break C}a8=a6
break C}a6=a8}}B.b.h(b,a5,A.ba(c1,c2,r,a6))
r+=a6}a9=c3.w
for(i=e!==0,b0=0,b1=0,b2=0,a5=0;a5<j;++a5){b3=A.ba(c1,c2,r,h)
r+=h
if(i){if(b1===0){b4=b2+1
if(!(b2<8))return A.a(b,b2)
b0=b[b2]
b2=b4
b1=d}b3=(b3|B.a.N(B.a.E(b0,c),h))>>>0
b0=B.a.T(b0,c);--b1}a9.$flags&2&&A.b(a9)
if(!(a5<18))return A.a(a9,a5)
a9[a5]=b3}b5=B.cx[s]
b6=c3.x
if(n){n=b5-1
i=A.ba(c1,c2,r,n)
b6.$flags&2&&A.b(b6)
b6[0]=i
r+=n
b6[1]=A.ba(c1,c2,r,n)
r+=n
for(a5=2;a5<32;++a5){n=A.ba(c1,c2,r,b5)
b6.$flags&2&&A.b(b6)
if(!(a5<32))return A.a(b6,a5)
b6[a5]=n
r+=b5}}else if(q===1){n=b5-1
i=A.ba(c1,c2,r,n)
b6.$flags&2&&A.b(b6)
b6[0]=i
r+=n
for(a5=1;a5<16;++a5){n=A.ba(c1,c2,r,b5)
b6.$flags&2&&A.b(b6)
if(!(a5<32))return A.a(b6,a5)
b6[a5]=n
r+=b5}}else for(n=o.length,b7=b5-1,a5=0;a5<16;++a5){b9=0
for(;;){if(!(b9<q)){b8=!1
break}if(!(b9<n))return A.a(o,b9)
if(o[b9]===a5){b8=!0
break}++b9}c0=b8?b7:b5
i=A.ba(c1,c2,r,c0)
b6.$flags&2&&A.b(b6)
if(!(a5<32))return A.a(b6,a5)
b6[a5]=i
r+=c0}},
vS(b0,b1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9=b0.a
if(a9===8){for(s=b0.d,r=b1.$flags|0,q=b0.e,p=b0.f,o=b0.r,n=0;n<16;++n){m=n*4
r&2&&A.b(b1)
if(!(m<64))return A.a(b1,m)
b1[m]=s
l=m+1
if(!(l<64))return A.a(b1,l)
b1[l]=q
l=m+2
if(!(l<64))return A.a(b1,l)
b1[l]=p
m+=3
if(!(m<64))return A.a(b1,m)
b1[m]=o}return}if(!(a9<19))return A.a(B.b0,a9)
k=B.b0[a9]
j=B.ce[a9]
i=B.bY[a9]
h=A.rf(a9,k,b0.b).a
g=A.xG(B.cB[a9])
f=b0.w
e=b0.x
d=b0.c
c=new Uint8Array(12)
b=new Uint8Array(12)
for(s=g.length,r=i===2,a=0;a<k;++a)if(r){q=a*4
if(!(q<18))return A.a(f,q)
p=f[q]
if(!(p<s))return A.a(g,p)
a0=g[p]
p=q+1
if(!(p<18))return A.a(f,p)
o=f[p]
if(!(o<s))return A.a(g,o)
a1=g[o]
o=q+2
if(!(o<18))return A.a(f,o)
m=f[o]
if(!(m<s))return A.a(g,m)
a2=g[m]
m=q+3
if(!(m<18))return A.a(f,m)
l=f[m]
if(!(l<s))return A.a(g,l)
a3=g[l]
if(!(q<12))return A.a(c,q)
c[q]=a0
if(!(p<12))return A.a(c,p)
c[p]=a0
if(!(o<12))return A.a(c,o)
c[o]=a0
if(!(m<12))return A.a(c,m)
c[m]=a2
b[q]=a1
b[p]=a1
b[o]=a1
b[m]=a3}else for(q=a*4,p=a*i*2,a4=0;a4<4;++a4){o=q+a4
if(a4<i){m=p+a4*2
if(!(m<18))return A.a(f,m)
l=f[m]
if(!(l<s))return A.a(g,l)
l=g[l]
if(!(o<12))return A.a(c,o)
c[o]=l;++m
if(!(m<18))return A.a(f,m)
m=f[m]
if(!(m<s))return A.a(g,m)
b[o]=g[m]}else{if(!(o<12))return A.a(c,o)
c[o]=255
b[o]=255}}s=B.cx[a9]
if(!(s<6))return A.a(B.c8,s)
a5=B.c8[s]
if(j===1)for(s=a5.length,r=b1.$flags|0,n=0;n<16;++n){a=h[n]
q=e[n]
if(!(q<s))return A.a(a5,q)
a6=a5[q]
for(q=n*4,p=a*4,a4=0;a4<4;++a4){o=q+a4
m=p+a4
if(!(m<12))return A.a(c,m)
m=A.ra(c[m],b[m],a6)
r&2&&A.b(b1)
if(!(o<64))return A.a(b1,o)
b1[o]=m}}else for(s=a5.length,r=b1.$flags|0,n=0;n<16;++n){q=n*2
if(!(q<32))return A.a(e,q)
p=e[q]
if(!(p<s))return A.a(a5,p)
a7=a5[p];++q
if(!(q<32))return A.a(e,q)
q=e[q]
if(!(q<s))return A.a(a5,q)
a8=a5[q]
for(q=n*4,a4=0;a4<4;++a4){p=q+a4
o=c[a4]
m=b[a4]
o=A.ra(o,m,a4===d?a8:a7)
r&2&&A.b(b1)
if(!(p<64))return A.a(b1,p)
b1[p]=o}}},
mv:function mv(a,b){var _=this
_.r=_.f=_.e=_.d=_.c=_.b=_.a=0
_.w=a
_.x=b},
nr:function nr(a){this.a=a},
yN(a){var s,r,q,p,o,n,m,l,k,j,i=a.y,h=i.length
if(h<4)throw A.d(A.au("Data format descriptor is too short"))
s=A.a7(i,0,null)
r=s.getUint32(0,!0)
if(r>h)throw A.d(A.au("Data format descriptor size exceeds section"))
for(q=4;h=q+8,h<=r;){p=s.getUint32(q,!0)
o=s.getUint32(q+4,!0)>>>16
if(o<8||q+o>r)throw A.d(A.au("Malformed descriptor block"))
if((p&131071)===0&&p>>>17===0&&o>=24){n=s.getUint8(h)
m=s.getUint8(q+10)
l=A.i([],t.aX)
for(k=q+24,h=q+o;j=k+16,j<=h;k=j)B.b.t(l,new A.j4(s.getUint32(k,!0)>>>24&15))
return new A.lq(n,m,l)}q+=o}throw A.d(A.au("No basic data format descriptor block"))},
j4:function j4(a){this.a=a},
lq:function lq(a,b,c){this.a=a
this.b=b
this.c=c},
u3(a){var s,r
for(s=0;s<4;++s){r=B.hZ[s]
if(r.c===a)return r}throw A.d(A.au("Unknown supercompression scheme: "+a))},
q9(a,b,c,d,e,f,g,h,i,j,k,l){var s
if(j==null)s=new Uint8Array(0)
else s=j
return new A.lr(l,k,h,g,f,d,b,e,i,a,c,s)},
au(a){return new A.j5(a)},
x0(){var s=new Uint8Array(4),r=A.a7(s,0,null)
r.$flags&2&&A.b(r,11)
r.setUint32(0,4,!0)
return s},
p3(a,b){return B.a.T(a+b-1,b)*b},
ki(a,b){var s=a.getUint32(b,!0)
if(a.getUint32(b+4,!0)!==0)throw A.d(A.au("Offset/length at byte "+b+" exceeds the 4 GiB supported range"))
return s},
rn(a,b,c){a.$flags&2&&A.b(a,11)
a.setUint32(b,c,!0)
a.setUint32(b+4,0,!0)},
yO(a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7=a8.length
if(a7<80)throw A.d(A.au("Too short to be a KTX2 file"))
for(s=0;s<12;++s)if(a8[s]!==B.b5[s])throw A.d(A.au("Bad KTX2 identifier"))
r=A.a7(a8,0,null)
q=r.getUint32(12,!0)
p=r.getUint32(16,!0)
o=r.getUint32(20,!0)
n=r.getUint32(24,!0)
m=r.getUint32(28,!0)
l=r.getUint32(32,!0)
k=r.getUint32(36,!0)
j=r.getUint32(40,!0)
i=A.u3(r.getUint32(44,!0))
h=r.getUint32(48,!0)
g=r.getUint32(52,!0)
f=r.getUint32(56,!0)
e=r.getUint32(60,!0)
d=A.ki(r,64)
c=A.ki(r,72)
b=j===0?1:j
if(a7<80+24*b)throw A.d(A.au("Truncated level index"))
a=A.i([],t.iy)
for(s=0;s<b;++s){a0=80+24*s
a1=A.ki(r,a0)
a2=A.ki(r,a0+8)
a3=A.ki(r,a0+16)
a7=A.np(a8,a1,a2)
B.b.t(a,new A.fI(a7,a3))}a4=g===0?A.x0():A.np(a8,h,g)
a5=e===0?A.C(t.N,t.D):A.wa(A.np(a8,f,e))
if(c===0)a6=new Uint8Array(0)
else a6=A.np(a8,d,c)
return A.q9(a4,k,a5,l,a,m,n,o,i,a6,p,q)},
zz(a1){var s,r,q,p,o,n,m,l,k,j,i=a1.w,h=a1.y,g=A.wp(a1.z),f=a1.Q,e=a1.x,d=e===B.aX?16:1,c=80+24*i.length,b=h.length,a=b===0,a0=a?0:A.p3(c,4)
c=a?c:a0+b
a=g.length
s=a===0
r=s?0:A.p3(c,4)
c=s?c:r+a
s=f.length
q=s===0
p=q?0:A.p3(c,8)
c=q?c:p+s
q=i.length
o=A.S(q,0,!1,t.p)
for(n=i.length-1;n>=0;--n){c=B.a.T(c+d-1,d)*d
B.b.h(o,n,c)
if(!(n<i.length))return A.a(i,n)
c+=i[n].a.length}m=new Uint8Array(c)
l=A.a7(m,0,null)
B.d.ao(m,0,12,B.b5)
l.$flags&2&&A.b(l,11)
l.setUint32(12,a1.a,!0)
l.setUint32(16,a1.b,!0)
l.setUint32(20,a1.c,!0)
l.setUint32(24,a1.d,!0)
l.setUint32(28,a1.e,!0)
l.setUint32(32,a1.f,!0)
l.setUint32(36,a1.r,!0)
l.setUint32(40,i.length,!0)
l.setUint32(44,e.c,!0)
l.setUint32(48,a0,!0)
l.setUint32(52,b,!0)
l.setUint32(56,r,!0)
l.setUint32(60,a,!0)
A.rn(l,64,p)
A.rn(l,72,s)
for(n=0;n<i.length;++n){k=80+24*n
if(!(n<q))return A.a(o,n)
l.setUint32(k,o[n],!0)
l.setUint32(k+4,0,!0)
e=k+8
if(!(n<i.length))return A.a(i,n)
l.setUint32(e,i[n].a.length,!0)
l.setUint32(e+4,0,!0)
e=k+16
if(!(n<i.length))return A.a(i,n)
l.setUint32(e,i[n].b,!0)
l.setUint32(e+4,0,!0)}if(!B.d.gR(h))B.d.ao(m,a0,a0+b,h)
if(!B.d.gR(g))B.d.ao(m,r,r+a,g)
if(!B.d.gR(f))B.d.ao(m,p,p+s,f)
for(n=0;n<i.length;++n){j=i[n].a
if(!(n<q))return A.a(o,n)
e=o[n]
B.d.ao(m,e,e+j.length,j)}return m},
np(a,b,c){var s=b+c>a.length
if(s)throw A.d(A.au("Section at offset "+b+" length "+c+" is out of range"))
return A.a4(a,b,b+c)},
wp(a){var s,r,q,p,o,n,m,l,k,j,i
if(a.a===0)return new Uint8Array(0)
s=A.l(a).l("bF<1>")
r=A.v(new A.bF(a,s),s.l("f.E"))
B.b.dm(r)
q=new A.eN(A.i([],t.a))
for(s=r.length,p=0;p<r.length;r.length===s||(0,A.I)(r),++p){o=r[p]
n=B.a4.bp(o)
m=a.i(0,o)
l=n.length+1+m.length
k=new Uint8Array(4)
j=A.a7(k,0,null)
j.$flags&2&&A.b(j,11)
j.setUint32(0,l,!0)
q.t(0,k)
q.t(0,n)
q.cV(0)
q.t(0,m)
i=B.a.F(l+4-1,4)*4-l
if(i>0)q.t(0,new Uint8Array(i))}return q.cn()},
wa(a){var s,r,q,p,o,n,m,l,k=A.C(t.N,t.D),j=A.a7(a,0,null)
for(s=a.length,r=t.L,q=0;p=q+4,p<=s;){o=j.getUint32(q,!0)
if(o===0||p+o>s)break
n=p+o
m=A.a4(a,p,n)
l=B.d.lS(m,0)
if(l>=0){p=r.a(A.a4(m,0,l))
k.h(0,new A.eV(!1).dv(p,0,null,!0),A.a4(m,l+1,null))}q=B.a.F(n+4-1,4)*4}return k},
dj:function dj(a,b,c){this.c=a
this.a=b
this.b=c},
fI:function fI(a,b){this.a=a
this.b=b},
lr:function lr(a,b,c,d,e,f,g,h,i,j,k,l){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j
_.z=k
_.Q=l},
j5:function j5(a){this.a=a},
y9(a,b,c,d){var s,r,q,p=A.i([new A.cw(b,c,a)],t.F),o=a,n=c,m=b
for(;;){if(!(m>1||n>1))break
s=Math.max(1,B.a.k(m,1))
r=Math.max(1,B.a.k(n,1))
q=A.wj(o,m,n,s,r,d)
B.b.t(p,new A.cw(s,r,q))
o=q
n=r
m=s}return p},
wj(b3,b4,b5,b6,b7,b8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=b6*b7*4,b2=new Uint8Array(b1)
for(s=b8.a,r=b4-1,q=b3.length,p=b5-1,o=0;o<b7;++o){n=Math.min(o*2,p)
for(m=n*b4,l=Math.min(n+1,p)*b4,k=o*b6,j=0;j<b6;++j){i=Math.min(j*2,r)
h=Math.min(i+1,r)
g=(m+i)*4
f=(m+h)*4
e=(l+i)*4
d=(l+h)*4
c=(k+j)*4
switch(s){case 0:for(b=0;b<3;++b){a=g+b
if(!(a>=0&&a<q))return A.a(b3,a)
a=A.nq(b3[a])
a0=f+b
if(!(a0>=0&&a0<q))return A.a(b3,a0)
a0=A.nq(b3[a0])
a1=e+b
if(!(a1>=0&&a1<q))return A.a(b3,a1)
a1=A.nq(b3[a1])
a2=d+b
if(!(a2>=0&&a2<q))return A.a(b3,a2)
a3=(a+a0+a1+A.nq(b3[a2]))*0.25
a2=c+b
a=B.a.M(B.c.aV((a3<=0.0031308?a3*12.92:1.055*Math.pow(a3,0.4166666666666667)-0.055)*255),0,255)
if(!(a2>=0&&a2<b1))return A.a(b2,a2)
b2[a2]=a}a=c+3
a0=g+3
if(!(a0>=0&&a0<q))return A.a(b3,a0)
a0=b3[a0]
a1=f+3
if(!(a1>=0&&a1<q))return A.a(b3,a1)
a1=b3[a1]
a2=e+3
if(!(a2>=0&&a2<q))return A.a(b3,a2)
a2=b3[a2]
a4=d+3
if(!(a4>=0&&a4<q))return A.a(b3,a4)
a4=B.a.F(a0+a1+a2+b3[a4]+2,4)
if(!(a>=0&&a<b1))return A.a(b2,a)
b2[a]=a4
break
case 1:for(b=0;b<4;++b){a=c+b
a0=g+b
if(!(a0>=0&&a0<q))return A.a(b3,a0)
a0=b3[a0]
a1=f+b
if(!(a1>=0&&a1<q))return A.a(b3,a1)
a1=b3[a1]
a2=e+b
if(!(a2>=0&&a2<q))return A.a(b3,a2)
a2=b3[a2]
a4=d+b
if(!(a4>=0&&a4<q))return A.a(b3,a4)
a4=B.a.F(a0+a1+a2+b3[a4]+2,4)
if(!(a>=0&&a<b1))return A.a(b2,a)
b2[a]=a4}break
case 2:for(a=[g,f,e,d],a5=0,a6=0,a7=0,a8=0;a8<4;++a8){a9=a[a8]
if(!(a9>=0&&a9<q))return A.a(b3,a9)
a5+=b3[a9]/127.5-1
a0=a9+1
if(!(a0<q))return A.a(b3,a0)
a6+=b3[a0]/127.5-1
a0=a9+2
if(!(a0<q))return A.a(b3,a0)
a7+=b3[a0]/127.5-1}b0=Math.sqrt(a5*a5+a6*a6+a7*a7)
if(b0>0.000001){a5/=b0
a6/=b0
a7/=b0}else{a5=0
a6=0
a7=1}a=B.a.M(B.c.aV((a5+1)*127.5),0,255)
if(!(c>=0&&c<b1))return A.a(b2,c)
b2[c]=a
a=c+1
a0=B.a.M(B.c.aV((a6+1)*127.5),0,255)
if(!(a<b1))return A.a(b2,a)
b2[a]=a0
a0=c+2
a=B.a.M(B.c.aV((a7+1)*127.5),0,255)
if(!(a0<b1))return A.a(b2,a0)
b2[a0]=a
a=c+3
if(!(a<b1))return A.a(b2,a)
b2[a]=255
break}}}return b2},
nq(a){var s=a/255
return s<=0.04045?s/12.92:Math.pow((s+0.055)/1.055,2.4)},
cf:function cf(a,b){this.a=a
this.b=b},
cw:function cw(a,b,c){this.a=a
this.b=b
this.c=c},
yp(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=a.length,e=new A.eN(A.i([],t.a))
if(f===0)return e.cn()
s=new Int32Array(65536)
B.m.a_(s,0,65536,-1)
r=new Int32Array(f)
for(q=0,p=0;q<f;){o=0
n=0
if(q+4<=f){m=A.r8(a,q)
if(!(m<65536))return A.a(s,m)
l=s[m]
if(!(q>=0&&q<f))return A.a(r,q)
r[q]=l
if(!(m<65536))return A.a(s,m)
s[m]=q
k=0
for(;;){if(!(l>=0&&k<32))break
j=A.wZ(a,l,q,f)
if(j>o){n=q-l
if(q+j>=f){o=j
break}o=j}if(!(l>=0&&l<f))return A.a(r,l)
l=r[l];++k}}if(o>=4){A.nu(e,q-p)
if(q>p)e.t(0,A.a4(a,p,q))
A.nu(e,o-4)
A.nu(e,n)
i=q+o
for(h=q+1;h<i;++h)if(h+4<=f){m=A.r8(a,h)
if(!(m<65536))return A.a(s,m)
g=s[m]
if(!(h>=0&&h<f))return A.a(r,h)
r[h]=g
if(!(m<65536))return A.a(s,m)
s[m]=h}p=i
q=p}else ++q}A.wk(e,a,p,f)
return e.cn()},
yq(a,b){var s,r,q,p,o,n,m,l,k,j,i={},h=new Uint8Array(b)
i.a=0
s=new A.nZ(i,a)
for(r=a.length,q=0;q<b;){p=s.$0()
for(o=0;o<p;++o,q=n){n=q+1
m=i.a++
if(!(m<r))return A.a(a,m)
m=a[m]
if(!(q>=0&&q<b))return A.a(h,q)
h[q]=m}if(q>=b)break
m=s.$0()
if(typeof m!=="number")return m.aj()
l=m+4
k=q-s.$0()
if(k<0)throw A.d(B.et)
for(o=0;o<l;++o,k=j,q=n){n=q+1
j=k+1
if(!(k<b))return A.a(h,k)
m=h[k]
if(!(q>=0&&q<b))return A.a(h,q)
h[q]=m}}return h},
wk(a,b,c,d){A.nu(a,d-c)
if(d>c)a.t(0,A.a4(b,c,d))},
nu(a,b){var s
for(s=b;s>=128;){a.cV(s&127|128)
s=B.a.k(s,7)}a.cV(s)},
r8(a,b){var s,r,q,p,o,n=a.length
if(!(b<n))return A.a(a,b)
s=a[b]
r=b+1
if(!(r<n))return A.a(a,r)
r=a[r]
q=b+2
if(!(q<n))return A.a(a,q)
q=a[q]
p=b+3
if(!(p<n))return A.a(a,p)
o=((s*131+r)*131+q)*131+a[p]
return(o^o>>>13)&65535},
wZ(a,b,c,d){var s,r,q=a.length,p=0
for(;;){s=c+p
if(s<d){r=b+p
if(!(r>=0&&r<q))return A.a(a,r)
r=a[r]
if(!(s<q))return A.a(a,s)
s=r===a[s]}else s=!1
if(!s)break;++p}return p},
nZ:function nZ(a,b){this.a=a
this.b=b},
zA(a,b){var s,r,q,p,o=new Uint8Array(b)
for(s=a.length,r=0,q=0;q<s;){p=A.xm(a,q,o,r)
q=p.a
r=p.b}if(r!==b)throw A.d(A.M("Zstandard: expected "+b+" bytes, produced "+r,null,null))
return o},
rm(a,b){var s,r,q,p,o=a.length
if(b+4>o)throw A.d(B.eq)
if(!(b<o))return A.a(a,b)
s=a[b]
r=b+1
if(!(r<o))return A.a(a,r)
r=a[r]
q=b+2
if(!(q<o))return A.a(a,q)
q=a[q]
p=b+3
if(!(p<o))return A.a(a,p)
return s+r*256+q*65536+a[p]*16777216},
xm(a2,a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=A.rm(a2,a3)
a3+=4
if(a1>=407710288&&a1<=407710303)return new A.eS(a3+4+A.rm(a2,a3),a5)
if(a1!==4247762216)throw A.d(B.eG)
s=a2.length
if(a3>=s)throw A.d(B.eK)
r=a3+1
q=a2[a3]
p=q>>>6
o=q>>>5&1
n=q&3
if((q>>>3&3)!==0)throw A.d(B.eQ)
a3=o===0?r+1:r
if(n!==0){m=n===3?4:n
for(l=0,k=0;k<m;++k){j=a3+k
if(!(j<s))return A.a(a2,j)
l+=a2[j]*J.e($.dW(),8*k)}a3+=m
if(l!==0)throw A.d(B.eY)}A:{if(0===p){j=o===1?1:0
break A}if(1===p){j=2
break A}if(2===p){j=4
break A}j=8
break A}if(j>0){for(i=0,k=0;k<j;++k){h=a3+k
if(!(h<s))return A.a(a2,h)
g=a2[h]
if(k<7)h=k===6&&g>31
else h=!0
if(h){if(g!==0)throw A.d(B.eE)}else i+=g*J.e($.dW(),8*k)}if(j===2)i+=256
a3+=j}else i=-1
f=new A.mz(a4,a5,A.i([1,4,8],t.t))
for(j=a4.length,e=!1;!e;){h=a3+3
if(h>s)throw A.d(B.e8)
if(!(a3>=0&&a3<s))return A.a(a2,a3)
d=a2[a3]
c=a3+1
if(!(c<s))return A.a(a2,c)
c=a2[c]
b=a3+2
if(!(b<s))return A.a(a2,b)
a=d+c*256+a2[b]*65536
e=(a&1)===1
a0=a>>>3
switch(a>>>1&3){case 0:a3=h+a0
if(a3>s)throw A.d(B.ek)
f.e3(a2,h,a0)
break
case 1:if(h>=s)throw A.d(B.eb)
if(!(h>=0))return A.a(a2,h)
d=a2[h]
c=f.b
b=c+a0
if(b>j)A.D(B.aU)
B.d.a_(a4,c,b,d)
f.b+=a0
a3=h+1
break
case 2:a3=h+a0
if(a3>s)throw A.d(B.dS)
A.w7(a2,h,a0,f)
break
default:throw A.d(B.dX)}}if((q>>>2&1)===1)a3+=4
if(i>=0&&f.b-a5!==i)throw A.d(B.ef)
return new A.eS(a3,f.b)},
oT(a,b,c){var s,r,q=new A.mr(a,b)
if(c<=b)A.D(B.eV)
s=c-1
if(!(s>=0&&s<a.length))return A.a(a,s)
r=a[s]
if(r===0)A.D(B.dZ)
q.c=(s-b)*8+B.a.gcg(r)-1
return q},
rh(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=a.ar(4)+5
if(e>b)throw A.d(B.eF)
s=B.a.L(1,e)
r=A.S(c+1,0,!1,t.p)
q=s+1
p=e+1
o=s
n=0
m=!1
for(;;){if(!(q>1&&n<=c))break
A:{if(m){l=a.d6(2)
a.d+=2
n+=l
for(k=l;k===3;k=l){l=a.d6(2)
a.d+=2
n+=l}m=!1
break A}j=2*o-1-q
i=p-1
h=a.d6(i)
if(h<j){a.d+=i
g=h}else{l=a.d6(p)
a.d+=p
g=l>=o?l-j:l}f=g-1
if(n>c)throw A.d(B.eD)
B.b.h(r,n,f)
q-=f<0?1:f;++n
m=f===0
i=q>1
for(;;){if(!(q<o&&i))break;--p
o=o>>>1}}}if(q!==1)throw A.d(B.dR)
a.d=(a.d+7&4294967288)>>>0
return A.mV(r,e)},
mV(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g=B.a.L(1,b),f=new Uint8Array(g),e=new Uint8Array(g),d=new Uint16Array(g),c=g-1
for(s=a.length,r=c,q=0;q<s;++q)if(a[q]===-1){p=r-1
if(!(r>=0&&r<g))return A.a(f,r)
f[r]=q
r=p}o=(g>>>1)+(g>>>3)+3
for(n=0,q=0;q<s;++q)for(m=0;m<a[q];++m){if(!(n>=0&&n<g))return A.a(f,n)
f[n]=q
do n=(n+o&c)>>>0
while(n>r)}if(n!==0)throw A.d(B.ee)
l=A.S(s,0,!1,t.p)
for(q=0;q<s;++q){k=a[q]
B.b.h(l,q,k===-1?1:k)}for(j=0;j<g;++j){q=f[j]
if(!(q<s))return A.a(l,q)
i=l[q]
B.b.h(l,q,i+1)
h=b-(B.a.gcg(i)-1)
if(!(j<g))return A.a(e,j)
e[j]=h
k=B.a.L(i,h)
if(!(j<g))return A.a(d,j)
d[j]=k-g}return new A.k3(b,f,e,d)},
xn(b2,b3,b4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1
if(b3>=b4)throw A.d(B.eH)
s=b2.length
if(!(b3<s))return A.a(b2,b3)
r=b2[b3]
q=A.i([],t.t)
if(r>=128){p=r-127
o=B.a.k(p+1,1)
n=b3+1
if(n+o>b4)throw A.d(B.bz)
for(m=0;m<p;++m){l=n+(m>>>1)
if(!(l<s))return A.a(b2,l)
k=b2[l]
B.b.t(q,(m&1)===0?k>>>4:k&15)}j=1+o}else{s=b3+1
n=s+r
if(n>b4)throw A.d(B.bz)
i=new A.k2(b2,s,n)
h=A.rh(i,6,255)
g=A.oT(b2,s+B.a.k(i.d+7,3),n)
s=h.a
f=g.ar(s)
e=g.ar(s)
for(s=h.d,n=s.length,l=h.c,d=l.length,c=h.b,b=c.length;;){if(!(f>=0&&f<b))return A.a(c,f)
B.b.t(q,c[f])
if(q.length>255)throw A.d(B.bB)
if(!(f<n))return A.a(s,f)
a=s[f]
if(!(f<d))return A.a(l,f)
f=a+g.ar(l[f])
if(g.c<0){if(!(e>=0&&e<b))return A.a(c,e)
B.b.t(q,c[e])
break}if(!(e>=0&&e<b))return A.a(c,e)
B.b.t(q,c[e])
if(q.length>255)throw A.d(B.bB)
if(!(e<n))return A.a(s,e)
a=s[e]
if(!(e<d))return A.a(l,e)
e=a+g.ar(l[e])
if(g.c<0){if(!(f>=0&&f<b))return A.a(c,f)
B.b.t(q,c[f])
break}}j=1+r}for(s=q.length,a0=0,a1=0;a1<q.length;q.length===s||(0,A.I)(q),++a1){a2=q[a1]
if(a2>0)a0+=J.e($.dW(),a2-1)}if(a0===0)throw A.d(B.e3)
a3=B.a.gcg(a0)
a4=J.e($.dW(),a3)-a0
if((a4&a4-1)>>>0!==0)throw A.d(B.eM)
B.b.t(q,B.a.gcg(a4))
if(a3>11)throw A.d(B.eJ)
a5=B.a.L(1,a3)
a6=new Uint8Array(a5)
a7=new Uint8Array(a5)
for(s=q.length,n=a3+1,a8=0,a2=1;a2<=a3;++a2)for(l=a2-1,a9=n-a2,b0=0;b0<s;++b0){if(q[b0]!==a2)continue
b1=B.a.L(1,l)
for(m=0;m<b1;++m){if(!(a8>=0&&a8<a5))return A.a(a6,a8)
a6[a8]=b0
if(!(a8<a5))return A.a(a7,a8)
a7[a8]=a9;++a8}}if(a8!==a5)throw A.d(B.en)
return new A.hL(j,new A.mB(a3,a6,a7))},
r9(a,b,c,d,e,f,g){var s,r,q,p,o,n,m,l,k,j,i=A.oT(b,c,d)
for(s=a.b,r=s.length,q=a.a,p=a.c,o=p.length,n=0;n<g;++n){m=i.ar(q)
l=i.c
if(l+q<0)throw A.d(B.eI)
k=f+n
if(!(m>=0&&m<r))return A.a(s,m)
j=s[m]
e.$flags&2&&A.b(e)
if(!(k<e.length))return A.a(e,k)
e[k]=j
if(!(m<o))return A.a(p,m)
i.c=l+(q-p[m])}if(i.c!==0)throw A.d(B.f0)},
w7(f2,f3,f4,f5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,f0=f3+f4,f1=f2.length
if(!(f3<f1))return A.a(f2,f3)
s=f2[f3]
r=s&3
q=s>>>2&3
p=r===0
if(p||r===1){A:{if(0===q||2===q){o=s>>>3
n=f3+1
break A}if(1===q){m=f3+1
if(!(m<f1))return A.a(f2,m)
o=(s>>>4)+f2[m]*16
n=f3+2
break A}m=f3+1
if(!(m<f1))return A.a(f2,m)
m=f2[m]
l=f3+2
if(!(l<f1))return A.a(f2,l)
o=(s>>>4)+m*16+f2[l]*4096
n=f3+3}if(p){k=n+o
if(k>f0)throw A.d(B.f1)
j=A.a4(f2,n,k)
n=k}else{if(n>=f0)throw A.d(B.ev)
j=new Uint8Array(o)
if(!(n<f1))return A.a(f2,n)
B.d.a_(j,0,o,f2[n]);++n}}else{B:{i=4
if(0===q||1===q){i=q===0?1:4
p=f3+1
if(!(p<f1))return A.a(f2,p)
p=f2[p]
o=(s>>>4)+(p&63)*16
m=f3+2
if(!(m<f1))return A.a(f2,m)
h=(p>>>6)+f2[m]*4
n=f3+3
break B}if(2===q){p=f3+1
if(!(p<f1))return A.a(f2,p)
p=f2[p]
m=f3+2
if(!(m<f1))return A.a(f2,m)
m=f2[m]
o=(s>>>4)+p*16+(m&3)*4096
p=f3+3
if(!(p<f1))return A.a(f2,p)
h=(m>>>2)+f2[p]*64
n=f3+4
break B}p=f3+1
if(!(p<f1))return A.a(f2,p)
p=f2[p]
m=f3+2
if(!(m<f1))return A.a(f2,m)
m=f2[m]
o=(s>>>4)+p*16+(m&63)*4096
p=f3+3
if(!(p<f1))return A.a(f2,p)
p=f2[p]
l=f3+4
if(!(l<f1))return A.a(f2,l)
h=(m>>>6)+p*4+f2[l]*1024
n=f3+5}g=n+h
if(g>f0)throw A.d(B.eX)
if(r===2){f=A.xn(f2,n,g)
e=f5.c=f.b
n+=f.a}else{d=f5.c
if(d==null)throw A.d(B.ea)
e=d}j=new Uint8Array(o)
if(i===1)A.r9(e,f2,n,g,j,0,o)
else{p=n+6
if(p>g)throw A.d(B.f4)
if(!(n<f1))return A.a(f2,n)
m=f2[n]
l=n+1
if(!(l<f1))return A.a(f2,l)
c=m+f2[l]*256
l=n+2
if(!(l<f1))return A.a(f2,l)
l=f2[l]
m=n+3
if(!(m<f1))return A.a(f2,m)
b=l+f2[m]*256
m=n+4
if(!(m<f1))return A.a(f2,m)
m=f2[m]
l=n+5
if(!(l<f1))return A.a(f2,l)
a=m+f2[l]*256
a0=g-p-c-b-a
if(a0<0)throw A.d(B.e5)
a1=o+3>>>2
m=p+c
l=m+b
a2=[p,m,l,l+a]
a3=[c,b,a,a0]
for(a4=o-3*a1,a5=0;a5<4;++a5){a6=a5<3?a1:a4
if(a6<0)throw A.d(B.er)
p=a2[a5]
A.r9(e,f2,p,p+a3[a5],j,a5*a1,a6)}}n=g}if(n>=f0)throw A.d(B.eS)
if(!(n<f1))return A.a(f2,n)
a7=f2[n]
if(a7<128)++n
else{p=n+1
k=n+2
if(a7<255){if(!(p<f1))return A.a(f2,p)
a7=(a7-128)*256+f2[p]
n=k}else{if(!(p<f1))return A.a(f2,p)
p=f2[p]
if(!(k<f1))return A.a(f2,k)
a7=p+f2[k]*256+32512
n+=3}}if(a7===0){f5.e3(j,0,j.length)
return}k=n+1
if(!(n<f1))return A.a(f2,n)
a8=f2[n]
if((a8&3)!==0)throw A.d(B.f6)
a9=new A.k2(f2,k,f0)
f5.d=A.p8(a8>>>6&3,a9,f2,$.t6(),f5.d,9,35)
f5.e=A.p8(a8>>>4&3,a9,f2,$.t8(),f5.e,8,31)
b0=f5.f=A.p8(a8>>>2&3,a9,f2,$.t7(),f5.f,9,52)
f1=B.a.k(a9.d+7,3)
p=f5.d
p.toString
m=f5.e
m.toString
b1=A.oT(f2,k+f1,f0)
b2=b1.ar(p.a)
b3=b1.ar(m.a)
b4=b1.ar(b0.a)
if(b1.c<0)throw A.d(B.ew)
b5=f5.r
for(b6=f5.a,f1=b6.length,l=j.length,b7=p.b,b8=b7.length,b9=m.b,c0=b9.length,c1=b0.b,c2=c1.length,c3=p.d,c4=c3.length,p=p.c,c5=p.length,c6=b0.d,c7=c6.length,c8=b0.c,c9=c8.length,d0=m.d,d1=d0.length,m=m.c,d2=m.length,d3=b6.$flags|0,d4=0,d5=0;d5<a7;d4=e5){if(!(b3>=0&&b3<c0))return A.a(b9,b3)
d6=b9[b3]
d7=J.e($.dW(),d6)+b1.ar(d6)
if(!(b4>=0&&b4<c2))return A.a(c1,b4)
d8=c1[b4]
if(d8<32)d9=d8+3
else{e0=d8-32
if(!(e0<21))return A.a(B.cm,e0)
d9=B.cm[e0]+b1.ar(B.l7[e0])}if(!(b2>=0&&b2<b8))return A.a(b7,b2)
e1=b7[b2]
if(e1<16)e2=e1
else{e0=e1-16
if(!(e0<20))return A.a(B.co,e0)
e2=B.co[e0]+b1.ar(B.hb[e0])}if(b1.c<0)throw A.d(B.bC)
if(d7>3){e3=d7-3
b5[2]=b5[1]
b5[1]=b5[0]
B.b.h(b5,0,e3)}else{e4=e2===0?d7:d7-1
if(e4===0)e3=b5[0]
else{if(e4===3)e3=b5[0]-1
else{if(!(e4>=0&&e4<3))return A.a(b5,e4)
e3=b5[e4]}if(e3===0)throw A.d(B.ey)
if(e4>=2)b5[2]=b5[1]
b5[1]=b5[0]
B.b.h(b5,0,e3)}}e5=d4+e2
if(e5>l)throw A.d(B.dU)
f5.e3(j,d4,e2)
e0=f5.b
if(e3>e0)throw A.d(B.eO)
if(e0+d9>f1)throw A.d(B.aU)
e6=e0-e3
for(a5=0;a5<d9;++a5,e0=e7,e6=e8){e7=e0+1
f5.b=e7
e8=e6+1
if(!(e6<f1))return A.a(b6,e6)
e9=b6[e6]
d3&2&&A.b(b6)
if(!(e0>=0&&e0<f1))return A.a(b6,e0)
b6[e0]=e9}++d5
if(d5<a7){if(!(b2<c4))return A.a(c3,b2)
e0=c3[b2]
if(!(b2<c5))return A.a(p,b2)
b2=e0+b1.ar(p[b2])
if(!(b4<c7))return A.a(c6,b4)
e0=c6[b4]
if(!(b4<c9))return A.a(c8,b4)
b4=e0+b1.ar(c8[b4])
if(!(b3<d1))return A.a(d0,b3)
e0=d0[b3]
if(!(b3<d2))return A.a(m,b3)
b3=e0+b1.ar(m[b3])
if(b1.c<0)throw A.d(B.bC)}}f5.e3(j,d4,l-d4)},
p8(a,b,c,d,e,f,g){var s,r,q
switch(a){case 0:return d
case 1:s=b.d
if((s&7)!==0)throw A.d(B.ej)
r=b.b+B.a.k(s+7,3)
if(!(r<c.length))return A.a(c,r)
q=c[r]
b.d=s+8
if(q>g)throw A.d(B.f3)
s=new Uint8Array(A.A(A.i([q],t.t)))
r=new Uint8Array(1)
return new A.k3(0,s,r,new Uint16Array(1))
case 2:return A.rh(b,f,g)
default:if(e==null)throw A.d(B.e2)
return e}},
nn:function nn(){},
mz:function mz(a,b,c){var _=this
_.a=a
_.b=b
_.f=_.e=_.d=_.c=null
_.r=c},
k2:function k2(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.d=0},
mr:function mr(a,b){this.a=a
this.b=b
this.c=0},
k3:function k3(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
mB:function mB(a,b,c){this.a=a
this.b=b
this.c=c},
kE:function kE(a,b){this.a=a
this.b=b},
a_:function a_(a){this.a=-1
this.b=a},
bB:function bB(a,b){this.a=a
this.b=b},
f2:function f2(a){this.a=a},
f3:function f3(a){this.a=a},
f4:function f4(a){this.a=a},
f5:function f5(a){this.a=a},
f6:function f6(a){this.a=a},
f7:function f7(a){this.a=a},
f8:function f8(a,b){this.a=a
this.b=b},
f9:function f9(a){this.a=a},
fa:function fa(a,b){this.a=a
this.b=b},
fb:function fb(a){this.a=a},
fc:function fc(a,b){this.a=a
this.b=b},
tt(a,b,c,d){var s=new A.cT(new Uint8Array(4))
s.ix(a,b,c,d)
return s},
c0:function c0(a){this.a=a},
ib:function ib(a){this.a=a},
cT:function cT(a){this.a=a},
kj(a,b,c){var s
if(b===c)return a
switch(b.a){case 0:if(a===0)s=0
else{s=B.cT.i(0,c)
s.toString}return s
case 1:switch(c.a){case 0:return a===0?0:1
case 1:return a
case 2:return a*5
case 3:return a*75
case 4:return a*21845
case 5:return a*1431655765
case 6:return a*42
case 7:return a*10922
case 8:return a*715827882
case 9:case 10:case 11:return a/3}break
case 2:switch(c.a){case 0:return a===0?0:1
case 1:return B.a.k(A.t(a),1)
case 2:return a
case 3:return a*17
case 4:return a*4369
case 5:return a*286331153
case 6:return a*8
case 7:return a*2184
case 8:return a*143165576
case 9:case 10:case 11:return a/3}break
case 3:switch(c.a){case 0:return a===0?0:1
case 1:return B.a.k(A.t(a),6)
case 2:return B.a.k(A.t(a),4)
case 3:return a
case 4:return a*257
case 5:return a*16843009
case 6:return B.a.k(A.t(a),1)
case 7:return a*128
case 8:return a*8421504
case 9:case 10:case 11:return a/255}break
case 4:switch(c.a){case 0:return a===0?0:1
case 1:return B.a.k(A.t(a),14)
case 2:return B.a.k(A.t(a),12)
case 3:return B.a.k(A.t(a),8)
case 4:return a
case 5:return A.t(a)<<8>>>0
case 6:return B.a.k(A.t(a),9)
case 7:return B.a.k(A.t(a),1)
case 8:return a*524296
case 9:case 10:case 11:return a/65535}break
case 5:switch(c.a){case 0:return a===0?0:1
case 1:return B.a.k(A.t(a),30)
case 2:return B.a.k(A.t(a),28)
case 3:return B.a.k(A.t(a),24)
case 4:return B.a.k(A.t(a),16)
case 5:return a
case 6:return B.a.k(A.t(a),25)
case 7:return B.a.k(A.t(a),17)
case 8:return B.a.k(A.t(a),1)
case 9:case 10:case 11:return a/4294967295}break
case 6:switch(c.a){case 0:return a===0?0:1
case 1:return a<=0?0:B.a.k(A.t(a),5)
case 2:return a<=0?0:B.a.k(A.t(a),3)
case 3:return a<=0?0:A.t(a)<<1>>>0
case 4:return a<=0?0:A.t(a)*516
case 5:return a<=0?0:A.t(a)*33818640
case 6:return a
case 7:return a*258
case 8:return a*16909320
case 9:case 10:case 11:return a/127}break
case 7:switch(c.a){case 0:return a===0?0:1
case 1:return a<=0?0:B.a.k(A.t(a),15)
case 2:return a<=0?0:B.a.k(A.t(a),11)
case 3:return a<=0?0:B.a.k(A.t(a),7)
case 4:return a<=0?0:A.t(a)<<1>>>0
case 5:return a<=0?0:A.t(a)*131076
case 6:return B.a.k(A.t(a),8)
case 7:return a
case 8:return A.t(a)*65538
case 9:case 10:case 11:return a/32767}break
case 8:switch(c.a){case 0:return a===0?0:1
case 1:return a<=0?0:B.a.k(A.t(a),29)
case 2:return a<=0?0:B.a.k(A.t(a),27)
case 3:return a<=0?0:B.a.k(A.t(a),23)
case 4:return a<=0?0:B.a.k(A.t(a),16)
case 5:return a<=0?0:A.t(a)<<1>>>0
case 6:return B.a.k(A.t(a),24)
case 7:return B.a.k(A.t(a),16)
case 8:return a
case 9:case 10:case 11:return a/2147483647}break
case 9:case 10:case 11:switch(c.a){case 0:return a===0?0:1
case 1:return B.c.j(B.c.M(a,0,1)*3)
case 2:return B.c.j(B.c.M(a,0,1)*15)
case 3:return B.c.j(B.c.M(a,0,1)*255)
case 4:return B.c.j(B.c.M(a,0,1)*65535)
case 5:return B.c.j(B.c.M(a,0,1)*4294967295)
case 6:return B.c.j(a<0?B.c.M(a,-1,1)*128:B.c.M(a,-1,1)*127)
case 7:return B.c.j(a<0?B.c.M(a,-1,1)*32768:B.c.M(a,-1,1)*32767)
case 8:return B.c.j(a<0?B.c.M(a,-1,1)*2147483648:B.c.M(a,-1,1)*2147483647)
case 9:case 10:case 11:return a}break}},
aW:function aW(a,b){this.a=a
this.b=b},
i4:function i4(a,b){this.a=a
this.b=b},
kM(a){var s,r=new A.cn(A.C(t.N,t.P))
r.iE(a)
s=a.b
if(s!=null)r.b=new Uint8Array(A.A(s))
return r},
oc(a){var s=new A.cn(A.C(t.N,t.P))
s.ar(a)
return s},
cn:function cn(a){this.b=null
this.a=a},
k1:function k1(a,b){this.a=a
this.b=b},
j(a,b,c){return new A.ir(a,b)},
ir:function ir(a,b){this.a=a
this.b=b},
c5:function c5(a){this.a=a},
ld:function ld(a){this.a=a},
pT(a){var s=new A.bS(A.C(t.p,t.r),new A.c5(A.C(t.N,t.P)))
s.lr(a)
return s},
bS:function bS(a,b){this.a=a
this.b=b},
le:function le(a){this.a=a},
lf:function lf(a){this.a=a},
q_(a,b){var s=new A.dg(new Uint16Array(b))
s.iJ(a,b)
return s},
tS(a){var s=new Uint32Array(1)
s[0]=a
return new A.cq(s)},
pV(a,b){var s=new A.cq(new Uint32Array(b))
s.iG(a,b)
return s},
pW(a,b){var s,r=J.dh(b,t.k)
for(s=0;s<b;++s)r[s]=new A.eA(a.m(),a.m())
return new A.dc(r)},
pZ(a,b){var s=new A.df(new Int16Array(b))
s.iI(a,b)
return s},
pX(a,b){var s=new A.dd(new Int32Array(b))
s.iH(a,b)
return s},
pY(a,b){var s,r,q,p,o=J.dh(b,t.k)
for(s=0;s<b;++s){r=a.m()
q=$.W()
q.$flags&2&&A.b(q)
q[0]=r
r=$.ao()
if(0>=r.length)return A.a(r,0)
p=r[0]
q[0]=a.m()
o[s]=new A.eA(p,r[0])}return new A.de(o)},
q0(a,b){var s=new A.eb(new Float32Array(b))
s.iK(a,b)
return s},
pU(a,b){var s=new A.e9(new Float64Array(b))
s.iF(a,b)
return s},
aF:function aF(a,b){this.a=a
this.b=b},
al:function al(){},
c4:function c4(a){this.a=a},
db:function db(a){this.a=a},
dg:function dg(a){this.a=a},
cq:function cq(a){this.a=a},
dc:function dc(a){this.a=a},
cr:function cr(a){this.a=a},
df:function df(a){this.a=a},
dd:function dd(a){this.a=a},
de:function de(a){this.a=a},
eb:function eb(a){this.a=a},
e9:function e9(a){this.a=a},
ec:function ec(a){this.a=a},
ea:function ea(a){this.a=a},
pC(a){var s,r,q=new A.kB()
if(!A.pD(a))A.D(A.r("Not a bitmap file."))
a.d+=2
s=a.m()
r=$.W()
r.$flags&2&&A.b(r)
r[0]=s
s=$.ao()
if(0>=s.length)return A.a(s,0)
a.d+=4
r[0]=a.m()
q.b=s[0]
return q},
pD(a){if(a.c-a.d<2)return!1
return A.u(a,null,0).p()===19778},
tl(a,b){var s,r,q,p,o=b==null?A.pC(a):b,n=a.d,m=a.m(),l=a.m(),k=$.W()
k.$flags&2&&A.b(k)
k[0]=l
l=$.ao()
if(0>=l.length)return A.a(l,0)
s=l[0]
k[0]=a.m()
l=l[0]
r=a.p()
q=a.p()
p=a.m()
if(p>=14)A.D(A.r("Unsupported BMP compression type: "+p))
if(!(p<14))return A.a(B.aE,p)
p=B.aE[p]
a.m()
k[0]=a.m()
k[0]=a.m()
k=a.m()
a.m()
n=new A.bZ(o,s,l,m,r,q,p,k,n)
n.fe(a,b)
return n},
aE:function aE(a,b){this.a=a
this.b=b},
kB:function kB(){this.b=$},
bZ:function bZ(a,b,c,d,e,f,g,h,i){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=h
_.ay=_.ax=_.at=_.as=$
_.ch=null
_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=$
_.fy=i},
i5:function i5(a){this.a=$
this.b=null
this.c=a},
kA:function kA(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
kH:function kH(a){this.a=$
this.b=null
this.c=a},
V:function V(){},
kF:function kF(){},
is:function is(){},
fA:function fA(a,b,c,d){var _=this
_.r=a
_.w=b
_.x=c
_.b=_.a=0
_.c=d},
e3:function e3(a,b){this.a=a
this.b=b},
cW:function cW(a,b){this.a=a
this.b=b},
it:function it(){var _=this
_.w=_.r=_.f=_.d=_.c=_.b=_.a=$},
pK(a,b,c,d){var s,r
switch(a.a){case 1:return new A.iO(c,b)
case 2:return new A.fB(c,d==null?1:d,b)
case 3:return new A.fB(c,d==null?16:d,b)
case 4:s=d==null?32:d
r=new A.iM(c,s,b)
r.iO(b,c,s)
return r
case 5:return new A.iN(c,d==null?16:d,b)
case 6:return new A.fA(c,d==null?32:d,!1,b)
case 7:return new A.fA(c,d==null?32:d,!0,b)
default:throw A.d(A.r("Invalid compression type: "+a.D(0)))}},
bD:function bD(a,b){this.a=a
this.b=b},
c1:function c1(){},
iK:function iK(){},
tA(a,b,c,d){var s,r,q,p,o,n,m,l
if(b===0){if(d!==0)throw A.d(A.r("Incomplete huffman data"))
return}s=a.d
r=a.m()
q=a.m()
a.d+=4
p=a.m()
o=!0
if(r<65537)o=q>=65537
if(o)throw A.d(A.r("Invalid huffman table size"))
a.d+=4
n=A.S(65537,0,!1,t.p)
m=J.aN(16384,t.ho)
for(l=0;l<16384;++l)m[l]=new A.iu()
A.tB(a,b-20,r,q,n)
if(p>8*(b-(a.d-s)))throw A.d(A.r("Error in header for Huffman-encoded data (invalid number of bits)."))
A.tx(n,r,q,m)
A.tz(n,m,a,p,q,d,c)},
tz(a,b,c,d,e,f,g){var s,r,q,p,o,n,m,l,k,j="Error in Huffman-encoded data (invalid code).",i=A.i([0,0],t.t),h=c.d+B.a.F(d+7,8)
for(s=b.length,r=0;c.d<h;){A.od(i,c)
while(q=i[1],q>=14){p=B.a.aP(i[0],q-14)&16383
if(!(p<s))return A.a(b,p)
o=b[p]
p=o.a
if(p!==0){B.b.h(i,1,q-p)
r=A.oe(o.b,e,i,c,g,r,f)}else{if(o.c==null)throw A.d(A.r(j))
for(n=0;n<o.b;++n){q=o.c
if(!(n<q.length))return A.a(q,n)
q=q[n]
if(!(q<65537))return A.a(a,q)
m=a[q]&63
for(;;){q=i[1]
if(!(q<m&&c.d<h))break
A.od(i,c)}if(q>=m){p=o.c
if(!(n<p.length))return A.a(p,n)
p=p[n]
if(!(p<65537))return A.a(a,p)
q-=m
if(a[p]>>>6===(B.a.aP(i[0],q)&B.a.N(1,m)-1)>>>0){B.b.h(i,1,q)
q=o.c
if(!(n<q.length))return A.a(q,n)
l=A.oe(q[n],e,i,c,g,r,f)
r=l
break}}}if(n===o.b)throw A.d(A.r(j))}}}k=8-d&7
B.b.h(i,0,B.a.k(i[0],k))
B.b.h(i,1,i[1]-k)
while(q=i[1],q>0){p=B.a.L(i[0],14-q)&16383
if(!(p<s))return A.a(b,p)
o=b[p]
p=o.a
if(p!==0){B.b.h(i,1,q-p)
r=A.oe(o.b,e,i,c,g,r,f)}else throw A.d(A.r(j))}if(r!==f)throw A.d(A.r("Error in Huffman-encoded data (decoded data are shorter than expected)."))},
oe(a,b,c,d,e,f,g){var s,r,q,p,o,n,m="Error in Huffman-encoded data (decoded data are longer than expected)."
if(a===b){if(c[1]<8)A.od(c,d)
B.b.h(c,1,c[1]-8)
s=B.a.aP(c[0],c[1])&255
if(f+s>g)throw A.d(A.r(m))
r=f-1
q=e.length
if(!(r>=0&&r<q))return A.a(e,r)
p=e[r]
for(r=e.$flags|0;o=s-1,s>0;s=o,f=n){n=f+1
r&2&&A.b(e)
if(!(f<q))return A.a(e,f)
e[f]=p}}else{if(f<g){e.toString
n=f+1
e.$flags&2&&A.b(e)
if(!(f<e.length))return A.a(e,f)
e[f]=a}else throw A.d(A.r(m))
f=n}return f},
tx(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i="Error in Huffman-encoded data (invalid code table entry)."
for(s=d.length,r=t.t,q=t.p;b<=c;++b){if(!(b<65537))return A.a(a,b)
p=a[b]
o=p>>>6
n=p&63
if(B.a.Z(o,n)!==0)throw A.d(A.r(i))
if(n>14){p=B.a.X(o,n-14)
if(!(p<s))return A.a(d,p)
m=d[p]
if(m.a!==0)throw A.d(A.r(i))
p=++m.b
l=m.c
if(l!=null){m.shW(A.S(p,0,!1,q))
for(k=0;k<m.b-1;++k){p=m.c
p.toString
if(!(k<l.length))return A.a(l,k)
B.b.h(p,k,l[k])}}else m.shW(A.i([0],r))
p=m.c
p.toString
B.b.h(p,m.b-1,b)}else if(n!==0){p=14-n
j=B.a.L(o,p)
if(!(j<s))return A.a(d,j)
for(k=B.a.L(1,p);k>0;--k,++j){if(!(j<s))return A.a(d,j)
m=d[j]
if(m.a!==0||m.c!=null)throw A.d(A.r(i))
m.a=n
m.b=b}}}},
tB(a,b,c,d,e){var s,r,q,p,o,n="Error in Huffman-encoded data (unexpected end of code table data).",m="Error in Huffman-encoded data (code table is longer than expected).",l=a.d,k=A.i([0,0],t.t)
for(s=d+1;c<=d;++c){if(a.d-l>b)throw A.d(A.r(n))
r=A.pL(6,k,a)
B.b.h(e,c,r)
if(r===63){if(a.d-l>b)throw A.d(A.r(n))
q=A.pL(8,k,a)+6
if(c+q>s)throw A.d(A.r(m))
for(;p=q-1,q!==0;q=p,c=o){o=c+1
B.b.h(e,c,0)}--c}else if(r>=59){q=r-59+2
if(c+q>s)throw A.d(A.r(m))
for(;p=q-1,q!==0;q=p,c=o){o=c+1
B.b.h(e,c,0)}--c}}A.ty(e)},
ty(a){var s,r,q,p,o,n=A.S(59,0,!1,t.p)
for(s=0;s<65537;++s){r=a[s]
if(!(r<59))return A.a(n,r)
B.b.h(n,r,n[r]+1)}for(q=0,s=58;s>0;--s,q=p){p=q+n[s]>>>1
B.b.h(n,s,q)}for(s=0;s<65537;++s){o=a[s]
if(o>0){if(!(o<59))return A.a(n,o)
r=n[o]
B.b.h(n,o,r+1)
B.b.h(a,s,(o|r<<6)>>>0)}}},
od(a,b){B.b.h(a,0,(a[0]<<8|b.K())>>>0)
B.b.h(a,1,a[1]+8>>>0)},
pL(a,b,c){var s
while(s=b[1],s<a){B.b.h(b,0,(b[0]<<8|J.e(c.a,c.d++))>>>0)
B.b.h(b,1,b[1]+8>>>0)}B.b.h(b,1,s-a)
return(B.a.aP(b[0],b[1])&B.a.N(1,a)-1)>>>0},
iu:function iu(){this.b=this.a=0
this.c=null},
tC(a){var s=A.B(a,!1,null,0)
if(s.m()!==20000630)return!1
if(s.K()!==2)return!1
if((s.bs()&4294967289)>>>0!==0)return!1
return!0},
iv:function iv(a){var _=this
_.b=_.a=0
_.c=a
_.d=null
_.e=$},
q2(a,b,c){var s=new A.iL(a,A.i([],t.a_),A.C(t.N,t.iW),B.by,b)
s.iB(a,b,c)
return s},
fk:function fk(){},
kO:function kO(a,b){this.a=a
this.b=b},
iL:function iL(a,b,c,d,e){var _=this
_.a=a
_.b=null
_.c=b
_.d=0
_.e=c
_.r=$
_.x=_.w=0
_.at=$
_.ax=d
_.ay=null
_.ch=$
_.CW=null
_.cx=0
_.cy=null
_.db=e
_.k1=_.id=_.go=_.fy=_.fx=_.fr=_.dy=_.dx=null
_.k2=$
_.k3=null},
iM:function iM(a,b,c){var _=this
_.r=null
_.w=a
_.x=b
_.y=$
_.z=null
_.b=_.a=0
_.c=c},
hJ:function hJ(){var _=this
_.f=_.e=_.d=_.c=_.b=_.a=$},
iN:function iN(a,b,c){var _=this
_.w=a
_.x=b
_.y=null
_.b=_.a=0
_.c=c},
iO:function iO(a,b){var _=this
_.r=null
_.w=a
_.b=_.a=0
_.c=b},
fB:function fB(a,b,c){var _=this
_.w=a
_.x=b
_.y=null
_.b=_.a=0
_.c=c},
kN:function kN(){this.a=null},
pP(a){var s=new Uint8Array(a*3)
return new A.fn(A.tJ(a),a,null,new A.bG(s,a,3))},
tI(a){return new A.fn(a.a,a.b,a.c,A.qk(a.d))},
tJ(a){var s
for(s=1;s<=8;++s)if(B.a.N(1,s)>=a)return s
return 0},
fn:function fn(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
fo:function fo(){},
iP:function iP(){var _=this
_.e=_.d=_.c=_.b=_.a=$
_.f=null
_.r=80
_.w=0
_.x=-1
_.y=$},
fp:function fp(a){var _=this
_.b=_.a=0
_.e=_.c=null
_.r=a},
kQ:function kQ(){var _=this
_.a=null
_.e=_.d=_.c=_.b=0
_.f=null
_.r=0
_.w=null
_.y=_.x=$
_.z=null
_.Q=0
_.as=null
_.ay=_.ax=_.at=0
_.ch=null
_.dy=_.dx=_.db=_.cy=_.cx=_.CW=0},
pS(a){var s,r,q,p
if(a.p()!==0)return null
s=a.p()
if(s>=3)return null
if(B.fC[s]===B.bK)return null
r=a.p()
q=J.dh(r,t.aw)
for(p=0;p<r;++p){J.e(a.a,a.d++)
J.e(a.a,a.d++)
J.e(a.a,a.d++);++a.d
a.p()
a.p()
q[p]=new A.iE(a.m(),a.m())}return new A.iD(r,q)},
e8:function e8(a,b){this.a=a
this.b=b},
iD:function iD(a,b){this.d=a
this.e=b},
iE:function iE(a,b){this.d=a
this.e=b},
iC:function iC(a,b,c,d,e,f,g,h,i){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.z=h
_.ay=_.ax=_.at=_.as=$
_.ch=null
_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=$
_.fy=i},
lb:function lb(){this.b=this.a=null},
ic:function ic(a,b,c){this.e=a
this.f=b
this.r=c},
cp:function cp(){},
da:function da(a){this.a=a},
fu:function fu(a){this.a=a},
yL(b3,b4,b5,b6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2
if($.p6==null){s=new Uint8Array(768)
for(r=0;r<256;++r){q=256+r
if(!(q<768))return A.a(s,q)
s[q]=r}for(r=256;r<512;++r){q=256+r
if(!(q<768))return A.a(s,q)
s[q]=255}$.p6=s}for(q=b6.$flags|0,r=0;r<64;++r){p=b4[r]
o=b3[r]
q&2&&A.b(b6)
if(!(r<64))return A.a(b6,r)
b6[r]=p*o}for(n=0,r=0;r<8;++r,n+=8){p=1+n
if(!(p<64))return A.a(b6,p)
o=b6[p]
m=!1
if(o===0){l=2+n
if(!(l<64))return A.a(b6,l)
if(b6[l]===0){l=3+n
if(!(l<64))return A.a(b6,l)
if(b6[l]===0){l=4+n
if(!(l<64))return A.a(b6,l)
if(b6[l]===0){l=5+n
if(!(l<64))return A.a(b6,l)
if(b6[l]===0){l=6+n
if(!(l<64))return A.a(b6,l)
if(b6[l]===0){m=7+n
if(!(m<64))return A.a(b6,m)
m=b6[m]===0}}}}}}if(m){if(!(n<64))return A.a(b6,n)
p=B.a.k(5793*b6[n]+512,10)
k=(p&2147483647)-((p&2147483648)>>>0)
q&2&&A.b(b6)
if(!(n<64))return A.a(b6,n)
b6[n]=k
p=n+1
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+2
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+3
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+4
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+5
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+6
if(!(p<64))return A.a(b6,p)
b6[p]=k
p=n+7
if(!(p<64))return A.a(b6,p)
b6[p]=k
continue}if(!(n<64))return A.a(b6,n)
m=B.a.k(5793*b6[n]+128,8)
j=(m&2147483647)-((m&2147483648)>>>0)
m=4+n
if(!(m<64))return A.a(b6,m)
l=B.a.k(5793*b6[m]+128,8)
i=(l&2147483647)-((l&2147483648)>>>0)
l=2+n
if(!(l<64))return A.a(b6,l)
h=b6[l]
g=6+n
if(!(g<64))return A.a(b6,g)
f=b6[g]
e=7+n
if(!(e<64))return A.a(b6,e)
d=b6[e]
c=B.a.k(2896*(o-d)+128,8)
b=(c&2147483647)-((c&2147483648)>>>0)
d=B.a.k(2896*(o+d)+128,8)
a=(d&2147483647)-((d&2147483648)>>>0)
d=3+n
if(!(d<64))return A.a(b6,d)
o=b6[d]<<4
a0=(o&2147483647)-((o&2147483648)>>>0)
o=5+n
if(!(o<64))return A.a(b6,o)
c=b6[o]<<4
a1=(c&2147483647)-((c&2147483648)>>>0)
c=B.a.k(j-i+1,1)
k=(c&2147483647)-((c&2147483648)>>>0)
c=B.a.k(j+i+1,1)
j=(c&2147483647)-((c&2147483648)>>>0)
c=B.a.k(h*3784+f*1567+128,8)
c=(c&2147483647)-((c&2147483648)>>>0)
a2=B.a.k(h*1567-f*3784+128,8)
h=(a2&2147483647)-((a2&2147483648)>>>0)
a2=B.a.k(b-a1+1,1)
a2=(a2&2147483647)-((a2&2147483648)>>>0)
a3=B.a.k(b+a1+1,1)
b=(a3&2147483647)-((a3&2147483648)>>>0)
a3=B.a.k(a+a0+1,1)
a3=(a3&2147483647)-((a3&2147483648)>>>0)
a4=B.a.k(a-a0+1,1)
a0=(a4&2147483647)-((a4&2147483648)>>>0)
a4=B.a.k(j-c+1,1)
a4=(a4&2147483647)-((a4&2147483648)>>>0)
c=B.a.k(j+c+1,1)
j=(c&2147483647)-((c&2147483648)>>>0)
c=B.a.k(k-h+1,1)
c=(c&2147483647)-((c&2147483648)>>>0)
a5=B.a.k(k+h+1,1)
i=(a5&2147483647)-((a5&2147483648)>>>0)
a5=B.a.k(b*2276+a3*3406+2048,12)
k=(a5&2147483647)-((a5&2147483648)>>>0)
a3=B.a.k(b*3406-a3*2276+2048,12)
b=(a3&2147483647)-((a3&2147483648)>>>0)
a3=B.a.k(a0*799+a2*4017+2048,12)
a3=(a3&2147483647)-((a3&2147483648)>>>0)
a2=B.a.k(a0*4017-a2*799+2048,12)
a0=(a2&2147483647)-((a2&2147483648)>>>0)
q&2&&A.b(b6)
if(!(n<64))return A.a(b6,n)
b6[n]=j+k
if(!(e<64))return A.a(b6,e)
b6[e]=j-k
if(!(p<64))return A.a(b6,p)
b6[p]=i+a3
if(!(g<64))return A.a(b6,g)
b6[g]=i-a3
if(!(l<64))return A.a(b6,l)
b6[l]=c+a0
if(!(o<64))return A.a(b6,o)
b6[o]=c-a0
if(!(d<64))return A.a(b6,d)
b6[d]=a4+b
if(!(m<64))return A.a(b6,m)
b6[m]=a4-b}for(r=0;r<8;++r){a6=8+r
a7=16+r
a8=24+r
a9=32+r
b0=40+r
b1=48+r
b2=56+r
p=b6[a6]
if(p===0&&b6[a7]===0&&b6[a8]===0&&b6[a9]===0&&b6[b0]===0&&b6[b1]===0&&b6[b2]===0){p=B.a.k(5793*b6[r]+8192,14)
k=(p&2147483647)-((p&2147483648)>>>0)
q&2&&A.b(b6)
if(!(r<64))return A.a(b6,r)
b6[r]=k
if(!(a6<64))return A.a(b6,a6)
b6[a6]=k
if(!(a7<64))return A.a(b6,a7)
b6[a7]=k
if(!(a8<64))return A.a(b6,a8)
b6[a8]=k
if(!(a9<64))return A.a(b6,a9)
b6[a9]=k
if(!(b0<64))return A.a(b6,b0)
b6[b0]=k
if(!(b1<64))return A.a(b6,b1)
b6[b1]=k
if(!(b2<64))return A.a(b6,b2)
b6[b2]=k
continue}o=B.a.k(5793*b6[r]+2048,12)
j=(o&2147483647)-((o&2147483648)>>>0)
o=B.a.k(5793*b6[a9]+2048,12)
i=(o&2147483647)-((o&2147483648)>>>0)
h=b6[a7]
f=b6[b1]
o=b6[b2]
m=B.a.k(2896*(p-o)+2048,12)
b=(m&2147483647)-((m&2147483648)>>>0)
o=B.a.k(2896*(p+o)+2048,12)
a=(o&2147483647)-((o&2147483648)>>>0)
a0=b6[a8]
a1=b6[b0]
o=B.a.k(j-i+1,1)
k=(o&2147483647)-((o&2147483648)>>>0)
o=B.a.k(j+i+1,1)
j=(o&2147483647)-((o&2147483648)>>>0)
o=B.a.k(h*3784+f*1567+2048,12)
p=(o&2147483647)-((o&2147483648)>>>0)
o=B.a.k(h*1567-f*3784+2048,12)
h=(o&2147483647)-((o&2147483648)>>>0)
o=B.a.k(b-a1+1,1)
o=(o&2147483647)-((o&2147483648)>>>0)
m=B.a.k(b+a1+1,1)
b=(m&2147483647)-((m&2147483648)>>>0)
m=B.a.k(a+a0+1,1)
m=(m&2147483647)-((m&2147483648)>>>0)
l=B.a.k(a-a0+1,1)
a0=(l&2147483647)-((l&2147483648)>>>0)
l=B.a.k(j-p+1,1)
l=(l&2147483647)-((l&2147483648)>>>0)
p=B.a.k(j+p+1,1)
j=(p&2147483647)-((p&2147483648)>>>0)
p=B.a.k(k-h+1,1)
p=(p&2147483647)-((p&2147483648)>>>0)
g=B.a.k(k+h+1,1)
i=(g&2147483647)-((g&2147483648)>>>0)
g=B.a.k(b*2276+m*3406+2048,12)
k=(g&2147483647)-((g&2147483648)>>>0)
m=B.a.k(b*3406-m*2276+2048,12)
b=(m&2147483647)-((m&2147483648)>>>0)
m=B.a.k(a0*799+o*4017+2048,12)
m=(m&2147483647)-((m&2147483648)>>>0)
o=B.a.k(a0*4017-o*799+2048,12)
a0=(o&2147483647)-((o&2147483648)>>>0)
q&2&&A.b(b6)
if(!(r<64))return A.a(b6,r)
b6[r]=j+k
if(!(b2<64))return A.a(b6,b2)
b6[b2]=j-k
b6[a6]=i+m
b6[b1]=i-m
b6[a7]=p+a0
b6[b0]=p-a0
b6[a8]=l+b
b6[a9]=l-b}for(q=$.p6,p=b5.$flags|0,r=0;r<64;++r){q.toString
o=B.a.k(b6[r]+8,4)
o=384+((o&2147483647)-((o&2147483648)>>>0))
if(!(o>=0&&o<768))return A.a(q,o)
o=q[o]
p&2&&A.b(b5)
if(!(r<64))return A.a(b5,r)
b5[r]=o}},
ya(e5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,e0,e1,e2=null,e3="ifd0",e4=e5.w
if(e4.i(0,e3).a.W(274)){s=e4.i(0,e3).geY()
s.toString
r=s}else r=0
s=e5.d
q=s.e
q.toString
s=s.d
s.toString
p=r>=5&&r<=8
if(p)o=s
else o=q
if(p)n=q
else n=s
m=A.a8(e2,e2,B.f,0,B.i,n,e2,0,3,e2,B.f,o,!1)
m.e=A.kM(e4)
m.glM().i(0,e3).seY(e2)
m.c=e5.r
l=s-1
k=q-1
switch(r){case 2:j=new A.nL(m,k)
break
case 3:j=new A.nM(m,k,l)
break
case 4:j=new A.nN(m,l)
break
case 5:j=new A.nO(m)
break
case 6:j=new A.nP(m,l)
break
case 7:j=new A.nQ(m,l,k)
break
case 8:j=new A.nR(m,k)
break
default:j=m.giq()
break}e4=e5.as
i=e4.length
switch(i){case 1:if(0>=i)return A.a(e4,0)
h=e4[0]
g=h.e
f=h.f
e=h.r
for(e4=g.length,d=0;d<s;++d){c=B.a.Z(d,e)
if(!(c<e4))return A.a(g,c)
b=g[c]
for(a=0;a<q;++a){a0=B.a.Z(a,f)
if(!(a0<b.length))return A.a(b,a0)
a1=b[a0]
j.$5(a,d,a1,a1,a1)}}break
case 3:a2=e5.c
a3=a2==null||a2.d===1
if(0>=i)return A.a(e4,0)
h=e4[0]
if(1>=i)return A.a(e4,1)
a4=e4[1]
if(2>=i)return A.a(e4,2)
a5=e4[2]
a6=h.e
a7=a4.e
a8=a5.e
f=h.f
e=h.r
a9=a4.f
b0=a4.r
b1=a5.f
b2=a5.r
for(e4=a6.length,i=a7.length,a2=a8.length,d=0;d<s;++d){c=B.a.Z(d,e)
b3=B.a.Z(d,b0)
b4=B.a.Z(d,b2)
if(!(c<e4))return A.a(a6,c)
b=a6[c]
if(!(b3<i))return A.a(a7,b3)
b5=a7[b3]
if(!(b4<a2))return A.a(a8,b4)
b6=a8[b4]
for(a=0;a<q;++a){a0=B.a.Z(a,f)
b7=B.a.Z(a,a9)
b8=B.a.Z(a,b1)
if(!(a0<b.length))return A.a(b,a0)
b9=b[a0]
if(!(b7<b5.length))return A.a(b5,b7)
c0=b5[b7]
if(!(b8<b6.length))return A.a(b6,b8)
c1=b6[b8]
if(a3){a1=b9<<8>>>0
c2=c0-128
c3=c1-128
c4=B.a.k(a1+359*c3,8)
b9=B.a.M((c4&2147483647)-((c4&2147483648)>>>0),0,255)
c4=B.a.k(a1-88*c2-183*c3,8)
c0=B.a.M((c4&2147483647)-((c4&2147483648)>>>0),0,255)
c4=B.a.k(a1+454*c2,8)
c1=B.a.M((c4&2147483647)-((c4&2147483648)>>>0),0,255)}j.$5(a,d,b9,c0,c1)}}break
case 4:a2=e5.c
if(a2==null)throw A.d(A.r("Unsupported color mode (4 components)"))
a2=a2.d===0
if(0>=i)return A.a(e4,0)
h=e4[0]
if(1>=i)return A.a(e4,1)
a4=e4[1]
if(2>=i)return A.a(e4,2)
a5=e4[2]
if(3>=i)return A.a(e4,3)
c5=e4[3]
a6=h.e
a7=a4.e
a8=a5.e
c6=c5.e
f=h.f
e=h.r
a9=a4.f
b0=a4.r
b1=a5.f
b2=a5.r
c7=c5.f
c8=c5.r
for(e4=a6.length,i=a7.length,c4=a8.length,c9=c6.length,d=0;d<s;++d){c=B.a.Z(d,e)
b3=B.a.Z(d,b0)
b4=B.a.Z(d,b2)
d0=B.a.Z(d,c8)
if(!(c<e4))return A.a(a6,c)
b=a6[c]
if(!(b3<i))return A.a(a7,b3)
b5=a7[b3]
if(!(b4<c4))return A.a(a8,b4)
b6=a8[b4]
if(!(d0<c9))return A.a(c6,d0)
d1=c6[d0]
for(a=0;a<q;++a){a0=B.a.Z(a,f)
b7=B.a.Z(a,a9)
b8=B.a.Z(a,b1)
d2=B.a.Z(a,c7)
if(a2){if(!(a0<b.length))return A.a(b,a0)
d3=b[a0]
if(!(b7<b5.length))return A.a(b5,b7)
d4=b5[b7]
if(!(b8<b6.length))return A.a(b6,b8)
a1=b6[b8]
if(!(d2<d1.length))return A.a(d1,d2)
d5=d1[d2]}else{if(!(a0<b.length))return A.a(b,a0)
a1=b[a0]
if(!(b7<b5.length))return A.a(b5,b7)
c2=b5[b7]
if(!(b8<b6.length))return A.a(b6,b8)
c3=b6[b8]
if(!(d2<d1.length))return A.a(d1,d2)
d5=d1[d2]
d6=c3-128
d7=c2-128
d8=a1<<8>>>0
d9=B.a.k(d8+359*d6,8)
d3=255-B.a.M((d9&2147483647)-((d9&2147483648)>>>0),0,255)
d9=B.a.k(d8-88*d7-183*d6,8)
d4=255-B.a.M((d9&2147483647)-((d9&2147483648)>>>0),0,255)
d9=B.a.k(d8+454*d7,8)
a1=255-B.a.M((d9&2147483647)-((d9&2147483648)>>>0),0,255)}d9=B.a.k(d3*d5,8)
e0=B.a.k(d4*d5,8)
e1=B.a.k(a1*d5,8)
j.$5(a,d,(d9&2147483647)-((d9&2147483648)>>>0),(e0&2147483647)-((e0&2147483648)>>>0),(e1&2147483647)-((e1&2147483648)>>>0))}}break
default:throw A.d(A.r("Unsupported color mode"))}return m},
nL:function nL(a,b){this.a=a
this.b=b},
nM:function nM(a,b,c){this.a=a
this.b=b
this.c=c},
nN:function nN(a,b){this.a=a
this.b=b},
nO:function nO(a){this.a=a},
nP:function nP(a,b){this.a=a
this.b=b},
nQ:function nQ(a,b,c){this.a=a
this.b=b
this.c=c},
nR:function nR(a,b){this.a=a
this.b=b},
ll:function ll(){this.d=null},
cs:function cs(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.y=_.x=_.w=_.r=_.f=_.e=$},
q7(){var s=A.S(4,null,!1,t.jH),r=A.i([],t.gU),q=t.iM,p=J.iW(0,q)
q=J.iW(0,q)
return new A.lm(new A.cn(A.C(t.N,t.P)),s,r,p,q,A.i([],t.an))},
lm:function lm(a,b,c,d,e,f){var _=this
_.b=_.a=$
_.r=_.e=_.d=_.c=null
_.w=a
_.x=b
_.y=c
_.z=d
_.Q=e
_.as=f},
eP:function eP(a){this.a=a
this.b=0},
j_:function j_(a,b){var _=this
_.e=_.d=_.c=_.b=null
_.r=_.f=0
_.x=_.w=$
_.y=a
_.z=b},
ln:function ln(){this.r=this.f=$},
j0:function j0(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.f=$
_.r=null
_.y=c
_.z=d
_.Q=e
_.as=f
_.at=g
_.ax=h
_.cx=_.CW=_.ch=_.ay=0
_.cy=$},
iZ:function iZ(){},
ew:function ew(a,b){this.a=a
this.b=b},
ha:function ha(a,b){this.a=a
this.b=b},
hb:function hb(){},
iQ:function iQ(a,b,c,d,e,f,g,h,i){var _=this
_.y=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i},
q3(){var s=t.N
return new A.iR(A.C(s,s),A.i([],t.fi),A.i([],t.t))},
cA:function cA(a,b){this.a=a
this.b=b},
jr:function jr(){},
iR:function iR(a,b,c){var _=this
_.c=_.b=_.a=0
_.d=-1
_.r=_.f=0
_.z=_.x=_.w=null
_.Q=""
_.at=null
_.ax=a
_.CW=1
_.cy=b
_.db=c},
jq:function jq(a){var _=this
_.a=a
_.c=_.b=0
_.d=$
_.e=0},
cB:function cB(a,b){this.a=a
this.b=b},
cC:function cC(a){this.b=this.a=0
this.e=a},
lM:function lM(a){this.b=this.a=null
this.c=a},
lN:function lN(){},
jt:function jt(){this.a=null},
ju:function ju(){this.a=null},
bT:function bT(){},
jx:function jx(){this.a=null},
jy:function jy(){this.a=null},
jB:function jB(){this.a=null},
jC:function jC(){this.a=null},
hd:function hd(a){this.b=a},
jA:function jA(){},
lP:function lP(){var _=this
_.w=_.r=_.f=_.e=$},
dE:function dE(a){this.a=a
this.c=null},
qq(a){var s=new A.jv(A.i([],t.k9),A.C(t.p,t.ok))
s.iQ(a)
return s},
oG(a,b,c,d){var s=a/255,r=b/255,q=c/255,p=d/255,o=r*(1-q),n=s*(1-p)
return B.c.j(B.c.M((2*s<q?2*r*s+o+n:p*q-2*(q-s)*(p-r)+o+n)*255,0,255))},
lR(a,b){if(b===0)return 0
return B.a.j(B.a.M(B.c.j(255*(1-(1-a/255)/(b/255))),0,255))},
lT(a,b){return B.a.j(B.a.M(a+b-255,0,255))},
oI(a,b){return B.a.j(B.a.M(255-(255-b)*(255-a),0,255))},
lS(a,b){if(b===255)return 255
return B.c.j(B.c.M(a/255/(1-b/255)*255,0,255))},
oJ(a,b){var s=a/255,r=b/255,q=1-r
return B.c.aV(255*(q*r*s+r*(1-q*(1-s))))},
oE(a,b){var s=b/255,r=a/255
if(r<0.5)return B.c.aV(510*s*r)
else return B.c.aV(255*(1-2*(1-s)*(1-r)))},
oK(a,b){if(b<128)return A.lR(a,2*b)
else return A.lS(a,2*(b-128))},
oF(a,b){var s
if(b<128)return A.lT(a,2*b)
else{s=2*(b-128)
return s+a>255?255:a+s}},
oH(a,b){return b<128?Math.min(a,2*b):Math.max(a,2*(b-128))},
oD(a,b){return B.c.aV(b+a-2*b*a/255)},
b5(a,b,c){var s,r,q
if(a==null)s=0
else{s=a.length
if(c===1){if(!(b>=0&&b<s))return A.a(a,b)
s=a[b]}else{if(!(b>=0&&b<s))return A.a(a,b)
r=a[b]
q=b+1
if(!(q<s))return A.a(a,q)
q=(r<<8|a[q])>>>8
s=q}}return s},
qr(b7,b8,b9,c0,c1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=null,b6=A.C(t.p,t.dS)
for(s=c1.length,r=0;q=c1.length,r<q;c1.length===s||(0,A.I)(c1),++r){p=c1[r]
b6.h(0,p.a,p)}if(b8===8)o=1
else o=b8===16?2:-1
n=A.a8(b5,b5,B.f,0,B.i,c0,b5,0,q,b5,B.f,b9,!1)
if(o===-1)throw A.d(A.r("PSD: unsupported bit depth: "+A.y(b8)))
m=b6.i(0,0)
l=b6.i(0,1)
k=b6.i(0,2)
j=b6.i(0,-1)
i=A.i([0,0,0],t.t)
h=-o
for(s=n.a,s=s.gG(s),g=q>=5,f=q===4,e=q>=2,q=q>=4;s.C();){d=s.gJ()
h+=o
switch(b7){case B.d3:d.sq(A.b5(m.c,h,o))
d.sB(A.b5(l.c,h,o))
d.sA(A.b5(k.c,h,o))
d.sv(q?A.b5(j.c,h,o):255)
if(d.gv()!==0){d.sq((d.gq()+d.gv()-255)*255/d.gv())
d.sB((d.gB()+d.gv()-255)*255/d.gv())
d.sA((d.gA()+d.gv()-255)*255/d.gv())}break
case B.d5:c=A.b5(m.c,h,o)
b=A.b5(l.c,h,o)
a=A.b5(k.c,h,o)
a0=q?A.b5(j.c,h,o):255
a1=((c*100>>>8)+16)/116
a2=(b-128)/500+a1
a3=a1-(a-128)/200
a4=Math.pow(a1,3)
a1=a4>0.008856?a4:(a1-0.13793103448275862)/7.787
a5=Math.pow(a2,3)
a2=a5>0.008856?a5:(a2-0.13793103448275862)/7.787
a6=Math.pow(a3,3)
a3=a6>0.008856?a6:(a3-0.13793103448275862)/7.787
a2=a2*95.047/100
a1=a1*100/100
a3=a3*108.883/100
a7=a2*3.240454836+a1*-1.53713885+a3*-0.498531547
a8=a2*-0.96926639+a1*1.87601093+a3*0.041556082
a9=a2*0.05564342+a1*-0.20402585+a3*1.05722516
a7=a7>0.0031308?1.055*Math.pow(a7,0.4166666666666667)-0.055:12.92*a7
a8=a8>0.0031308?1.055*Math.pow(a8,0.4166666666666667)-0.055:12.92*a8
a9=a9>0.0031308?1.055*Math.pow(a9,0.4166666666666667)-0.055:12.92*a9
b0=[B.c.aV(B.c.M(a7*255,0,255)),B.c.aV(B.c.M(a8*255,0,255)),B.c.aV(B.c.M(a9*255,0,255))]
d.sq(b0[0])
d.sB(b0[1])
d.sA(b0[2])
d.sv(a0)
break
case B.d2:b1=A.b5(m.c,h,o)
a0=e?A.b5(j.c,h,o):255
d.sq(b1)
d.sB(b1)
d.sA(b1)
d.sv(a0)
break
case B.d4:b2=A.b5(m.c,h,o)
b3=A.b5(l.c,h,o)
a1=A.b5(k.c,h,o)
b4=A.b5(b6.i(0,f?-1:3).c,h,o)
a0=g?A.b5(j.c,h,o):255
A.rq(255-b2,255-b3,255-a1,255-b4,i)
d.sq(i[0])
d.sB(i[1])
d.sA(i[2])
d.sv(a0)
break
default:throw A.d(A.r("Unhandled color mode: "+A.y(b7)))}}return n},
bJ:function bJ(a,b){this.a=a
this.b=b},
jv:function jv(a,b){var _=this
_.b=_.a=0
_.d=_.c=null
_.e=$
_.r=_.f=null
_.w=a
_.x=$
_.y=null
_.z=b
_.as=$
_.ay=_.ax=_.at=null},
jw:function jw(a){this.a=a},
jz:function jz(a,b,c){var _=this
_.b=_.a=null
_.f=_.e=_.d=_.c=$
_.r=null
_.as=_.y=_.w=$
_.ay=a
_.ch=b
_.cx=null
_.cy=c},
uq(a,b){var s
switch(a){case"lsct":s=b.c-b.d
b.m()
if(s>=12){if(b.am(4)!=="8BIM")A.D(A.r("Invalid key in layer additional data"))
b.am(4)}if(s>=16)b.m()
return new A.jA()
default:return new A.hd(b)}},
ex:function ex(){},
lQ:function lQ(){this.a=null},
jD:function jD(){},
ez:function ez(a,b,c){this.a=a
this.b=b
this.c=c},
aY:function aY(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ey:function ey(){var _=this
_.Q=_.z=_.y=_.f=_.d=_.b=_.a=0},
dF:function dF(a){var _=this
_.b=0
_.c=a
_.Q=_.r=_.f=0},
he:function he(){this.y=this.b=this.a=0},
c9(a,b){var s,r=a>>>8
if(!(r<256))return A.a(B.Y,r)
r=B.Y[r]
s=b>>>8
if(!(s<256))return A.a(B.Y,s)
return(r<<17|B.Y[s]<<16|B.Y[a&255]<<1|B.Y[b&255])>>>0},
bs:function bs(a){var _=this
_.a=a
_.b=0
_.c=!1
_.d=0
_.e=!1
_.f=0
_.r=!1},
lV:function lV(){this.b=this.a=null},
hl:function hl(a){var _=this
_.b=_.a=0
_.c=a
_.Q=_.z=_.y=_.x=_.f=_.e=0
_.as=null
_.ax=0},
aZ:function aZ(a,b){this.a=a
this.b=b},
m0:function m0(){this.a=null
this.b=$},
m1:function m1(a){this.a=a
this.c=this.b=0},
jJ:function jJ(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=null
_.f=e},
oO(a,b,c){var s=new A.m3(b,a),r=t.v
s.e=A.S(b,null,!1,r)
s.f=A.S(b,null,!1,r)
return s},
m3:function m3(a,b){var _=this
_.a=a
_.c=b
_.d=0
_.f=_.e=null
_.r=$
_.x=_.w=null
_.y=0
_.z=2
_.as=0
_.at=null},
jK:function jK(a,b,c,d){var _=this
_.a=a
_.c=_.b=0
_.d=b
_.w=_.r=_.f=_.e=1
_.x=c
_.y=d
_.z=!1
_.Q=1
_.at=_.as=$
_.ch=_.ay=0
_.cx=_.CW=null
_.db=_.cy=$
_.dy=1
_.fx=_.fr=0
_.id=null
_.k3=_.k2=_.k1=$},
dH:function dH(a,b){this.a=a
this.b=b},
aq:function aq(a,b){this.a=a
this.b=b},
bu:function bu(a,b){this.a=a
this.b=b},
jL:function jL(a){var _=this
_.b=_.a=0
_.d=null
_.f=a},
qd(){return new A.ly(new Uint8Array(4096))},
ly:function ly(a){var _=this
_.a=9
_.d=_.c=_.b=0
_.w=_.r=_.f=_.e=$
_.x=a
_.z=_.y=$
_.Q=null
_.as=$},
m2:function m2(){this.a=null
this.c=$},
oQ(a,b){var s=new Int32Array(4),r=new Int32Array(4),q=new Int8Array(4),p=new Int8Array(4),o=A.S(8,null,!1,t.nX),n=A.S(4,null,!1,t.nk)
return new A.m9(a,b,new A.mf(),new A.mi(),new A.mb(s,r),new A.mk(q,p),o,n,new Uint8Array(4))},
qD(a,b,c){if(c===0)if(a===0)return b===0?6:5
else return b===0?4:0
return c},
m9:function m9(a,b,c,d,e,f,g,h,i){var _=this
_.a=a
_.b=b
_.c=$
_.d=null
_.e=$
_.f=c
_.r=d
_.w=e
_.x=f
_.as=_.Q=_.z=_.y=0
_.ax=_.at=null
_.ch=_.ay=$
_.cx=_.CW=null
_.cy=$
_.db=g
_.dy=h
_.fr=null
_.fy=_.fx=$
_.go=null
_.id=i
_.p3=_.p2=_.p1=_.ok=_.k4=_.k3=_.k2=_.k1=$
_.R8=_.p4=null
_.x2=_.x1=_.to=_.ry=_.rx=_.RG=$
_.xr=null
_.y2=_.y1=0
_.bM=$
_.aL=null
_.bN=$
_.bX=_.cj=null
_.aQ=$},
ml:function ml(){},
qB(a){var s=new A.hr(a)
s.b=254
s.c=0
s.d=-8
return s},
hr:function hr(a){var _=this
_.a=a
_.d=_.c=_.b=$
_.e=!1},
N(a,b,c){return B.a.a6(B.a.k(a+2*b+c+2,2),32)},
uJ(a){var s,r=A.i([A.N(J.e(a.a,a.d+-33),J.e(a.a,a.d+-32),J.e(a.a,a.d+-31)),A.N(J.e(a.a,a.d+-32),J.e(a.a,a.d+-31),J.e(a.a,a.d+-30)),A.N(J.e(a.a,a.d+-31),J.e(a.a,a.d+-30),J.e(a.a,a.d+-29)),A.N(J.e(a.a,a.d+-30),J.e(a.a,a.d+-29),J.e(a.a,a.d+-28))],t.t)
for(s=0;s<4;++s)a.c7(s*32,4,r)},
uB(a){var s=J.e(a.a,a.d+-33),r=J.e(a.a,a.d+-1),q=J.e(a.a,a.d+31),p=J.e(a.a,a.d+63),o=J.e(a.a,a.d+95),n=A.u(a,null,0),m=n.dd(),l=A.N(s,r,q)
m.$flags&2&&A.b(m)
if(0>=m.length)return A.a(m,0)
m[0]=16843009*l
n.d+=32
l=n.dd()
m=A.N(r,q,p)
l.$flags&2&&A.b(l)
if(0>=l.length)return A.a(l,0)
l[0]=16843009*m
n.d+=32
m=n.dd()
l=A.N(q,p,o)
m.$flags&2&&A.b(m)
if(0>=m.length)return A.a(m,0)
m[0]=16843009*l
n.d+=32
l=n.dd()
m=A.N(p,o,o)
l.$flags&2&&A.b(l)
if(0>=l.length)return A.a(l,0)
l[0]=16843009*m},
uz(a){var s,r,q,p
for(s=4,r=0;r<4;++r)s+=J.e(a.a,a.d+(r-32))+J.e(a.a,a.d+(-1+r*32))
s=B.a.k(s,3)
for(r=0;r<4;++r){q=a.a
p=a.d+r*32
J.bQ(q,p,p+4,s)}},
oR(a,b){var s,r,q,p,o,n,m=255-J.e(a.a,a.d+-33)
for(s=0,r=0;r<b;++r){q=m+J.e(a.a,a.d+(s-1))
for(p=0;p<b;++p){o=$.bd()
n=q+J.e(a.a,a.d+(-32+p))
if(!(n>=0&&n<766))return A.a(o,n)
n=o[n]
J.J(a.a,a.d+(s+p),n)}s+=32}},
uH(a){A.oR(a,4)},
uI(a){A.oR(a,8)},
uG(a){A.oR(a,16)},
uF(a){var s,r=J.e(a.a,a.d+-1),q=J.e(a.a,a.d+31),p=J.e(a.a,a.d+63),o=J.e(a.a,a.d+95),n=J.e(a.a,a.d+-33),m=J.e(a.a,a.d+-32),l=J.e(a.a,a.d+-31),k=J.e(a.a,a.d+-30),j=J.e(a.a,a.d+-29)
a.h(0,96,A.N(q,p,o))
s=A.N(r,q,p)
a.h(0,97,s)
a.h(0,64,s)
s=A.N(n,r,q)
a.h(0,98,s)
a.h(0,65,s)
a.h(0,32,s)
s=A.N(m,n,r)
a.h(0,99,s)
a.h(0,66,s)
a.h(0,33,s)
a.h(0,0,s)
s=A.N(l,m,n)
a.h(0,67,s)
a.h(0,34,s)
a.h(0,1,s)
s=A.N(k,l,m)
a.h(0,35,s)
a.h(0,2,s)
a.h(0,3,A.N(j,k,l))},
uE(a){var s,r=J.e(a.a,a.d+-32),q=J.e(a.a,a.d+-31),p=J.e(a.a,a.d+-30),o=J.e(a.a,a.d+-29),n=J.e(a.a,a.d+-28),m=J.e(a.a,a.d+-27),l=J.e(a.a,a.d+-26),k=J.e(a.a,a.d+-25)
a.h(0,0,A.N(r,q,p))
s=A.N(q,p,o)
a.h(0,32,s)
a.h(0,1,s)
s=A.N(p,o,n)
a.h(0,64,s)
a.h(0,33,s)
a.h(0,2,s)
s=A.N(o,n,m)
a.h(0,96,s)
a.h(0,65,s)
a.h(0,34,s)
a.h(0,3,s)
s=A.N(n,m,l)
a.h(0,97,s)
a.h(0,66,s)
a.h(0,35,s)
s=A.N(m,l,k)
a.h(0,98,s)
a.h(0,67,s)
a.h(0,99,A.N(l,k,k))},
uL(a){var s=J.e(a.a,a.d+-1),r=J.e(a.a,a.d+31),q=J.e(a.a,a.d+63),p=J.e(a.a,a.d+-33),o=J.e(a.a,a.d+-32),n=J.e(a.a,a.d+-31),m=J.e(a.a,a.d+-30),l=J.e(a.a,a.d+-29),k=B.a.a6(B.a.k(p+o+1,1),32)
a.h(0,65,k)
a.h(0,0,k)
k=B.a.a6(B.a.k(o+n+1,1),32)
a.h(0,66,k)
a.h(0,1,k)
k=B.a.a6(B.a.k(n+m+1,1),32)
a.h(0,67,k)
a.h(0,2,k)
a.h(0,3,B.a.a6(B.a.k(m+l+1,1),32))
a.h(0,96,A.N(q,r,s))
a.h(0,64,A.N(r,s,p))
k=A.N(s,p,o)
a.h(0,97,k)
a.h(0,32,k)
k=A.N(p,o,n)
a.h(0,98,k)
a.h(0,33,k)
k=A.N(o,n,m)
a.h(0,99,k)
a.h(0,34,k)
a.h(0,35,A.N(n,m,l))},
uK(a){var s,r=J.e(a.a,a.d+-32),q=J.e(a.a,a.d+-31),p=J.e(a.a,a.d+-30),o=J.e(a.a,a.d+-29),n=J.e(a.a,a.d+-28),m=J.e(a.a,a.d+-27),l=J.e(a.a,a.d+-26),k=J.e(a.a,a.d+-25)
a.h(0,0,B.a.a6(B.a.k(r+q+1,1),32))
s=B.a.a6(B.a.k(q+p+1,1),32)
a.h(0,64,s)
a.h(0,1,s)
s=B.a.a6(B.a.k(p+o+1,1),32)
a.h(0,65,s)
a.h(0,2,s)
s=B.a.a6(B.a.k(o+n+1,1),32)
a.h(0,66,s)
a.h(0,3,s)
a.h(0,32,A.N(r,q,p))
s=A.N(q,p,o)
a.h(0,96,s)
a.h(0,33,s)
s=A.N(p,o,n)
a.h(0,97,s)
a.h(0,34,s)
s=A.N(o,n,m)
a.h(0,98,s)
a.h(0,35,s)
a.h(0,67,A.N(n,m,l))
a.h(0,99,A.N(m,l,k))},
uC(a){var s,r=J.e(a.a,a.d+-1),q=J.e(a.a,a.d+31),p=J.e(a.a,a.d+63),o=J.e(a.a,a.d+95)
a.h(0,0,B.a.a6(B.a.k(r+q+1,1),32))
s=B.a.a6(B.a.k(q+p+1,1),32)
a.h(0,32,s)
a.h(0,2,s)
s=B.a.a6(B.a.k(p+o+1,1),32)
a.h(0,64,s)
a.h(0,34,s)
a.h(0,1,A.N(r,q,p))
s=A.N(q,p,o)
a.h(0,33,s)
a.h(0,3,s)
s=A.N(p,o,o)
a.h(0,65,s)
a.h(0,35,s)
a.h(0,99,o)
a.h(0,98,o)
a.h(0,97,o)
a.h(0,96,o)
a.h(0,66,o)
a.h(0,67,o)},
uA(a){var s=J.e(a.a,a.d+-1),r=J.e(a.a,a.d+31),q=J.e(a.a,a.d+63),p=J.e(a.a,a.d+95),o=J.e(a.a,a.d+-33),n=J.e(a.a,a.d+-32),m=J.e(a.a,a.d+-31),l=J.e(a.a,a.d+-30),k=B.a.a6(B.a.k(s+o+1,1),32)
a.h(0,34,k)
a.h(0,0,k)
k=B.a.a6(B.a.k(r+s+1,1),32)
a.h(0,66,k)
a.h(0,32,k)
k=B.a.a6(B.a.k(q+r+1,1),32)
a.h(0,98,k)
a.h(0,64,k)
a.h(0,96,B.a.a6(B.a.k(p+q+1,1),32))
a.h(0,3,A.N(n,m,l))
a.h(0,2,A.N(o,n,m))
k=A.N(s,o,n)
a.h(0,35,k)
a.h(0,1,k)
k=A.N(r,s,o)
a.h(0,67,k)
a.h(0,33,k)
k=A.N(q,r,s)
a.h(0,99,k)
a.h(0,65,k)
a.h(0,97,A.N(p,q,r))},
uW(a){var s
for(s=0;s<16;++s)a.bq(s*32,16,a,-32)},
uU(a){var s,r,q,p,o
for(s=0,r=16;r>0;--r){q=J.e(a.a,a.d+(s-1))
p=a.a
o=a.d+s
J.bQ(p,o,o+16,q)
s+=32}},
md(a,b){var s,r,q
for(s=0;s<16;++s){r=b.a
q=b.d+s*32
J.bQ(r,q,q+16,a)}},
uM(a){var s,r
for(s=16,r=0;r<16;++r)s+=J.e(a.a,a.d+(-1+r*32))+J.e(a.a,a.d+(r-32))
A.md(B.a.k(s,5),a)},
uO(a){var s,r
for(s=8,r=0;r<16;++r)s+=J.e(a.a,a.d+(-1+r*32))
A.md(B.a.k(s,4),a)},
uN(a){var s,r
for(s=8,r=0;r<16;++r)s+=J.e(a.a,a.d+(r-32))
A.md(B.a.k(s,4),a)},
uP(a){A.md(128,a)},
uX(a){var s
for(s=0;s<8;++s)a.bq(s*32,8,a,-32)},
uV(a){var s,r,q,p,o
for(s=0,r=0;r<8;++r){q=J.e(a.a,a.d+(s-1))
p=a.a
o=a.d+s
J.bQ(p,o,o+8,q)
s+=32}},
me(a,b){var s,r,q
for(s=0;s<8;++s){r=b.a
q=b.d+s*32
J.bQ(r,q,q+8,a)}},
uQ(a){var s,r
for(s=8,r=0;r<8;++r)s+=J.e(a.a,a.d+(r-32))+J.e(a.a,a.d+(-1+r*32))
A.me(B.a.k(s,4),a)},
uR(a){var s,r
for(s=4,r=0;r<8;++r)s+=J.e(a.a,a.d+(r-32))
A.me(B.a.k(s,3),a)},
uS(a){var s,r
for(s=4,r=0;r<8;++r)s+=J.e(a.a,a.d+(-1+r*32))
A.me(B.a.k(s,3),a)},
uT(a){A.me(128,a)},
cG(a,b,c,d,e){var s=b+c+d*32,r=J.e(a.a,a.d+s)+B.a.k(e,3)
if(!((r&-256)>>>0===0))r=r<0?0:255
a.h(0,s,r)},
mc(a,b,c,d,e){A.cG(a,0,0,b,c+d)
A.cG(a,0,1,b,c+e)
A.cG(a,0,2,b,c-e)
A.cG(a,0,3,b,c-d)},
uD(){var s,r,q,p
if(!$.qC){for(s=-255;s<=255;++s){r=$.km()
q=255+s
p=s<0?-s:s
r.$flags&2&&A.b(r)
r[q]=p
p=$.o3()
r=B.a.k(r[q],1)
p.$flags&2&&A.b(p)
p[q]=r}for(s=-1020;s<=1020;++s){r=$.o4()
if(s<-128)q=-128
else q=s>127?127:s
r.$flags&2&&A.b(r)
r[1020+s]=q}for(s=-112;s<=112;++s){r=$.o5()
if(s<-16)q=-16
else q=s>15?15:s
r.$flags&2&&A.b(r)
r[112+s]=q}for(s=-255;s<=510;++s){r=$.bd()
if(s<0)q=0
else q=s>255?255:s
r.$flags&2&&A.b(r)
r[255+s]=q}$.qC=!0}},
ma:function ma(){},
uy(){var s,r=J.aN(3,t.D)
for(s=0;s<3;++s)r[s]=new Uint8Array(11)
return new A.hq(r)},
vc(){var s,r,q,p,o=new Uint8Array(3),n=J.aN(4,t.ac)
for(s=t.aO,r=0;r<4;++r){q=J.aN(8,s)
for(p=0;p<8;++p)q[p]=A.uy()
n[r]=q}B.d.a_(o,0,3,255)
return new A.mj(o,n)},
mf:function mf(){this.d=$},
mi:function mi(){},
mk:function mk(a,b){var _=this
_.b=_.a=!1
_.c=!0
_.d=a
_.e=b},
hq:function hq(a){this.a=a},
mj:function mj(a,b){this.a=a
this.b=b},
mb:function mb(a,b){var _=this
_.a=$
_.b=null
_.d=_.c=$
_.e=a
_.f=b},
ch:function ch(){var _=this
_.b=_.a=0
_.c=!1
_.d=0},
ht:function ht(){this.b=this.a=0},
jT:function jT(a,b,c){this.a=a
this.b=b
this.c=c},
hu:function hu(a,b){var _=this
_.a=a
_.b=$
_.c=b
_.e=_.d=null
_.f=$},
hv:function hv(a,b,c){this.a=a
this.b=b
this.c=c},
oS(a,b){var s,r=A.i([],t.nK),q=A.i([],t.ip),p=new Uint32Array(2),o=new A.jR(a,p)
p=o.e=J.U(B.l.gu(p),0,null)
s=a.K()
p.$flags&2&&A.b(p)
if(0>=p.length)return A.a(p,0)
p[0]=s
s=a.K()
p.$flags&2&&A.b(p)
if(1>=p.length)return A.a(p,1)
p[1]=s
s=a.K()
p.$flags&2&&A.b(p)
if(2>=p.length)return A.a(p,2)
p[2]=s
s=a.K()
p.$flags&2&&A.b(p)
if(3>=p.length)return A.a(p,3)
p[3]=s
s=a.K()
p.$flags&2&&A.b(p)
if(4>=p.length)return A.a(p,4)
p[4]=s
s=a.K()
p.$flags&2&&A.b(p)
if(5>=p.length)return A.a(p,5)
p[5]=s
s=a.K()
p.$flags&2&&A.b(p)
if(6>=p.length)return A.a(p,6)
p[6]=s
s=a.K()
p.$flags&2&&A.b(p)
if(7>=p.length)return A.a(p,7)
p[7]=s
o.b=!1
return new A.hs(o,b,r,q)},
cH(a,b){return B.a.k(a+B.a.N(1,b)-1,b)},
hs:function hs(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=null
_.w=_.r=_.f=0
_.x=null
_.Q=_.z=_.y=0
_.as=null
_.at=0
_.ax=c
_.ay=null
_.ch=d
_.CW=0
_.cx=null
_.cy=$
_.db=0
_.dx=null
_.fr=_.dy=0},
iS:function iS(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=null
_.w=_.r=_.f=0
_.x=null
_.Q=_.z=_.y=0
_.as=null
_.at=0
_.ax=c
_.ay=null
_.ch=d
_.CW=0
_.cx=null
_.cy=$
_.db=0
_.dx=null
_.fr=_.dy=0},
jR:function jR(a,b){var _=this
_.a=0
_.b=!0
_.c=a
_.d=b
_.e=$},
mg:function mg(a,b){this.a=a
this.b=b},
ci(a,b){return((a^b)>>>1&2139062143)+((a&b)>>>0)},
dJ(a){if(a<0)return 0
if(a>255)return 255
return a},
mh(a,b,c){return Math.abs(b-c)-Math.abs(a-c)},
uY(a,b,c){return 4278190080},
uZ(a,b,c){return a},
v3(a,b,c){if(!(c>=0&&c<b.length))return A.a(b,c)
return b[c]},
v4(a,b,c){var s=c+1
if(!(s>=0&&s<b.length))return A.a(b,s)
return b[s]},
v5(a,b,c){var s=c-1
if(!(s>=0&&s<b.length))return A.a(b,s)
return b[s]},
v6(a,b,c){var s,r,q=b.length
if(!(c>=0&&c<q))return A.a(b,c)
s=b[c]
r=c+1
if(!(r<q))return A.a(b,r)
return A.ci(A.ci(a,b[r]),s)},
v7(a,b,c){var s=c-1
if(!(s>=0&&s<b.length))return A.a(b,s)
return A.ci(a,b[s])},
v8(a,b,c){if(!(c>=0&&c<b.length))return A.a(b,c)
return A.ci(a,b[c])},
v9(a,b,c){var s=c-1,r=b.length
if(!(s>=0&&s<r))return A.a(b,s)
s=b[s]
if(!(c>=0&&c<r))return A.a(b,c)
return A.ci(s,b[c])},
va(a,b,c){var s,r,q=b.length
if(!(c>=0&&c<q))return A.a(b,c)
s=b[c]
r=c+1
if(!(r<q))return A.a(b,r)
return A.ci(s,b[r])},
v_(a,b,c){var s,r,q=c-1,p=b.length
if(!(q>=0&&q<p))return A.a(b,q)
q=b[q]
if(!(c>=0&&c<p))return A.a(b,c)
s=b[c]
r=c+1
if(!(r<p))return A.a(b,r)
r=b[r]
return A.ci(A.ci(a,q),A.ci(s,r))},
v0(a,b,c){var s,r,q=b.length
if(!(c>=0&&c<q))return A.a(b,c)
s=b[c]
r=c-1
if(!(r>=0&&r<q))return A.a(b,r)
r=b[r]
return A.mh(s>>>24,a>>>24,r>>>24)+A.mh(s>>>16&255,a>>>16&255,r>>>16&255)+A.mh(s>>>8&255,a>>>8&255,r>>>8&255)+A.mh(s&255,a&255,r&255)<=0?s:a},
v1(a,b,c){var s,r,q=b.length
if(!(c>=0&&c<q))return A.a(b,c)
s=b[c]
r=c-1
if(!(r>=0&&r<q))return A.a(b,r)
r=b[r]
return(A.dJ((a>>>24)+(s>>>24)-(r>>>24))<<24|A.dJ((a>>>16&255)+(s>>>16&255)-(r>>>16&255))<<16|A.dJ((a>>>8&255)+(s>>>8&255)-(r>>>8&255))<<8|A.dJ((a&255)+(s&255)-(r&255)))>>>0},
v2(a,b,c){var s,r,q,p,o,n=b.length
if(!(c>=0&&c<n))return A.a(b,c)
s=b[c]
r=c-1
if(!(r>=0&&r<n))return A.a(b,r)
r=b[r]
q=A.ci(a,s)
s=q>>>24
n=q>>>16&255
p=q>>>8&255
o=q>>>0&255
return(A.dJ(s+B.a.F(s-(r>>>24),2))<<24|A.dJ(n+B.a.F(n-(r>>>16&255),2))<<16|A.dJ(p+B.a.F(p-(r>>>8&255),2))<<8|A.dJ(o+B.a.F(o-(r&255),2)))>>>0},
dI:function dI(a,b){this.a=a
this.b=b},
jS:function jS(a){var _=this
_.a=a
_.c=_.b=0
_.d=null
_.e=0},
mm:function mm(a,b,c){var _=this
_.a=a
_.b=b
_.c=c
_.f=_.e=_.d=0
_.r=1
_.w=!1
_.x=$
_.y=!1},
hw:function hw(){},
iT:function iT(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.r=_.f=$
_.w=1
_.y=_.x=$},
og(a){var s,r=J.dh(a,t.a6)
for(s=0;s<a;++s)r[s]=new A.ix()
return new A.fs(r,0)},
tO(){var s,r,q=J.aN(5,t.lJ)
for(s=0;s<5;++s)q[s]=A.og(0)
r=J.aN(64,t.lq)
for(s=0;s<64;++s)r[s]=new A.iy()
return new A.fr(q,r)},
ix:function ix(){this.b=this.a=0},
iy:function iy(){this.b=this.a=0},
fs:function fs(a,b){this.a=a
this.b=b},
fr:function fr(a,b){var _=this
_.a=a
_.b=!1
_.c=0
_.e=_.d=!1
_.f=b},
ft:function ft(){var _=this
_.b=_.a=null
_.e=_.d=0},
iA:function iA(a){this.a=a
this.b=null},
eK:function eK(a,b){this.a=a
this.b=b},
eL:function eL(a,b){var _=this
_.b=_.a=0
_.c=null
_.e=_.d=!1
_.f=a
_.r=null
_.w=""
_.y=0
_.z=b
_.as=0
_.at=null
_.ch=_.ay=0},
fC:function fC(a,b){var _=this
_.b=_.a=0
_.c=null
_.e=_.d=!1
_.f=a
_.r=null
_.w=""
_.y=0
_.z=b
_.as=0
_.at=null
_.ch=_.ay=0},
mn:function mn(){this.b=this.a=null},
tP(a){return new A.c3(a.a,a.b,B.d.iu(a.c,0))},
iB:function iB(a,b){this.a=a
this.b=b},
c3:function c3(a,b,c){this.a=a
this.b=b
this.c=c},
a8(a,b,c,d,e,f,g,h,i,j,k,l,m){var s=new A.c6(null,null,null,a,h,e,d,0)
B.b.t(s.gbO(),s)
s.fU(l,f,b,c,g,i,j,k,m)
return s},
iF(a,b,c){var s,r,q,p,o,n=null,m=a.a
m=m==null?n:m.av(c)
s=a.e
s=s==null?n:A.kM(s)
r=a.c
r=r==null?n:A.tP(r)
q=a.w
p=a.r
o=a.f
o=o==null?n:new A.c0(new Uint8Array(A.A(o.a)))
q=new A.c6(m,r,s,o,p,q,a.y,a.z)
q.iL(a,b,c)
return q},
iw:function iw(a,b){this.a=a
this.b=b},
c6:function c6(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=null
_.c=b
_.d=null
_.e=c
_.f=d
_.r=e
_.w=f
_.x=$
_.y=g
_.z=h},
aG:function aG(){},
tT(a,b,c){return new A.ed(new Uint16Array(a*b*c),a,b,c)},
ed:function ed(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
tU(a,b,c){return new A.ee(new Float32Array(a*b*c),a,b,c)},
ee:function ee(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
fv:function fv(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
fw:function fw(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
fx:function fx(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
fy:function fy(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
ef:function ef(a,b,c,d,e,f){var _=this
_.d=a
_.e=b
_.f=c
_.r=null
_.a=d
_.b=e
_.c=f},
eg:function eg(a,b,c,d,e){var _=this
_.d=a
_.e=b
_.a=c
_.b=d
_.c=e},
eh:function eh(a,b,c,d,e,f){var _=this
_.d=a
_.e=b
_.f=c
_.r=null
_.a=d
_.b=e
_.c=f},
tV(a,b,c){return new A.ei(new Uint32Array(a*b*c),a,b,c)},
ei:function ei(a,b,c,d){var _=this
_.d=a
_.a=b
_.b=c
_.c=d},
ej:function ej(a,b,c,d,e,f){var _=this
_.d=a
_.e=b
_.f=c
_.r=null
_.a=d
_.b=e
_.c=f},
q1(a,b,c){return new A.ek(new Uint8Array(a*b*c),null,a,b,c)},
ek:function ek(a,b,c,d,e){var _=this
_.d=a
_.e=b
_.a=c
_.b=d
_.c=e},
br:function br(){},
h_:function h_(a,b,c){this.c=a
this.a=b
this.b=c},
h0:function h0(a,b,c){this.c=a
this.a=b
this.b=c},
h1:function h1(a,b,c){this.c=a
this.a=b
this.b=c},
h2:function h2(a,b,c){this.c=a
this.a=b
this.b=c},
h3:function h3(a,b,c){this.c=a
this.a=b
this.b=c},
h4:function h4(a,b,c){this.c=a
this.a=b
this.b=c},
h5:function h5(a,b,c){this.c=a
this.a=b
this.b=c},
h6:function h6(a,b,c){this.c=a
this.a=b
this.b=c},
qk(a){return new A.bG(new Uint8Array(A.A(a.c)),a.a,a.b)},
bG:function bG(a,b,c){this.c=a
this.a=b
this.b=c},
ou(a){return new A.dr(-1,0,-a.c,a)},
dr:function dr(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ov(a){return new A.ds(-1,0,-a.c,a)},
ds:function ds(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ow(a){return new A.dt(-1,0,-a.c,a)},
dt:function dt(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ox(a){return new A.du(-1,0,-a.c,a)},
du:function du(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
oy(a){return new A.dv(-1,0,-a.c,a)},
dv:function dv(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
oz(a){return new A.dw(-1,0,-a.c,a)},
dw:function dw(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
bH(a,b,c,d,e){a.a3(b-1,c)
return new A.jo(a,b,b+d-1,c+e-1)},
jo:function jo(a,b,c,d){var _=this
_.a=a
_.b=b
_.d=c
_.e=d},
h7(a){return new A.dx(-1,0,0,-1,0,a)},
dx:function dx(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
oA(a){return new A.dy(-1,0,-a.c,a)},
dy:function dy(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
h8(a){return new A.dz(-1,0,0,-2,0,a)},
dz:function dz(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
oB(a){return new A.dA(-1,0,-a.c,a)},
dA:function dA(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
h9(a){return new A.dB(-1,0,0,-(a.c<<2>>>0),a)},
dB:function dB(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
lL(a){return new A.dC(-1,0,-a.c,a)},
dC:function dC(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
ap:function ap(){},
r(a){return new A.lg(a)},
lg:function lg(a){this.a=a},
B(a,b,c,d){var s=J.P(a),r=s.gn(a)
s=c==null?s.gn(a):d+c
return new A.ay(a,d,Math.min(r,s),d,b)},
u(a,b,c){var s=a.a,r=a.d,q=a.b,p=J.bn(s),o=b==null?a.c:a.d+c+b
return new A.ay(s,q,Math.min(p,o),r+c,a.e)},
ay:function ay(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
lI(a){return new A.lH(new Uint8Array(a))},
lH:function lH(a){this.a=0
this.c=a},
eA:function eA(a,b){this.a=a
this.b=b},
wQ(a){var s,r
if(a.b!==B.cU)return!1
s=a.d
r=s==null?null:s.toLowerCase()
return r==="png"||r==="basis"||r==="ktx2"||r==="jpeg"||r==="jpg"||r==="webp"},
zy(a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=null,a0=new A.k_($.hZ()),a1=new A.o1(a0),a2=new A.cd("")
A.nt(a2,A.y2(a3),"  ",0)
s=a2.a+="\n"
a1.$2("JSON",B.a4.bp(s.charCodeAt(0)==0?s:s))
s=a3.at
r=A.l(s).l("aX<1,2>")
q=A.v(new A.aX(s,r),r.l("f.E"))
B.b.e9(q,new A.o2())
for(s=q.length,r=t.L,p=0;p<q.length;q.length===s||(0,A.I)(q),++p){o=q[p]
n=o.b
m=n.w
l=B.bo.bp(o.a.co())
k=l.length
j=4+k
i=j+m.length
h=new Uint8Array(i)
g=A.a7(h,0,a)
g.$flags&2&&A.b(g,11)
g.setUint32(0,k,!0)
B.d.ao(h,4,j,l)
B.d.ao(h,j,i,m)
if(!A.wQ(n)){r.a(h)
f=new A.ev(new Uint8Array(32768),B.T)
k=new A.fz(B.T)
k.iN(h,B.T,a,a)
B.dC.lJ(k,f,6,!1,a)
e=J.U(B.d.gu(f.c),f.c.byteOffset,f.b)
k=e.length
if(k>=10&&e[0]===31&&e[1]===139){e.$flags&2&&A.b(e)
if(4>=k)return A.a(e,4)
e[4]=0
if(5>=k)return A.a(e,5)
e[5]=0
if(6>=k)return A.a(e,6)
e[6]=0
if(7>=k)return A.a(e,7)
e[7]=0}if(k<i){a1.$2("GZBL",e)
continue}}a1.$2("BLOB",h)}d=a0.cn()
c=16+d.length
h=new Uint8Array(c)
for(b=0;b<4;++b){s=B.ia[b]
if(!(b<c))return A.a(h,b)
h[b]=s}s=A.a7(h,0,a)
s.$flags&2&&A.b(s,11)
s.setUint32(4,2,!0)
s.$flags&2&&A.b(s,11)
s.setUint32(8,c,!0)
s.$flags&2&&A.b(s,11)
s.setUint32(12,0,!0)
B.d.ao(h,16,c,d)
return h},
o1:function o1(a){this.a=a},
o2:function o2(){},
pf(a){var s,r,q,p,o="0123456789ABCDEFGHJKMNPQRSTVWXYZ",n=new A.cd("")
for(s=a.length,r=0,q=0,p=0;p<s;++p){r=(r<<8|a[p])>>>0
q+=8
while(q>=5){q-=5
n.a+=o[B.a.X(r,q)&31]}r=(r&B.a.L(1,q)-1)>>>0}if(q>0)n.a+=o[B.a.L(r,5-q)&31]
s=n.a
return s.charCodeAt(0)==0?s:s},
xl(a){return(a.dY(65536)<<16|a.dY(65536))>>>0},
tv(a){var s,r,q=a==null?$.pn():a,p=new Uint8Array(16)
for(s=0;s<16;++s){r=q.dY(256)
if(!(s<16))return A.a(p,s)
p[s]=r}r=p[6]
if(6>=16)return A.a(p,6)
p[6]=r&15|64
r=p[8]
if(8>=16)return A.a(p,8)
p[8]=r&63|128
return new A.ij(p)},
tQ(a){var s
if(a==null){s=$.pn()
s=A.tR(s,null)}else s=a
return new A.lc(s)},
tR(a,b){var s=A.xl(a)
return s},
ij:function ij(a){this.a=a},
X:function X(a,b){this.a=a
this.b=b},
lc:function lc(a){this.a=a
this.b=0},
pN(a){return new A.kP(a)},
nt(a,b,c,d){var s
if(b==null)a.a+="null"
else if(A.kg(b)){s=b?"true":"false"
a.a+=s}else if(A.kh(b))a.a+=B.a.D(b)
else if(typeof b=="number"){s=A.wA(b)
a.a+=s}else if(typeof b=="string"){s=B.aP.hH(b,null)
a.a+=s}else if(t.j.b(b))A.xJ(a,b,c,d)
else if(t.I.b(b))A.xK(a,b,c,d)
else throw A.d(A.pN("Cannot encode value of type "+J.pz(b).D(0)))},
wA(a){var s
if(isNaN(a)||a==1/0||a==-1/0)throw A.d(A.pN("Cannot encode non-finite number: "+A.y(a)))
if(a===0)return"0.0"
s=B.c.D(a)
return B.n.a7(s,".")||B.n.a7(s,"e")||B.n.a7(s,"E")?s:s+".0"},
wS(a){return a==null||typeof a=="number"||A.kg(a)},
xJ(a,b,c,d){var s,r,q,p=J.P(b)
if(p.gR(b)){a.a+="[]"
return}if(p.eQ(b,A.xN())){a.a+="["
for(s=0;s<p.gn(b);++s){if(s>0)a.a+=", "
A.nt(a,p.i(b,s),c,d)}a.a+="]"
return}r=d+1
q=B.n.aw(c,r)
a.a+="[\n"
for(s=0;s<p.gn(b);++s){a.a+=q
A.nt(a,p.i(b,s),c,r)
if(s<p.gn(b)-1)a.a+=","
a.a+="\n"}a.a=(a.a+=B.n.aw(c,d))+"]"},
xK(a,b,c,d){var s,r,q,p,o,n
if(b.gR(b)){a.a+="{}"
return}s=d+1
r=B.n.aw(c,s)
a.a+="{\n"
q=b.gaZ().e1(0)
for(p=0;p<q.length;++p){o=q[p]
a.a+=r
n=B.aP.hH(J.cO(o),null)
a.a=(a.a+=n)+": "
A.nt(a,b.i(0,o),c,s)
if(p<q.length-1)a.a+=","
a.a+="\n"}a.a=(a.a+=B.n.aw(c,d))+"}"},
kP:function kP(a){this.a=a},
y2(a){var s,r=new A.nJ(A.vX(a)),q=t.N,p=t.z,o=A.am(["fscene",5,"documentId",A.pf(a.b.a)],q,p),n=a.c
if(n.a!==0){n=A.v(n,n.$ti.c)
B.b.dm(n)
o.h(0,"featuresUsed",n)}n=a.d
if(n.a!==0){n=A.v(n,n.$ti.c)
B.b.dm(n)
o.h(0,"featuresRequired",n)}n=a.e
if(n!=null)o.h(0,"generator",n)
o.h(0,"stage",A.C(q,p))
q=a.x
if(q.a!==0)o.h(0,"resources",A.kf(q,r,new A.nF(r),t.J))
o.h(0,"nodes",A.kf(a.y,r,new A.nG(r),t.h))
q=A.i([],t.s)
for(p=a.z,n=p.length,s=0;s<p.length;p.length===n||(0,A.I)(p),++s)q.push(r.$1(p[s]))
o.h(0,"roots",q)
q=a.Q
if(q.a!==0)o.h(0,"skins",A.kf(q,r,new A.nH(r),t.E))
q=a.as
if(q.a!==0)o.h(0,"animations",A.kf(q,r,new A.nI(r),t.M))
q=a.at
if(q.a!==0)o.h(0,"payloads",A.kf(q,r,A.y8(),t.U))
return o},
vX(a){var s,r,q,p=A.C(t.mU,t.N)
for(s=a.y,s=new A.a3(s,s.r,s.e,A.l(s).l("a3<1>"));s.C();)p.h(0,s.d,"n")
for(s=a.x,s=new A.c8(s,s.r,s.e,A.l(s).l("c8<2>"));s.C();){r=s.d
q=r.a
A:{if(r instanceof A.cY){r="geo"
break A}if(r instanceof A.dm){r="mat"
break A}if(r instanceof A.cF){r="tex"
break A}r=null}p.h(0,q,r)}for(s=a.Q,s=new A.a3(s,s.r,s.e,A.l(s).l("a3<1>"));s.C();)p.h(0,s.d,"skin")
for(s=a.as,s=new A.a3(s,s.r,s.e,A.l(s).l("a3<1>"));s.C();)p.h(0,s.d,"anim")
for(s=a.at,s=new A.a3(s,s.r,s.e,A.l(s).l("a3<1>"));s.C();)p.h(0,s.d,"chunk")
return p},
kf(a,b,c,d){var s,r,q,p=A.l(a).l("aX<1,2>"),o=A.v(new A.aX(a,p),p.l("f.E"))
B.b.e9(o,new A.n5(d))
p=A.C(t.N,t.z)
for(s=o.length,r=0;r<o.length;o.length===s||(0,A.I)(o),++r){q=o[r]
p.h(0,b.$1(q.a),c.$1(q.b))}return p},
ws(a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,c="kind",b=a3 instanceof A.cY,a=d,a0=d,a1=d,a2=d
if(b){s=a3.b
a=a3.c
a0=a3.e
a1=a3.r
a2=!1}else s=d
if(b){b=t.N
r=t.K
q=A.C(b,r)
q.h(0,c,"geometry")
if(s!=null)q.h(0,"vertices",a4.$1(s))
if(a!=null)q.h(0,"indices",a4.$1(a))
if(a0!=null){p=a0.a.a
o=t.n
p=A.i([p[0],p[1],p[2]],o)
n=a0.b.a
q.h(0,"bounds",A.am(["min",p,"max",A.i([n[0],n[1],n[2]],o)],b,t.q))}if(a1!=null){b=A.C(b,r)
b.h(0,"deltas",a4.$1(a1.a))
b.h(0,"targetCount",a1.b)
if(a1.c)b.h(0,"normals",!0)
if(a1.d)b.h(0,"tangents",!0)
r=a1.e
if(r.length!==0)b.h(0,"names",r)
r=a1.f
if(r.length!==0)b.h(0,"weights",r)
q.h(0,"morphTargets",b)}if(a2)q.h(0,"legacyWinding",!0)
return q}m=a3 instanceof A.cF
l=d
k=d
if(m){j=a3.b
i=a3.c
k=a3.d
l=i}else j=d
if(m){b=t.N
b=A.C(b,b)
b.h(0,c,"texture")
if(j!=null)b.h(0,"payload",a4.$1(j))
if(l!=null)b.h(0,"ref",l.a)
if(k!=="color")b.h(0,"content",k)
return b}m=a3 instanceof A.dm
h=d
g=d
if(m){f=a3.b
h=a3.c
g=a3.d}else f=d
if(m){b=t.N
r=t.K
q=A.C(b,r)
q.h(0,c,"material")
q.h(0,"type",f)
if(h.length!==0)q.h(0,"name",h)
if(g.a!==0){b=A.C(b,r)
for(r=new A.aX(g,A.l(g).l("aX<1,2>")).gG(0);r.C();){e=r.d
b.h(0,e.a,A.nK(e.b,a4))}q.h(0,"properties",b)}return q}},
wq(a,b){var s,r,q,p=A.C(t.N,t.z),o=a.b
if(o.length!==0)p.h(0,"name",o)
p.h(0,"transform",A.wu(a.c))
o=a.d
if(o.length!==0){s=A.i([],t.s)
for(r=o.length,q=0;q<o.length;o.length===r||(0,A.I)(o),++q)s.push(b.$1(o[q]))
p.h(0,"children",s)}o=a.e
if(o.length!==0){s=A.i([],t.bV)
for(r=o.length,q=0;q<o.length;o.length===r||(0,A.I)(o),++q)s.push(A.wo(o[q],b))
p.h(0,"components",s)}o=a.r
if(o!=null)p.h(0,"skin",b.$1(o))
return p},
wu(a){var s,r,q,p,o
A:{if(a instanceof A.fK){s=A.am(["matrix",B.u.e1(a.a.a)],t.N,t.z)
break A}if(a instanceof A.hn){s=a.a.a
r=t.n
q=a.b.a
p=a.c.a
o=t.N
o=A.am(["trs",A.am(["t",A.i([s[0],s[1],s[2]],r),"r",A.i([q[0],q[1],q[2],q[3]],r),"s",A.i([p[0],p[1],p[2]],r)],o,t.q)],o,t.z)
s=o
break A}s=null}return s},
wo(a,b){var s,r,q=t.N,p=A.C(q,t.z)
p.h(0,"type",a.a)
s=a.b
if(s.a!==0){q=A.C(q,t.K)
for(s=new A.aX(s,A.l(s).l("aX<1,2>")).gG(0);s.C();){r=s.d
q.h(0,r.a,A.nK(r.b,b))}p.h(0,"properties",q)}return p},
wt(a,b){var s,r,q,p=A.C(t.N,t.z),o=A.i([],t.s)
for(s=a.b,r=s.length,q=0;q<s.length;s.length===r||(0,A.I)(s),++q)o.push(b.$1(s[q]))
p.h(0,"joints",o)
p.h(0,"inverseBindMatrices",b.$1(a.c))
o=a.d
if(o!=null)p.h(0,"skeleton",b.$1(o))
return p},
wm(a,b){var s,r,q,p,o,n,m=t.N,l=A.C(m,t.z),k=a.b
if(k.length!==0)l.h(0,"name",k)
k=A.i([],t.e2)
for(s=a.c,r=s.length,q=t.jv,p=0;p<s.length;s.length===r||(0,A.I)(s),++p){o=s[p]
n=A.C(m,q)
n.h(0,"target",b.$1(o.a))
n.h(0,"targetName",o.b)
n.h(0,"property",o.c.b)
n.h(0,"timeline",b.$1(o.d))
n.h(0,"keyframes",b.$1(o.e))
k.push(n)}l.h(0,"channels",k)
return l},
wr(a){var s,r
t.U.a(a)
s=A.C(t.N,t.z)
s.h(0,"encoding",a.b.b)
r=a.c
if(r!=null)s.h(0,"layout",r)
r=a.d
if(r!=null)s.h(0,"format",r)
r=a.e
if(r!=null)s.h(0,"width",r)
r=a.f
if(r!=null)s.h(0,"height",r)
s.h(0,"length",a.r)
return s},
nJ:function nJ(a){this.a=a},
nF:function nF(a){this.a=a},
nG:function nG(a){this.a=a},
nH:function nH(a){this.a=a},
nI:function nI(a){this.a=a},
n5:function n5(a){this.a=a},
i2:function i2(a){this.a=a},
av:function av(){},
dZ:function dZ(a){this.a=a},
em:function em(a){this.a=a},
Q:function Q(a){this.a=a},
eD:function eD(a){this.a=a},
dK:function dK(a){this.a=a},
eH:function eH(a){this.a=a},
cU:function cU(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
bK:function bK(a){this.a=a},
fX:function fX(a){this.a=a},
cu:function cu(a){this.a=a},
cv:function cv(a){this.a=a},
lX:function lX(a,b,c,d,e,f,g,h,i,j,k,l){var _=this
_.b=a
_.c=b
_.d=c
_.e=null
_.r=d
_.w=e
_.x=f
_.y=g
_.z=h
_.Q=i
_.as=j
_.at=k
_.ax=l},
uu(a,b,c){var s,r,q
if(c==null)s=new A.R(new Float32Array(3))
else s=c
r=a==null?A.oL():a
if(b==null){q=new A.R(new Float32Array(3))
q.bc(1,1,1)}else q=b
return new A.hn(s,r,q)},
id(a,b){return new A.fd(a,b)},
os(a,b,c,d){return new A.dm(d,b,c==null?A.C(t.N,t.Z):c,a)},
hm:function hm(){},
fK:function fK(a){this.a=a},
hn:function hn(a,b,c){this.a=a
this.b=b
this.c=c},
fd:function fd(a,b){this.a=a
this.b=b},
et:function et(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.r=f},
i6:function i6(a,b){this.a=a
this.b=b},
cb:function cb(){},
cY:function cY(a,b,c,d,e){var _=this
_.b=a
_.c=b
_.e=c
_.r=d
_.a=e},
lE:function lE(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
cF:function cF(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=c
_.a=d},
dm:function dm(a,b,c,d){var _=this
_.b=a
_.c=b
_.d=c
_.a=d},
eB:function eB(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
dX:function dX(a,b){this.a=a
this.b=b},
i_:function i_(a,b,c,d,e){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e},
dY:function dY(a,b,c){this.a=a
this.b=b
this.c=c},
dq:function dq(a,b){this.a=a
this.b=b},
aJ:function aJ(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h},
lZ:function lZ(){},
lB(){var s=new Float32Array(16)
s[0]=1
s[5]=1
s[10]=1
s[15]=1
return new A.aI(s)},
oL(){var s=new Float32Array(4)
s[3]=1
return new A.bU(s)},
j8:function j8(a){this.a=a},
aI:function aI(a){this.a=a},
bU:function bU(a){this.a=a},
eI:function eI(a){this.a=a},
R:function R(a){this.a=a},
jU:function jU(a){this.a=a},
uv(a){throw A.d(A.b7("Uint64List not supported on the web."))},
a7(a,b,c){var s=a.BYTES_PER_ELEMENT
c=A.b6(b,c,B.a.T(a.byteLength,s))
return J.pv(B.d.gu(a),a.byteOffset+b*s,(c-b)*s)},
tY(a,b,c){return J.kr(a,b,c)},
a4(a,b,c){var s=a.BYTES_PER_ELEMENT
c=A.b6(b,c,B.a.T(a.byteLength,s))
return J.U(J.o7(a),a.byteOffset+b*s,(c-b)*s)},
tW(a,b,c){return J.pw(a,b,c)},
tX(a,b,c){return J.o6(a,b,c)},
oi(a,b,c){var s=a.BYTES_PER_ELEMENT,r=(A.b6(b,c,B.a.T(a.byteLength,s))-b)*s
if(B.a.E(r,4)!==0)throw A.d(A.aV("The number of bytes to view must be a multiple of 4"))
return J.o6(B.m.gu(a),a.byteOffset+b*s,B.a.F(r,4))},
qz(a,b,c){return J.aD(a,b,c)},
tG(a,b,c){return J.kq(a,b,c)},
tH(a){return a.mA(0,0,null)},
rE(a){return v.mangledGlobalNames[a]},
yK(a){if(typeof dartPrint=="function"){dartPrint(a)
return}if(typeof console=="object"&&typeof console.log!="undefined"){console.log(a)
return}if(typeof print=="function"){print(a)
return}throw"Unable to print message: "+String(a)},
w_(a,b,c){t._.a(a)
if(A.t(c)>=1)return a.$1(b)
return a.$0()},
cM(a,b){var s,r,q=J.P(a),p=q.gn(a)
b^=4294967295
for(s=0;p>=8;){r=s+1
b=B.G[(b^q.i(a,s))&255]^b>>>8
s=r+1
b=B.G[(b^q.i(a,r))&255]^b>>>8
r=s+1
b=B.G[(b^q.i(a,s))&255]^b>>>8
s=r+1
b=B.G[(b^q.i(a,r))&255]^b>>>8
r=s+1
b=B.G[(b^q.i(a,s))&255]^b>>>8
s=r+1
b=B.G[(b^q.i(a,r))&255]^b>>>8
r=s+1
b=B.G[(b^q.i(a,s))&255]^b>>>8
s=r+1
b=B.G[(b^q.i(a,r))&255]^b>>>8
p-=8}if(p>0)do{r=s+1
b=B.G[(b^q.i(a,s))&255]^b>>>8
if(--p,p>0){s=r
continue}else break}while(!0)
return(b^4294967295)>>>0},
ye(a){var s=a.c.a,r=s[0]*0.2126+s[1]*0.7152+s[2]*0.0722
if(r<=1e-8||a.d<=0)return 0
return a.d/(683*r)},
wg(a,b){var s,r
for(s=a.length,r=0;r<a.length;a.length===s||(0,A.I)(a),++r)b.$1(a[r])},
bc(a,a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=a.c.d,e=a.b,d=e*f,c=new Float32Array(d),b=a.d
if(b!=null){if(b>>>0!==b||b>=a0.length)return A.a(a0,b)
s=a0[b]
r=s.d
if(r==null)r=f*a.a.d
q=s.c+a.e
p=A.a7(a1,0,null)
for(o=a.a,n=o.d,m=a.f,l=0;l<e;++l){k=q+l*r
for(j=l*f,i=0;i<f;++i){h=j+i
g=A.rg(p,k+i*n,o,m)
if(!(h<d))return A.a(c,h)
c[h]=g}}}A.vN(a,a0,a1,c,f)
return c},
rB(a,b,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g=a.c.d,f=a.b,e=f*g,d=new Uint32Array(e),c=a.d
if(c!=null){if(c>>>0!==c||c>=b.length)return A.a(b,c)
s=b[c]
r=s.d
if(r==null)r=g*a.a.d
q=s.c+a.e
p=A.a7(a0,0,null)
for(o=a.a,n=o.d,m=0;m<f;++m){l=q+m*r
for(k=m*g,j=0;j<g;++j){i=k+j
h=A.no(p,l+j*n,o)
if(!(i<e))return A.a(d,i)
d[i]=h}}}A.vO(a,b,a0,d,g)
return d},
vN(a1,a2,a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=a1.x
if(a0==null)return
s=a0.b
r=a2.length
if(!(s>=0&&s<r))return A.a(a2,s)
q=a2[s]
s=a0.e
if(!(s>=0&&s<r))return A.a(a2,s)
p=a2[s]
o=A.a7(a3,0,null)
n=q.c+a0.c
m=p.c+a0.f
s=a0.d
l=s.d
r=a1.a
k=r.d
for(j=a0.a,i=a1.f,h=a1.b,g=0;g<j;++g){f=A.no(o,n+g*l,s)
if(f<0||f>=h)throw A.d(A.M("glTF sparse accessor index "+f+" out of range (accessor count "+h+")",null,null))
e=m+g*a5*k
for(d=f*a5,c=0;c<a5;++c){b=d+c
a=A.rg(o,e+c*k,r,i)
a4.$flags&2&&A.b(a4)
if(!(b>=0&&b<a4.length))return A.a(a4,b)
a4[b]=a}}},
vO(a0,a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=a0.x
if(a==null)return
s=a.b
r=a1.length
if(!(s>=0&&s<r))return A.a(a1,s)
q=a1[s]
s=a.e
if(!(s>=0&&s<r))return A.a(a1,s)
p=a1[s]
o=A.a7(a2,0,null)
n=q.c+a.c
m=p.c+a.f
s=a.d
l=s.d
r=a0.a
k=r.d
for(j=a.a,i=a0.b,h=0;h<j;++h){g=A.no(o,n+h*l,s)
if(g<0||g>=i)throw A.d(A.M("glTF sparse accessor index "+g+" out of range (accessor count "+i+")",null,null))
f=m+h*a4*k
for(e=g*a4,d=0;d<a4;++d){c=e+d
b=A.no(o,f+d*k,r)
a3.$flags&2&&A.b(a3)
if(!(c>=0&&c<a3.length))return A.a(a3,c)
a3[c]=b}}},
rg(a,b,c,d){var s
switch(c.a){case 0:s=a.getInt8(b)
return d?B.c.M(s/127,-1,1):s
case 1:s=a.getUint8(b)
return d?s/255:s
case 2:s=a.getInt16(b,!0)
return d?B.c.M(s/32767,-1,1):s
case 3:s=a.getUint16(b,!0)
return d?s/65535:s
case 4:return a.getUint32(b,!0)
case 5:return a.getFloat32(b,!0)}},
no(a,b,c){switch(c.a){case 0:return a.getInt8(b)
case 1:return a.getUint8(b)
case 2:return a.getInt16(b,!0)
case 3:return a.getUint16(b,!0)
case 4:return a.getUint32(b,!0)
case 5:return B.c.j(a.getFloat32(b,!0))}},
tw(a){switch(a){case 1:case 2:case 11:return 1
case 3:case 4:return 2
case 5:case 6:case 9:return 4
case 7:case 8:case 10:return 8
default:return-1}},
pe(a,b,c,d){var s,r,q
if(a===0)return
s=c.aM()
if(s===0)A.wd(a,b,c,d)
else if(s===1){r=c.aM()
if(r<1||r>18)A.D(A.k("invalid symbol bit length "+r))
q=A.qs(r)
q.hz(c)
if(a>0&&q.c===0)A.D(A.k("no symbols"))
q.c3(c)
q.lF(d,a)}else throw A.d(A.k("unknown symbol coding scheme "+s))},
wd(a,b,c,d){var s,r,q,p,o,n,m=A.qs(5)
m.hz(c)
m.c3(c)
if(a>0&&m.c===0)throw A.d(A.k("no tag symbols"))
c.ea(!1)
for(s=0,r=0;r<a;r+=b){q=m.dU()
for(p=0;p<b;++p,s=o){o=s+1
n=c.dT(q)
d.$flags&2&&A.b(d)
if(!(s>=0&&s<d.length))return A.a(d,s)
d[s]=n}}c.eP()},
rt(a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=a3.length
if(a2<a4*a5*4)throw A.d(A.aV("rgba is too small for "+a4+"x"+a5))
s=B.a.F(a4+4-1,4)
r=B.a.F(a5+4-1,4)
q=new Uint8Array(s*r*16)
p=new Int32Array(64)
for(o=a4-1,n=a5-1,m=0;m<r;++m)for(l=m*s,k=m*4,j=0;j<s;++j){for(i=j*4,h=0;h<4;++h){g=k+h
f=g>n?n:g
for(g=f*a4,e=h*4,d=0;d<4;++d){c=i+d
b=c>o?o:c
a=(g+b)*4
a0=(e+d)*4
if(!(a>=0&&a<a2))return A.a(a3,a)
c=a3[a]
if(!(a0<64))return A.a(p,a0)
p[a0]=c
c=a0+1
a1=a+1
if(!(a1<a2))return A.a(a3,a1)
a1=a3[a1]
if(!(c<64))return A.a(p,c)
p[c]=a1
a1=a0+2
c=a+2
if(!(c<a2))return A.a(a3,c)
c=a3[c]
if(!(a1<64))return A.a(p,a1)
p[a1]=c
c=a0+3
a1=a+3
if(!(a1<a2))return A.a(a3,a1)
a1=a3[a1]
if(!(c<64))return A.a(p,c)
p[c]=a1}}A.wn(p,q,(l+j)*16)}return q},
y_(a1,a2,a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=B.a.F(a2+4-1,4),a0=B.a.F(a3+4-1,4)
if(a1.length<a*a0*16)throw A.d(A.aV("blocks is too small for "+a2+"x"+a3))
s=a2*a3*4
r=new Uint8Array(s)
q=new Int32Array(64)
for(p=0;p<a0;++p)for(o=p*4,n=p*a,m=0;m<a;++m){A.w5(a1,(n+m)*16,q)
for(l=m*4,k=0;k<4;++k){j=o+k
if(j>=a3)break
for(i=k*4,h=j*a2,g=0;g<4;++g){f=l+g
if(f>=a2)continue
e=(i+g)*4
d=(h+f)*4
if(!(e<64))return A.a(q,e)
c=q[e]
if(!(d>=0&&d<s))return A.a(r,d)
r[d]=c
c=d+1
b=e+1
if(!(b<64))return A.a(q,b)
b=q[b]
if(!(c<s))return A.a(r,c)
r[c]=b
b=d+2
c=e+2
if(!(c<64))return A.a(q,c)
c=q[c]
if(!(b<s))return A.a(r,b)
r[b]=c
c=d+3
b=e+3
if(!(b<64))return A.a(q,b)
b=q[b]
if(!(c<s))return A.a(r,c)
r[c]=b}}}return r},
dQ(a){var s
if(a<0)s=0
else s=a>255?255:B.c.cG(a+0.5)
return s},
wn(b6,b7,b8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=new Float64Array(4)
for(s=0;s<16;++s)for(r=s*4,q=0;q<4;++q){p=b5[q]
o=r+q
if(!(o<64))return A.a(b6,o)
o=b6[o]
if(!(q<4))return A.a(b5,q)
b5[q]=p+o}for(q=0;q<4;++q){r=b5[q]
if(!(q<4))return A.a(b5,q)
b5[q]=r/16}for(n=1,m=1,l=1,k=0,j=0;j<8;++j){for(i=0,h=0,g=0,f=0,s=0;s<16;++s){r=s*4
if(!(r<64))return A.a(b6,r)
e=b6[r]-b5[0]
p=r+1
if(!(p<64))return A.a(b6,p)
d=b6[p]-b5[1]
p=r+2
if(!(p<64))return A.a(b6,p)
c=b6[p]-b5[2]
r+=3
if(!(r<64))return A.a(b6,r)
b=b6[r]-b5[3]
a=e*n+d*m+c*l+b*k
i+=a*e
h+=a*d
g+=a*c
f+=a*b}a0=Math.sqrt(i*i+h*h+g*g+f*f)
if(a0<1e-9)break
n=i/a0
m=h/a0
l=g/a0
k=f/a0}for(a1=1/0,a2=-1/0,s=0;s<16;++s){r=s*4
if(!(r<64))return A.a(b6,r)
p=b6[r]
o=b5[0]
a3=r+1
if(!(a3<64))return A.a(b6,a3)
a3=b6[a3]
a4=b5[1]
a5=r+2
if(!(a5<64))return A.a(b6,a5)
a5=b6[a5]
a6=b5[2]
r+=3
if(!(r<64))return A.a(b6,r)
a7=(p-o)*n+(a3-a4)*m+(a5-a6)*l+(b6[r]-b5[3])*k
if(a7<a1)a1=a7
if(a7>a2)a2=a7}a8=new Float64Array(4)
a9=new Float64Array(4)
for(q=0;q<4;++q){b0=[n,m,l,k][q]
r=b5[q]
if(!(q<4))return A.a(a8,q)
a8[q]=r+a1*b0
r=b5[q]
if(!(q<4))return A.a(a9,q)
a9[q]=r+a2*b0}b1=new Int32Array(16)
A.p4(b6,a8,a9,b1)
A.xs(b6,b1,a8,a9)
A.p4(b6,a8,a9,b1)
r=A.dQ(a8[0])
b7.$flags&2&&A.b(b7)
p=b7.length
if(!(b8>=0&&b8<p))return A.a(b7,b8)
b7[b8]=r
r=b8+1
o=A.dQ(a8[1])
b7.$flags&2&&A.b(b7)
if(!(r<p))return A.a(b7,r)
b7[r]=o
o=b8+2
r=A.dQ(a8[2])
b7.$flags&2&&A.b(b7)
if(!(o<p))return A.a(b7,o)
b7[o]=r
r=b8+3
o=A.dQ(a8[3])
b7.$flags&2&&A.b(b7)
if(!(r<p))return A.a(b7,r)
b7[r]=o
o=b8+4
r=A.dQ(a9[0])
b7.$flags&2&&A.b(b7)
if(!(o<p))return A.a(b7,o)
b7[o]=r
r=b8+5
a3=A.dQ(a9[1])
b7.$flags&2&&A.b(b7)
if(!(r<p))return A.a(b7,r)
b7[r]=a3
a3=b8+6
r=A.dQ(a9[2])
b7.$flags&2&&A.b(b7)
if(!(a3<p))return A.a(b7,a3)
b7[a3]=r
r=b8+7
a3=A.dQ(a9[3])
b7.$flags&2&&A.b(b7)
if(!(r<p))return A.a(b7,r)
b7[r]=a3
b2=new Float64Array(4)
b3=new Float64Array(4)
for(q=0;q<4;++q){r=b8+q
if(!(r<p))return A.a(b7,r)
r=b7[r]
if(!(q<4))return A.a(b2,q)
b2[q]=r
r=o+q
if(!(r<p))return A.a(b7,r)
r=b7[r]
if(!(q<4))return A.a(b3,q)
b3[q]=r}A.p4(b6,b2,b3,b1)
for(r=b7.$flags|0,o=b8+8,s=0;s<16;++s){b4=o+(s>>>1)
if((s&1)===0){a3=b1[s]
r&2&&A.b(b7)
if(!(b4<p))return A.a(b7,b4)
b7[b4]=a3}else{if(!(b4<p))return A.a(b7,b4)
a3=b7[b4]
a4=b1[s]
r&2&&A.b(b7)
b7[b4]=(a3|a4<<4)>>>0}}},
w5(a,b,c){var s,r,q,p,o,n,m,l,k,j,i,h,g=a.length
if(!(b>=0&&b<g))return A.a(a,b)
s=a[b]
r=b+1
if(!(r<g))return A.a(a,r)
r=a[r]
q=b+2
if(!(q<g))return A.a(a,q)
q=a[q]
p=b+3
if(!(p<g))return A.a(a,p)
o=[s,r,q,a[p]]
p=b+4
if(!(p<g))return A.a(a,p)
p=a[p]
q=b+5
if(!(q<g))return A.a(a,q)
q=a[q]
r=b+6
if(!(r<g))return A.a(a,r)
r=a[r]
s=b+7
if(!(s<g))return A.a(a,s)
n=[p,q,r,a[s]]
for(s=c.$flags|0,r=b+8,m=0;m<16;++m){q=r+(m>>>1)
if(!(q<g))return A.a(a,q)
l=a[q]
k=(m&1)===0?l&15:l>>>4&15
for(q=15-k,p=m*4,j=0;j<4;++j){i=p+j
h=B.a.F(o[j]*q+n[j]*k+7,15)
s&2&&A.b(c)
if(!(i<64))return A.a(c,i)
c[i]=h}}},
p4(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i,h,g
for(s=d.$flags|0,r=0;r<16;++r){for(q=r*4,p=0,o=1/0,n=0;n<16;++n){m=n/15
for(l=0,k=0;k<4;++k){j=b[k]
i=c[k]
h=q+k
if(!(h<64))return A.a(a,h)
g=j+(i-j)*m-a[h]
l+=g*g}if(l<o){o=l
p=n}}s&2&&A.b(d)
if(!(r<16))return A.a(d,r)
d[r]=p}},
xs(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i,h,g,f
for(s=0,r=0,q=0,p=0;p<16;++p){o=b[p]/15
n=1-o
s+=o*o
r+=n*n
q+=o*n}m=r*s-q*q
if(Math.abs(m)<1e-9)return
for(l=c.$flags|0,k=d.$flags|0,j=0;j<4;++j){for(i=0,h=0,p=0;p<16;++p){o=b[p]/15
g=p*4+j
if(!(g<64))return A.a(a,g)
f=a[g]
i+=o*f
h+=(1-o)*f}l&2&&A.b(c)
if(!(j<4))return A.a(c,j)
c[j]=(s*h-q*i)/m
k&2&&A.b(d)
if(!(j<4))return A.a(d,j)
d[j]=(r*i-q*h)/m}},
y3(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j,i,h,g=b*c*4
if(a.length<g)throw A.d(A.aV("rgba is too small for "+b+"x"+c))
r=3
for(;;){if(!(r<g)){s=!1
break}if(a[r]!==255){s=!0
break}r+=4}q=A.i([A.rt(a,b,c)],t.a)
p=A.y4(b,c)
o=A.y9(a,b,c,d)
for(n=1;n<p;++n){if(!(n<o.length))return A.a(o,n)
m=o[n]
B.b.t(q,A.rt(m.c,m.a,m.b))}g=A.i([],t.iy)
for(l=q.length,k=0;k<q.length;q.length===l||(0,A.I)(q),++k){j=q[k]
i=A.yp(j)
g.push(new A.fI(i,j.length))}h=new DataView(new ArrayBuffer(28))
h.setUint32(0,28,!0)
h.setUint32(4,0,!0)
h.setUint32(8,1572866,!0)
h.setUint8(12,0)
h.setUint8(13,1)
h.setUint8(14,2)
h.setUint8(15,0)
h.setUint8(16,3)
h.setUint8(17,3)
h.setUint8(20,16)
l=J.ak(B.aG.gu(h))
i=A.C(t.N,t.D)
i.h(0,"fsBlockFormat",new Uint8Array(A.A(B.a4.bp("universal/1"))))
i.h(0,"fsSupercompress",new Uint8Array(A.A(B.a4.bp("lz/1"))))
if(s)i.h(0,"fsAlpha",new Uint8Array(A.A(B.a4.bp("1"))))
return A.q9(l,1,i,0,g,0,c,b,B.aX,null,1,0)},
ry(a,b,c){var s=Math.max(1,B.a.k(a,c))
return new A.hK(Math.max(1,B.a.k(b,c)),s)},
y4(a,b){var s,r=a<b?a:b
if(r<1)return 1
s=B.a.gcg(r)-1
return s>0?s:1},
wX(a,b){var s,r,q,p=a.w
if(!(b<p.length))return A.a(p,b)
s=p[b].a
r=a.z.i(0,"fsSupercompress")
if(r==null)return s
if(B.a3.be(r)!=="lz/1")throw A.d(A.au("Unknown supercompression: "+B.a3.be(r)))
q=A.ry(a.c,Math.max(1,a.d),b)
return A.yq(s,B.a.F(q.b+4-1,4)*B.a.F(q.a+4-1,4)*16)},
pc(a,b,c,d,e,f,g,h,i,j,k){var s,r,q,p,o,n,m,l
if(j==null)j=0
if(k==null)k=0
if(i==null)i=b.gaR()
if(h==null)h=b.ga8()
if(e==null)e=a.gaR()<b.gaR()?a.gaR():b.gaR()
if(d==null)d=a.ga8()<b.ga8()?a.ga8():b.ga8()
s=c===B.aj
if(!s&&a.geR())a=a.hy(a.gck())
r=h/d
q=i/e
p=t.p
o=J.aN(d,p)
for(n=0;n<d;++n)o[n]=k+B.c.j(n*r)
m=J.aN(e,p)
for(l=0;l<e;++l)m[l]=j+B.c.j(l*q)
if(s)A.wi(b,a,f,g,e,d,m,o,null,B.bw)
else A.w3(b,a,f,g,e,d,m,o,c,!1,null,B.bw)
return a},
wi(a,b,c,d,e,f,a0,a1,a2,a3){var s,r,q,p,o,n,m,l,k,j,i,h=b.gaR(),g=b.ga8()
for(s=a0.length,r=a1.length,q=null,p=0;p<f;++p)for(o=d+p,n=o>=g,m=0;m<e;++m){l=c+m
if(l>=h||n)continue
if(!(m<s))return A.a(a0,m)
k=a0[m]
if(!(p<r))return A.a(a1,p)
j=a1[p]
i=a.a
q=i==null?null:i.ag(k,j,q)
if(q==null)q=new A.ap()
b.e6(l,o,q)}},
w3(a,b,c,d,e,f,g,h,i,j,a0,a1){var s,r,q,p,o,n,m,l,k
for(s=g.length,r=h.length,q=null,p=0;p<f;++p)for(o=d+p,n=0;n<e;++n){if(!(n<s))return A.a(g,n)
m=g[n]
if(!(p<r))return A.a(h,p)
l=h[p]
k=a.a
q=k==null?null:k.ag(m,l,q)
if(q==null)q=new A.ap()
A.y1(b,c+n,o,q,i,!1,a0,a1)}},
y1(a8,a9,b0,b1,b2,b3,b4,b5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7
if(!a8.hM(a9,b0))return a8
if(b2===B.aj||a8.geR())if(a8.hM(a9,b0)){a8.f2(a9,b0).ak(b1)
return a8}s=b1.gae()
r=b1.gaa()
q=b1.gad()
p=b1.gn(b1)<4?1:b1.gah()
if(p===0)return a8
o=a8.f2(a9,b0)
n=o.gae()
m=o.gaa()
l=o.gad()
k=o.gah()
switch(b2.a){case 0:return a8
case 1:break
case 2:s=Math.max(n,s)
r=Math.max(m,r)
q=Math.max(l,q)
break
case 3:s=1-(1-s)*(1-n)
r=1-(1-r)*(1-m)
q=1-(1-q)*(1-l)
break
case 4:j=p*k
i=1-k
h=1-p
g=s*i+n*h
f=r*i+m*h
e=q*i+l*h
h=B.c.M(p,0.01,1)
i=p<0
d=i?0:1
c=B.c.M(s/h*d,0,0.99)
d=B.c.M(p,0.01,1)
h=i?0:1
b=B.c.M(r/d*h,0,0.99)
h=B.c.M(p,0.01,1)
i=i?0:1
a=B.c.M(q/h*i,0,0.99)
i=n*p
h=m*p
d=l*p
a0=j<s*k+i?0:1
a1=j<r*k+h?0:1
a2=j<q*k+d?0:1
s=(j+g)*(1-a0)+(i/(1-c)+g)*a0
r=(j+f)*(1-a1)+(h/(1-b)+f)*a1
q=(j+e)*(1-a2)+(d/(1-a)+e)*a2
break
case 5:s=n+s
r=m+r
q=l+q
break
case 6:s=Math.min(n,s)
r=Math.min(m,r)
q=Math.min(l,q)
break
case 7:s=n*s
r=m*r
q=l*q
break
case 8:s=s!==0?1-(1-n)/s:0
r=r!==0?1-(1-m)/r:0
q=q!==0?1-(1-l)/q:0
break
case 9:i=1-k
h=1-p
d=s*i
a3=n*h
s=2*n<k?2*s*n+d+a3:p*k-2*(k-n)*(p-s)+d+a3
d=r*i
a3=m*h
r=2*m<k?2*r*m+d+a3:p*k-2*(k-m)*(p-r)+d+a3
i=q*i
h=l*h
q=2*l<k?2*q*l+i+h:p*k-2*(k-l)*(p-q)+i+h
break
case 10:i=k===0
if(i)s=0
else{h=n/k
s=n*(p*h+2*s*(1-h))+s*(1-k)+n*(1-p)}if(i)r=0
else{h=m/k
r=m*(p*h+2*r*(1-h))+r*(1-k)+m*(1-p)}if(i)q=0
else{i=l/k
q=l*(p*i+2*q*(1-i))+q*(1-k)+l*(1-p)}break
case 11:i=2*s
h=1-k
d=1-p
a3=s*h
a4=n*d
s=i<p?i*n+a3+a4:p*k-2*(k-n)*(p-s)+a3+a4
i=2*r
a3=r*h
a4=m*d
r=i<p?i*m+a3+a4:p*k-2*(k-m)*(p-r)+a3+a4
i=2*q
h=q*h
d=l*d
q=i<p?i*l+h+d:p*k-2*(k-l)*(p-q)+h+d
break
case 12:s=Math.abs(s-n)
r=Math.abs(r-m)
q=Math.abs(q-l)
break
case 13:s=n-s
r=m-r
q=l-q
break
case 14:s=s!==0?n/s:0
r=r!==0?m/r:0
q=q!==0?l/q:0
break}a5=1-p
a6=p+k*a5
a7=a6>0?1/a6:0
o.sae((s*p+n*k*a5)*a7)
o.saa((r*p+m*k*a5)*a7)
o.sad((q*p+l*k*a5)*a7)
o.sah(a6)
return a8},
rv(a,b,c,d,e,f,g){var s,r=B.c.M(Math.min(d,e),0,a.gaR()-1),q=B.c.M(Math.min(f,g),0,a.ga8()-1),p=B.c.M(Math.max(d,e),0,a.gaR()-1),o=B.c.M(Math.max(f,g),0,a.ga8()-1),n=a.a.bi(0,r,q,p-r+1,o-q+1)
for(s=n.a;n.C();)s.ak(c)
return a},
tD(a6,a7,a8,a9,b0,b1,b2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4=b2<16384,a5=a8>b0?b0:a8
for(s=1;s<=a5;)s=s<<1>>>0
s=s>>>1
r=s>>>1
q=A.i([0,0],t.t)
for(p=a6.length,o=s,s=r;s>=1;o=s,s=r){n=a7+b1*(b0-o)
m=b1*s
l=b1*o
k=a9*s
j=a9*o
for(i=(a8&s)>>>0!==0,h=a9*(a8-o),g=a7;g<=n;g+=l){f=g+h
for(e=g;e<=f;e+=j){d=e+k
c=e+m
b=c+k
if(a4){if(!(e>=0&&e<p))return A.a(a6,e)
a=a6[e]
if(!(c>=0&&c<p))return A.a(a6,c)
A.fl(a,a6[c],q)
a0=q[0]
a1=q[1]
if(!(d>=0&&d<p))return A.a(a6,d)
a=a6[d]
if(!(b>=0&&b<p))return A.a(a6,b)
A.fl(a,a6[b],q)
a2=q[0]
a3=q[1]
A.fl(a0,a2,q)
a=q[0]
a6.$flags&2&&A.b(a6)
a6[e]=a
a6[d]=q[1]
A.fl(a1,a3,q)
a=q[0]
a6.$flags&2&&A.b(a6)
a6[c]=a
a6[b]=q[1]}else{if(!(e>=0&&e<p))return A.a(a6,e)
a=a6[e]
if(!(c>=0&&c<p))return A.a(a6,c)
A.fm(a,a6[c],q)
a0=q[0]
a1=q[1]
if(!(d>=0&&d<p))return A.a(a6,d)
a=a6[d]
if(!(b>=0&&b<p))return A.a(a6,b)
A.fm(a,a6[b],q)
a2=q[0]
a3=q[1]
A.fm(a0,a2,q)
a=q[0]
a6.$flags&2&&A.b(a6)
a6[e]=a
a6[d]=q[1]
A.fm(a1,a3,q)
a=q[0]
a6.$flags&2&&A.b(a6)
a6[c]=a
a6[b]=q[1]}}if(i){c=e+m
if(a4){if(!(e>=0&&e<p))return A.a(a6,e)
a=a6[e]
if(!(c>=0&&c<p))return A.a(a6,c)
A.fl(a,a6[c],q)
a0=q[0]
a=q[1]
a6.$flags&2&&A.b(a6)
a6[c]=a}else{if(!(e>=0&&e<p))return A.a(a6,e)
a=a6[e]
if(!(c>=0&&c<p))return A.a(a6,c)
A.fm(a,a6[c],q)
a0=q[0]
a=q[1]
a6.$flags&2&&A.b(a6)
a6[c]=a}a6.$flags&2&&A.b(a6)
if(!(e>=0&&e<p))return A.a(a6,e)
a6[e]=a0}}if((b0&s)>>>0!==0){f=g+h
for(e=g;e<=f;e+=j){d=e+k
if(a4){if(!(e>=0&&e<p))return A.a(a6,e)
i=a6[e]
if(!(d>=0&&d<p))return A.a(a6,d)
A.fl(i,a6[d],q)
a0=q[0]
i=q[1]
a6.$flags&2&&A.b(a6)
a6[d]=i}else{if(!(e>=0&&e<p))return A.a(a6,e)
i=a6[e]
if(!(d>=0&&d<p))return A.a(a6,d)
A.fm(i,a6[d],q)
a0=q[0]
i=q[1]
a6.$flags&2&&A.b(a6)
a6[d]=i}a6.$flags&2&&A.b(a6)
if(!(e>=0&&e<p))return A.a(a6,e)
a6[e]=a0}}r=s>>>1}},
fl(a,b,c){var s,r,q,p,o=$.aR()
o.$flags&2&&A.b(o)
o[0]=a
s=$.b2()
if(0>=s.length)return A.a(s,0)
r=s[0]
o[0]=b
q=s[0]
p=r+(q&1)+B.a.k(q,1)
B.b.h(c,0,p)
B.b.h(c,1,p-q)},
fm(a,b,c){var s=a-B.a.k(b,1)&65535
B.b.h(c,1,s)
B.b.h(c,0,b+s-32768&65535)},
y7(a){var s,r,q,p,o,n,m,l,k,j,i,h=null,g=new A.iZ()
if(g.bA(a))return g
s=new A.jq(A.q3())
if(s.bA(a))return s
r=new A.kQ()
r.f=A.B(a,!1,h,0)
r.a=new A.fp(A.i([],t.lM))
if(r.fL())return r
q=new A.mn()
if(q.bA(a))return q
p=new A.m2()
if(p.h4(A.B(a,!1,h,0))!=null)return p
if(A.qq(a).c===943870035)return new A.lQ()
if(A.tC(a))return new A.kN()
o=new A.i5(!1)
if(o.bA(a))return o
n=new A.lM(A.i([],t.s))
if(n.bA(a))return n
m=new A.m0()
l=A.B(a,!1,h,0)
k=m.a=new A.hl(B.aH)
k.ar(l)
if(k.hO())return m
j=new A.lb()
k=A.B(a,!1,h,0)
j.a=k
k=A.pS(k)
j.b=k
if(k!=null)return j
i=new A.lV()
if(i.b3(a)!=null)return i
return h},
hY(a,b){return(a&65535)*b+((a>>>16)*b&65535)*65536>>>0},
vh(a,b,c,d,e,f){A.ve(f,a,b,c,d,e,!0,f)},
vi(a,b,c,d,e,f){A.vf(f,a,b,c,d,e,!0,f)},
vg(a,b,c,d,e,f){A.vd(f,a,b,c,d,e,!0,f)},
eJ(a,b,c,d,e){var s,r,q
for(s=0;s<d;++s){r=J.e(a.a,a.d+s)
q=J.e(b.a,b.d+s)
J.J(c.a,c.d+s,r+q)}},
ve(a,b,c,d,e,f,g,h){var s,r,q=null,p=e*d,o=e+f,n=A.B(a,!1,q,p),m=A.B(h,!1,q,p),l=A.u(m,q,0)
if(e===0){m.h(0,0,J.e(n.a,n.d))
A.eJ(A.u(n,q,1),l,A.u(m,q,1),b-1,!0)
l.d+=d
n.d+=d
m.d+=d
e=1}for(s=-d,r=b-1;e<o;){A.eJ(n,A.u(l,q,s),m,1,!0)
A.eJ(A.u(n,q,1),l,A.u(m,q,1),r,!0);++e
l.d+=d
n.d+=d
m.d+=d}},
vf(a,b,c,d,e,f,g,h){var s=null,r=e*d,q=e+f,p=A.B(a,!1,s,r),o=A.B(h,!1,s,r),n=A.u(o,s,0)
if(e===0){o.h(0,0,J.e(p.a,p.d))
A.eJ(A.u(p,s,1),n,A.u(o,s,1),b-1,!0)
p.d+=d
o.d+=d
e=1}else n.d-=d
while(e<q){A.eJ(p,n,o,b,!0);++e
n.d+=d
p.d+=d
o.d+=d}},
vd(a,b,c,d,e,f,g,h){var s,r,q,p,o,n=null,m=e*d,l=e+f,k=A.B(a,!1,n,m),j=A.B(h,!1,n,m),i=A.u(j,n,0)
if(e===0){j.h(0,0,J.e(k.a,k.d))
A.eJ(A.u(k,n,1),i,A.u(j,n,1),b-1,!0)
i.d+=d
k.d+=d
j.d+=d
e=1}for(s=-d;e<l;){A.eJ(k,A.u(i,n,s),j,1,!0)
for(r=1;r<b;++r){q=r-d
p=J.e(i.a,i.d+(r-1))+J.e(i.a,i.d+q)-J.e(i.a,i.d+(q-1))
if((p&4294967040)>>>0===0)o=p
else o=p<0?0:255
q=J.e(k.a,k.d+r)
J.J(j.a,j.d+r,q+o)}++e
i.d+=d
k.d+=d
j.d+=d}},
nA(a){var s
a=(a&-a)>>>0
s=a!==0?31:32
if((a&65535)!==0)s-=16
if((a&16711935)!==0)s-=8
if((a&252645135)!==0)s-=4
if((a&858993459)!==0)s-=2
return(a&1431655765)!==0?s-1:s},
yT(a){var s
$.ps().h(0,0,a)
s=$.t5()
if(0>=s.length)return A.a(s,0)
return s[0]},
rD(a,b,c,d){return(B.a.M(a,0,255)|B.a.M(b,0,255)<<8|B.a.M(c,0,255)<<16|B.a.M(d,0,255)<<24)>>>0},
bN(a,b,c){var s,r,q,p,o=b.gn(b),n=b.gP(),m=a.gU(),l=m==null?null:m.gP()
if(l==null)l=a.gP()
s=a.gn(a)
if(o===1)b.h(0,0,A.kj(B.c.cG(a.gn(a)>2?a.gaq():a.i(0,0)),l,n))
else if(o<=s)for(r=0;r<o;++r)b.h(0,r,A.kj(a.i(0,r),l,n))
else if(s===2){q=A.kj(a.i(0,0),l,n)
if(o===3){b.h(0,0,q)
b.h(0,1,q)
b.h(0,2,q)}else{c=A.kj(a.i(0,1),l,n)
b.h(0,0,q)
b.h(0,1,q)
b.h(0,2,q)
b.h(0,3,c)}}else{for(r=0;r<s;++r)b.h(0,r,A.kj(a.i(0,r),l,n))
p=s===1?b.i(0,0):0
for(r=s;r<o;++r)b.h(0,r,r===3?c:p)}return b},
pd(a,b,c,d,e){var s,r,q=a.gU(),p=q==null?null:q.gP()
if(p==null)p=a.gP()
q=e==null
s=q?null:e.gP()
c=s==null?c:s
if(c==null)c=a.gP()
s=q?null:e.gn(e)
d=s==null?d:s
if(d==null)d=a.gn(a)
if(b==null)b=0
if(c===p&&d===a.gn(a)){if(q)return a.O()
e.ak(a)
return e}switch(c.a){case 3:if(q)r=new A.c0(new Uint8Array(d))
else r=e
return A.bN(a,r,b)
case 0:return A.bN(a,q?new A.f8(d,0):e,b)
case 1:return A.bN(a,q?new A.fa(d,0):e,b)
case 2:if(q){q=d<3?1:2
r=new A.fc(d,new Uint8Array(q))}else r=e
return A.bN(a,r,b)
case 4:if(q)r=new A.f9(new Uint16Array(d))
else r=e
return A.bN(a,r,b)
case 5:if(q)r=new A.fb(new Uint32Array(d))
else r=e
return A.bN(a,r,b)
case 6:if(q)r=new A.f7(new Int8Array(d))
else r=e
return A.bN(a,r,b)
case 7:if(q)r=new A.f5(new Int16Array(d))
else r=e
return A.bN(a,r,b)
case 8:if(q)r=new A.f6(new Int32Array(d))
else r=e
return A.bN(a,r,b)
case 9:if(q)r=new A.f2(new Uint16Array(d))
else r=e
return A.bN(a,r,b)
case 10:if(q)r=new A.f3(new Float32Array(d))
else r=e
return A.bN(a,r,b)
case 11:if(q)r=new A.f4(new Float64Array(d))
else r=e
return A.bN(a,r,b)}},
aj(a){return 0.299*a.gq()+0.587*a.gB()+0.114*a.gA()},
rq(a,b,c,d,e){var s=1-d/255
B.b.h(e,0,B.c.aV(255*(1-a/255)*s))
B.b.h(e,1,B.c.aV(255*(1-b/255)*s))
B.b.h(e,2,B.c.aV(255*(1-c/255)*s))},
a2(a){var s,r,q,p=$.pq()
p.$flags&2&&A.b(p)
p[0]=a
p=$.t3()
if(0>=p.length)return A.a(p,0)
s=p[0]
if(a===0)return s>>>16
if($.a1==null)A.ab()
r=s>>>23&511
p=$.pM.aT()
if(!(r<p.length))return A.a(p,r)
r=p[r]
if(r!==0){q=s&8388607
return r+(q+4095+(q>>>13&1)>>>13)}return A.tE(s)},
tE(a){var s,r,q=a>>>16&32768,p=(a>>>23&255)-112,o=a&8388607
if(p<=0){if(p<-10)return q
o|=8388608
s=14-p
return(q|B.a.aP(o+(B.a.L(1,s-1)-1)+(B.a.X(o,s)&1),s))>>>0}else if(p===143)if(o===0)return q|31744
else{o=o>>>13
r=o===0?1:0
return q|o|r|31744}else{o=o+4095+(o>>>13&1)
if((o&8388608)!==0){++p
o=0}if(p>30)return q|31744
return(q|p<<10|o>>>13)>>>0}},
ab(){var s,r,q,p,o,n=$.a1
if(n!=null)return n
s=new Uint32Array(65536)
$.a1=J.kq(B.l.gu(s),0,null)
n=new Uint16Array(512)
$.pM.b=n
for(r=0;r<256;++r){q=(r&255)-112
if(q<=0||q>=30){n[r]=0
p=(r|256)>>>0
if(!(p<512))return A.a(n,p)
n[p]=0}else{p=q<<10>>>0
n[r]=p
o=(r|256)>>>0
if(!(o<512))return A.a(n,o)
n[o]=(p|32768)>>>0}}for(r=0;r<65536;++r)s[r]=A.tF(r)
n=$.a1
n.toString
return n},
tF(a){var s,r=a>>>15&1,q=a>>>10&31,p=a&1023
if(q===0)if(p===0)return r<<31>>>0
else{while((p&1024)===0){p=p<<1;--q}++q
p&=4294966271}else if(q===31){s=r<<31
if(p===0)return(s|2139095040)>>>0
else return(s|p<<13|2139095040)>>>0}return(r<<31|q+112<<23|p<<13)>>>0},
nK(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,c=a instanceof A.dZ
if(c)s=a.a
else s=d
if(c)return A.am(["b",s],t.N,t.y)
c=a instanceof A.em
if(c)s=a.a
else s=d
if(c)return A.am(["i",s],t.N,t.p)
c=a instanceof A.Q
if(c)s=a.a
else s=d
if(c)return A.am(["d",s],t.N,t.i)
c=a instanceof A.eD
if(c)s=a.a
else s=d
if(c){r=t.N
return A.am(["s",s],r,r)}c=a instanceof A.dK
if(c)s=a.a
else s=d
if(c){r=s.a
return A.am(["v2",A.i([r[0],r[1]],t.n)],t.N,t.q)}c=a instanceof A.eH
if(c)s=a.a
else s=d
if(c){r=s.a
return A.am(["v3",A.i([r[0],r[1],r[2]],t.n)],t.N,t.q)}r=a instanceof A.cU
q=d
p=d
o=d
if(r){n=a.a
q=a.b
p=a.c
o=a.d}else n=d
if(r)return A.am(["c",A.i([n,q,p,o],t.n)],t.N,t.q)
m=a instanceof A.bK
l=d
k=d
if(m){l=a.a
k=l}if(m){r=t.N
return A.am(["rref",b.$1(k)],r,r)}m=a instanceof A.fX
if(m)k=a.a
else k=d
if(m){r=t.N
return A.am(["nref",b.$1(k)],r,r)}j=a instanceof A.cu
if(j)i=a.a
else i=d
if(j){r=A.i([],t.hf)
for(h=i.length,g=0;g<i.length;i.length===h||(0,A.I)(i),++g)r.push(A.nK(i[g],b))
return A.am(["list",r],t.N,t.ez)}j=a instanceof A.cv
if(j)i=a.a
else i=d
if(j){r=t.N
h=A.C(r,t.K)
for(f=new A.aX(i,A.l(i).l("aX<1,2>")).gG(0);f.C();){e=f.d
h.h(0,e.a,A.nK(e.b,b))}return A.am(["map",h],r,t.lK)}}},B={}
var w=[A,J,B]
var $={}
A.om.prototype={}
J.iJ.prototype={
S(a,b){return a===b},
gI(a){return A.hc(a)},
D(a){return"Instance of '"+A.js(a)+"'"},
gaG(a){return A.bX(A.p7(this))}}
J.iX.prototype={
D(a){return String(a)},
gI(a){return a?519018:218159},
gaG(a){return A.bX(t.y)},
$iT:1,
$ia6:1}
J.fE.prototype={
S(a,b){return null==b},
D(a){return"null"},
gI(a){return 0},
$iT:1}
J.fF.prototype={$iac:1}
J.ct.prototype={
gI(a){return 0},
gaG(a){return B.p8},
D(a){return String(a)}}
J.jp.prototype={}
J.eF.prototype={}
J.c7.prototype={
D(a){var s=a[$.rG()]
if(s==null)s=a[$.pm()]
if(s==null)return this.iw(a)
return"JavaScript function for "+J.cO(s)},
$icX:1}
J.eo.prototype={
gI(a){return 0},
D(a){return String(a)}}
J.ep.prototype={
gI(a){return 0},
D(a){return String(a)}}
J.m.prototype={
dS(a,b){return new A.c_(a,A.ai(a).l("@<1>").aA(b).l("c_<1,2>"))},
t(a,b){A.ai(a).c.a(b)
a.$flags&1&&A.b(a,29)
a.push(b)},
hZ(a,b){var s
a.$flags&1&&A.b(a,"removeAt",1)
s=a.length
if(b>=s)throw A.d(A.qt(b,null))
return a.splice(b,1)[0]},
eI(a,b){var s
A.ai(a).l("f<1>").a(b)
a.$flags&1&&A.b(a,"addAll",2)
if(Array.isArray(b)){this.j_(a,b)
return}for(s=J.aw(b);s.C();)a.push(s.gJ())},
j_(a,b){var s,r
t.C.a(b)
s=b.length
if(s===0)return
if(a===b)throw A.d(A.ax(a))
for(r=0;r<s;++r)a.push(b[r])},
cD(a){a.$flags&1&&A.b(a,"clear","clear")
a.length=0},
cH(a,b,c){var s=A.ai(a)
return new A.af(a,s.aA(c).l("1(2)").a(b),s.l("@<1>").aA(c).l("af<1,2>"))},
i_(a,b){return A.dG(a,0,A.rp(b,"count",t.p),A.ai(a).c)},
bF(a,b){return A.dG(a,b,null,A.ai(a).c)},
hJ(a,b,c){var s,r,q,p=A.ai(a)
p.l("a6(1)").a(b)
p.l("1()?").a(c)
s=a.length
for(r=0;r<s;++r){q=a[r]
if(b.$1(q))return q
if(a.length!==s)throw A.d(A.ax(a))}p=c.$0()
return p},
aK(a,b){if(!(b>=0&&b<a.length))return A.a(a,b)
return a[b]},
aX(a,b,c){if(b<0||b>a.length)throw A.d(A.aO(b,0,a.length,"start",null))
if(c<b||c>a.length)throw A.d(A.aO(c,b,a.length,"end",null))
if(b===c)return A.i([],A.ai(a))
return A.i(a.slice(b,c),A.ai(a))},
dj(a,b,c){A.b6(b,c,a.length)
return A.dG(a,b,c,A.ai(a).c)},
gd0(a){if(a.length>0)return a[0]
throw A.d(A.iU())},
gd3(a){var s=a.length
if(s>0)return a[s-1]
throw A.d(A.iU())},
a1(a,b,c,d,e){var s,r,q,p,o
A.ai(a).l("f<1>").a(d)
a.$flags&2&&A.b(a,5)
A.b6(b,c,a.length)
s=c-b
if(s===0)return
A.bt(e,"skipCount")
if(t.j.b(d)){r=d
q=e}else{r=J.ku(d,e).c0(0,!1)
q=0}p=J.P(r)
if(q+s>p.gn(r))throw A.d(A.q4())
if(q<b)for(o=s-1;o>=0;--o)a[b+o]=p.i(r,q+o)
else for(o=0;o<s;++o)a[b+o]=p.i(r,q+o)},
a_(a,b,c,d){var s
A.ai(a).l("1?").a(d)
a.$flags&2&&A.b(a,"fillRange")
A.b6(b,c,a.length)
for(s=b;s<c;++s)a[s]=d},
eK(a,b){var s,r
A.ai(a).l("a6(1)").a(b)
s=a.length
for(r=0;r<s;++r){if(b.$1(a[r]))return!0
if(a.length!==s)throw A.d(A.ax(a))}return!1},
eQ(a,b){var s,r
A.ai(a).l("a6(1)").a(b)
s=a.length
for(r=0;r<s;++r){if(!b.$1(a[r]))return!1
if(a.length!==s)throw A.d(A.ax(a))}return!0},
e9(a,b){var s,r,q,p,o,n=A.ai(a)
n.l("h(1,1)?").a(b)
a.$flags&2&&A.b(a,"sort")
s=a.length
if(s<2)return
if(b==null)b=J.wI()
if(s===2){r=a[0]
q=a[1]
n=b.$2(r,q)
if(typeof n!=="number")return n.ij()
if(n>0){a[0]=q
a[1]=r}return}p=0
if(n.c.b(null))for(o=0;o<a.length;++o)if(a[o]===void 0){a[o]=null;++p}a.sort(A.xQ(b,2))
if(p>0)this.la(a,p)},
dm(a){return this.e9(a,null)},
la(a,b){var s,r=a.length
for(;s=r-1,r>0;r=s)if(a[s]===null){a[s]=void 0;--b
if(b===0)break}},
a7(a,b){var s
for(s=0;s<a.length;++s)if(J.aT(a[s],b))return!0
return!1},
gR(a){return a.length===0},
gbY(a){return a.length!==0},
D(a){return A.ok(a,"[","]")},
gG(a){return new J.cP(a,a.length,A.ai(a).l("cP<1>"))},
gI(a){return A.hc(a)},
gn(a){return a.length},
sn(a,b){a.$flags&1&&A.b(a,"set length","change the length of")
if(b<0)throw A.d(A.aO(b,0,null,"newLength",null))
if(b>a.length)A.ai(a).c.a(null)
a.length=b},
i(a,b){if(!(b>=0&&b<a.length))throw A.d(A.nD(a,b))
return a[b]},
h(a,b,c){A.ai(a).c.a(c)
a.$flags&2&&A.b(a)
if(!(b>=0&&b<a.length))throw A.d(A.nD(a,b))
a[b]=c},
gaG(a){return A.bX(A.ai(a))},
$iaH:1,
$iF:1,
$if:1,
$iw:1}
J.iV.prototype={
mo(a){var s,r,q
if(!Array.isArray(a))return null
s=a.$flags|0
if((s&4)!==0)r="const, "
else if((s&2)!==0)r="unmodifiable, "
else r=(s&1)!==0?"fixed, ":""
q="Instance of '"+A.js(a)+"'"
if(r==="")return q
return q+" ("+r+"length: "+a.length+")"}}
J.lk.prototype={}
J.cP.prototype={
gJ(){var s=this.d
return s==null?this.$ti.c.a(s):s},
C(){var s,r=this,q=r.a,p=q.length
if(r.b!==p){q=A.I(q)
throw A.d(q)}s=r.c
if(s>=p){r.d=null
return!1}r.d=q[s]
r.c=s+1
return!0},
$iK:1}
J.en.prototype={
aJ(a,b){var s
A.cK(b)
if(a<b)return-1
else if(a>b)return 1
else if(a===b){if(a===0){s=this.geV(b)
if(this.geV(a)===s)return 0
if(this.geV(a))return-1
return 1}return 0}else if(isNaN(a)){if(isNaN(b))return 0
return 1}else return-1},
geV(a){return a===0?1/a<0:a<0},
j(a){var s
if(a>=-2147483648&&a<=2147483647)return a|0
if(isFinite(a)){s=a<0?Math.ceil(a):Math.floor(a)
return s+0}throw A.d(A.b7(""+a+".toInt()"))},
aU(a){var s,r
if(a>=0){if(a<=2147483647){s=a|0
return a===s?s:s+1}}else if(a>=-2147483648)return a|0
r=Math.ceil(a)
if(isFinite(r))return r
throw A.d(A.b7(""+a+".ceil()"))},
cG(a){var s,r
if(a>=0){if(a<=2147483647)return a|0}else if(a>=-2147483648){s=a|0
return a===s?s:s-1}r=Math.floor(a)
if(isFinite(r))return r
throw A.d(A.b7(""+a+".floor()"))},
aV(a){if(a>0){if(a!==1/0)return Math.round(a)}else if(a>-1/0)return 0-Math.round(0-a)
throw A.d(A.b7(""+a+".round()"))},
M(a,b,c){if(this.aJ(b,c)>0)throw A.d(A.cL(b))
if(this.aJ(a,b)<0)return b
if(this.aJ(a,c)>0)return c
return a},
c1(a,b){var s,r,q,p,o
if(b<2||b>36)throw A.d(A.aO(b,2,36,"radix",null))
s=a.toString(b)
r=s.length
q=r-1
if(!(q>=0))return A.a(s,q)
if(s.charCodeAt(q)!==41)return s
p=/^([\da-z]+)(?:\.([\da-z]+))?\(e\+(\d+)\)$/.exec(s)
if(p==null)A.D(A.b7("Unexpected toString result: "+s))
r=p.length
if(1>=r)return A.a(p,1)
s=p[1]
if(3>=r)return A.a(p,3)
o=+p[3]
r=p[2]
if(r!=null){s+=r
o-=r.length}return s+B.n.aw("0",o)},
D(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gI(a){var s,r,q,p,o=a|0
if(a===o)return o&536870911
s=Math.abs(a)
r=Math.log(s)/0.6931471805599453|0
q=Math.pow(2,r)
p=s<1?s/q:q/s
return((p*9007199254740992|0)+(p*3542243181176521|0))*599197+r*1259&536870911},
E(a,b){var s=a%b
if(s===0)return 0
if(s>0)return s
if(b<0)return s-b
else return s+b},
T(a,b){A.cK(b)
if((a|0)===a)if(b>=1||b<-1)return a/b|0
return this.he(a,b)},
F(a,b){return(a|0)===a?a/b|0:this.he(a,b)},
he(a,b){var s=a/b
if(s>=-2147483648&&s<=2147483647)return s|0
if(s>0){if(s!==1/0)return Math.floor(s)}else if(s>-1/0)return Math.ceil(s)
throw A.d(A.b7("Result of truncating division is "+A.y(s)+": "+A.y(a)+" ~/ "+b))},
L(a,b){if(b<0)throw A.d(A.cL(b))
return b>31?0:a<<b>>>0},
N(a,b){return b>31?0:a<<b>>>0},
aP(a,b){var s
if(b<0)throw A.d(A.cL(b))
if(a>0)s=this.Z(a,b)
else{s=b>31?31:b
s=a>>s>>>0}return s},
k(a,b){var s
if(a>0)s=this.Z(a,b)
else{s=b>31?31:b
s=a>>s>>>0}return s},
X(a,b){if(0>b)throw A.d(A.cL(b))
return this.Z(a,b)},
Z(a,b){return b>31?0:a>>>b},
gaG(a){return A.bX(t.H)},
$ibo:1,
$iH:1,
$iq:1}
J.fD.prototype={
a6(a,b){var s=this.L(1,b-1)
return((a&s-1)>>>0)-((a&s)>>>0)},
gcg(a){var s,r=a<0?-a-1:a,q=r
for(s=32;q>=4294967296;){q=this.F(q,4294967296)
s+=32}return s-Math.clz32(q)},
gaG(a){return A.bX(t.p)},
$iT:1,
$ih:1}
J.iY.prototype={
gaG(a){return A.bX(t.i)},
$iT:1}
J.di.prototype={
f9(a,b){var s=b.length
if(s>a.length)return!1
return b===a.substring(0,s)},
dq(a,b,c){return a.substring(b,A.b6(b,c,a.length))},
i4(a){var s,r,q,p=a.trim(),o=p.length
if(o===0)return p
if(0>=o)return A.a(p,0)
if(p.charCodeAt(0)===133){s=J.u1(p,1)
if(s===o)return""}else s=0
r=o-1
if(!(r>=0))return A.a(p,r)
q=p.charCodeAt(r)===133?J.u2(p,r):o
if(s===0&&q===o)return p
return p.substring(s,q)},
aw(a,b){var s,r
if(0>=b)return""
if(b===1||a.length===0)return a
if(b!==b>>>0)throw A.d(B.dB)
for(s=a,r="";;){if((b&1)===1)r=s+r
b=b>>>1
if(b===0)break
s+=s}return r},
a7(a,b){return A.yQ(a,b,0)},
aJ(a,b){var s
A.aQ(b)
if(a===b)s=0
else s=a<b?-1:1
return s},
D(a){return a},
gI(a){var s,r,q
for(s=a.length,r=0,q=0;q<s;++q){r=r+a.charCodeAt(q)&536870911
r=r+((r&524287)<<10)&536870911
r^=r>>6}r=r+((r&67108863)<<3)&536870911
r^=r>>11
return r+((r&16383)<<15)&536870911},
gaG(a){return A.bX(t.N)},
gn(a){return a.length},
$iaH:1,
$iT:1,
$ibo:1,
$iql:1,
$ip:1}
A.k_.prototype={
t(a,b){var s,r,q=this
t.L.a(b)
s=b.length
if(s===0)return
r=q.a+s
if(q.b.length<r)q.fR(r)
B.d.ao(q.b,q.a,r,b)
q.a=r},
cV(a){var s=this,r=s.b,q=s.a
if(r.length===q)s.fR(q)
r=s.b
q=s.a
r.$flags&2&&A.b(r)
if(!(q<r.length))return A.a(r,q)
r[q]=a
s.a=q+1},
fR(a){var s,r,q,p=a*2
if(p<1024)p=1024
else{s=p-1
s|=B.a.k(s,1)
s|=s>>>2
s|=s>>>4
s|=s>>>8
p=((s|s>>>16)>>>0)+1}r=new Uint8Array(p)
q=this.b
B.d.ao(r,0,q.length,q)
this.b=r},
cn(){var s=this
if(s.a===0)return $.hZ()
return new Uint8Array(A.A(J.U(B.d.gu(s.b),s.b.byteOffset,s.a)))},
gn(a){return this.a}}
A.eN.prototype={
t(a,b){t.L.a(b)
B.b.t(this.b,b)
this.a=this.a+b.length},
cV(a){var s=new Uint8Array(1)
s[0]=a
B.b.t(this.b,s);++this.a},
mi(){var s,r,q,p,o,n,m,l=this,k=l.a
if(k===0)return $.hZ()
s=l.b
r=s.length
if(r===1){if(0>=r)return A.a(s,0)
q=s[0]
l.a=0
B.b.cD(s)
return q}q=new Uint8Array(k)
for(p=0,o=0;o<s.length;s.length===r||(0,A.I)(s),++o,p=m){n=s[o]
m=p+n.length
B.d.ao(q,p,m,n)}l.a=0
B.b.cD(s)
return q},
cn(){var s,r,q,p,o,n,m=this.a
if(m===0)return $.hZ()
s=new Uint8Array(m)
for(m=this.b,r=m.length,q=0,p=0;p<m.length;m.length===r||(0,A.I)(m),++p,q=n){o=m[p]
n=q+o.length
B.d.ao(s,q,n,o)}return s},
gn(a){return this.a}}
A.cI.prototype={
gG(a){return new A.f1(J.aw(this.gbU()),A.l(this).l("f1<1,2>"))},
gn(a){return J.bn(this.gbU())},
gR(a){return J.o8(this.gbU())},
gbY(a){return J.py(this.gbU())},
bF(a,b){var s=A.l(this)
return A.i8(J.ku(this.gbU(),b),s.c,s.y[1])},
aK(a,b){return A.l(this).y[1].a(J.ks(this.gbU(),b))},
a7(a,b){return J.te(this.gbU(),b)},
D(a){return J.cO(this.gbU())}}
A.f1.prototype={
C(){return this.a.C()},
gJ(){return this.$ti.y[1].a(this.a.gJ())},
$iK:1}
A.cQ.prototype={
gbU(){return this.a}}
A.hB.prototype={$iF:1}
A.hA.prototype={
i(a,b){return this.$ti.y[1].a(J.e(this.a,b))},
h(a,b,c){var s=this.$ti
J.J(this.a,b,s.c.a(s.y[1].a(c)))},
sn(a,b){J.th(this.a,b)},
t(a,b){var s=this.$ti
J.kp(this.a,s.c.a(s.y[1].a(b)))},
dj(a,b,c){var s=this.$ti
return A.i8(J.tg(this.a,b,c),s.c,s.y[1])},
a1(a,b,c,d,e){var s=this.$ti
J.ti(this.a,b,c,A.i8(s.l("f<2>").a(d),s.y[1],s.c),e)},
ao(a,b,c,d){return this.a1(0,b,c,d,0)},
a_(a,b,c,d){var s=this.$ti
J.bQ(this.a,b,c,s.c.a(s.l("2?").a(d)))},
$iF:1,
$iw:1}
A.c_.prototype={
dS(a,b){return new A.c_(this.a,this.$ti.l("@<1>").aA(b).l("c_<1,2>"))},
gbU(){return this.a}}
A.cR.prototype={
cC(a,b,c){return new A.cR(this.a,this.$ti.l("@<1,2>").aA(b).aA(c).l("cR<1,2,3,4>"))},
W(a){return this.a.W(a)},
i(a,b){return this.$ti.l("4?").a(this.a.i(0,b))},
b7(a,b){this.a.b7(0,new A.kD(this,this.$ti.l("~(3,4)").a(b)))},
gaZ(){var s=this.$ti
return A.i8(this.a.gaZ(),s.c,s.y[2])},
gn(a){var s=this.a
return s.gn(s)},
gR(a){var s=this.a
return s.gR(s)},
gci(){return this.a.gci().cH(0,new A.kC(this),this.$ti.l("Z<3,4>"))}}
A.kD.prototype={
$2(a,b){var s=this.a.$ti
s.c.a(a)
s.y[1].a(b)
this.b.$2(s.y[2].a(a),s.y[3].a(b))},
$S(){return this.a.$ti.l("~(1,2)")}}
A.kC.prototype={
$1(a){var s=this.a.$ti
s.l("Z<1,2>").a(a)
return new A.Z(s.y[2].a(a.a),s.y[3].a(a.b),s.l("Z<3,4>"))},
$S(){return this.a.$ti.l("Z<3,4>(Z<1,2>)")}}
A.eq.prototype={
D(a){return"LateInitializationError: "+this.a}}
A.bC.prototype={
gn(a){return this.a.length},
i(a,b){var s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s.charCodeAt(b)}}
A.lY.prototype={}
A.F.prototype={}
A.a9.prototype={
gG(a){var s=this
return new A.an(s,s.gn(s),A.l(s).l("an<a9.E>"))},
gR(a){return this.gn(this)===0},
a7(a,b){var s,r=this,q=r.gn(r)
for(s=0;s<q;++s){if(J.aT(r.aK(0,s),b))return!0
if(q!==r.gn(r))throw A.d(A.ax(r))}return!1},
hP(a,b){var s,r,q,p=this,o=p.gn(p)
if(b.length!==0){if(o===0)return""
s=A.y(p.aK(0,0))
if(o!==p.gn(p))throw A.d(A.ax(p))
for(r=s,q=1;q<o;++q){r=r+b+A.y(p.aK(0,q))
if(o!==p.gn(p))throw A.d(A.ax(p))}return r.charCodeAt(0)==0?r:r}else{for(q=0,r="";q<o;++q){r+=A.y(p.aK(0,q))
if(o!==p.gn(p))throw A.d(A.ax(p))}return r.charCodeAt(0)==0?r:r}},
lZ(a){return this.hP(0,"")},
cH(a,b,c){var s=A.l(this)
return new A.af(this,s.aA(c).l("1(a9.E)").a(b),s.l("@<a9.E>").aA(c).l("af<1,2>"))},
bF(a,b){return A.dG(this,b,null,A.l(this).l("a9.E"))},
c0(a,b){var s=A.l(this).l("a9.E")
if(b)s=A.v(this,s)
else{s=A.v(this,s)
s.$flags=1
s=s}return s},
e1(a){return this.c0(0,!0)}}
A.hk.prototype={
gk7(){var s=J.bn(this.a),r=this.c
if(r==null||r>s)return s
return r},
glf(){var s=J.bn(this.a),r=this.b
if(r>s)return s
return r},
gn(a){var s,r=J.bn(this.a),q=this.b
if(q>=r)return 0
s=this.c
if(s==null||s>=r)return r-q
return s-q},
aK(a,b){var s=this,r=s.glf()+b
if(b<0||r>=s.gk7())throw A.d(A.lh(b,s.gn(0),s,"index"))
return J.ks(s.a,r)},
bF(a,b){var s,r,q=this
A.bt(b,"count")
s=q.b+b
r=q.c
if(r!=null&&s>=r)return new A.fi(q.$ti.l("fi<1>"))
return A.dG(q.a,s,r,q.$ti.c)},
c0(a,b){var s,r,q,p=this,o=p.b,n=p.a,m=J.P(n),l=m.gn(n),k=p.c
if(k!=null&&k<l)l=k
s=l-o
if(s<=0){n=J.ol(0,p.$ti.c)
return n}r=A.S(s,m.aK(n,o),!1,p.$ti.c)
for(q=1;q<s;++q){B.b.h(r,q,m.aK(n,o+q))
if(m.gn(n)<l)throw A.d(A.ax(p))}return r}}
A.an.prototype={
gJ(){var s=this.d
return s==null?this.$ti.c.a(s):s},
C(){var s,r=this,q=r.a,p=J.P(q),o=p.gn(q)
if(r.b!==o)throw A.d(A.ax(q))
s=r.c
if(s>=o){r.d=null
return!1}r.d=p.aK(q,s);++r.c
return!0},
$iK:1}
A.dl.prototype={
gG(a){return new A.fJ(J.aw(this.a),this.b,A.l(this).l("fJ<1,2>"))},
gn(a){return J.bn(this.a)},
gR(a){return J.o8(this.a)},
aK(a,b){return this.b.$1(J.ks(this.a,b))}}
A.fh.prototype={$iF:1}
A.fJ.prototype={
C(){var s=this,r=s.b
if(r.C()){s.a=s.c.$1(r.gJ())
return!0}s.a=null
return!1},
gJ(){var s=this.a
return s==null?this.$ti.y[1].a(s):s},
$iK:1}
A.af.prototype={
gn(a){return J.bn(this.a)},
aK(a,b){return this.b.$1(J.ks(this.a,b))}}
A.hx.prototype={
gG(a){return new A.hy(J.aw(this.a),this.b,this.$ti.l("hy<1>"))}}
A.hy.prototype={
C(){var s,r
for(s=this.a,r=this.b;s.C();)if(r.$1(s.gJ()))return!0
return!1},
gJ(){return this.a.gJ()},
$iK:1}
A.cc.prototype={
bF(a,b){A.kv(b,"count",t.p)
A.bt(b,"count")
return new A.cc(this.a,this.b+b,A.l(this).l("cc<1>"))},
gG(a){var s=this.a
return new A.hh(s.gG(s),this.b,A.l(this).l("hh<1>"))}}
A.e2.prototype={
gn(a){var s=this.a,r=s.gn(s)-this.b
if(r>=0)return r
return 0},
bF(a,b){A.kv(b,"count",t.p)
A.bt(b,"count")
return new A.e2(this.a,this.b+b,this.$ti)},
$iF:1}
A.hh.prototype={
C(){var s,r
for(s=this.a,r=0;r<this.b;++r)s.C()
this.b=0
return s.C()},
gJ(){return this.a.gJ()},
$iK:1}
A.fi.prototype={
gG(a){return B.du},
gR(a){return!0},
gn(a){return 0},
aK(a,b){throw A.d(A.aO(b,0,0,"index",null))},
a7(a,b){return!1},
bF(a,b){A.bt(b,"count")
return this},
c0(a,b){var s=J.ol(0,this.$ti.c)
return s}}
A.fj.prototype={
C(){return!1},
gJ(){throw A.d(A.iU())},
$iK:1}
A.aa.prototype={
sn(a,b){throw A.d(A.b7("Cannot change the length of a fixed-length list"))},
t(a,b){A.at(a).l("aa.E").a(b)
throw A.d(A.b7("Cannot add to a fixed-length list"))}}
A.bW.prototype={
h(a,b,c){A.l(this).l("bW.E").a(c)
throw A.d(A.b7("Cannot modify an unmodifiable list"))},
sn(a,b){throw A.d(A.b7("Cannot change the length of an unmodifiable list"))},
t(a,b){A.l(this).l("bW.E").a(b)
throw A.d(A.b7("Cannot add to an unmodifiable list"))},
a1(a,b,c,d,e){A.l(this).l("f<bW.E>").a(d)
throw A.d(A.b7("Cannot modify an unmodifiable list"))},
ao(a,b,c,d){return this.a1(0,b,c,d,0)},
a_(a,b,c,d){A.l(this).l("bW.E?").a(d)
throw A.d(A.b7("Cannot modify an unmodifiable list"))}}
A.eG.prototype={}
A.hf.prototype={
gn(a){return J.bn(this.a)},
aK(a,b){var s=this.a,r=J.P(s)
return r.aK(s,r.gn(s)-1-b)}}
A.hV.prototype={}
A.ae.prototype={$r:"+(1,2)",$s:1}
A.eR.prototype={$r:"+bufferData,doc(1,2)",$s:2}
A.hK.prototype={$r:"+height,width(1,2)",$s:3}
A.dP.prototype={$r:"+image,srgb(1,2)",$s:4}
A.eS.prototype={$r:"+inputEnd,outputEnd(1,2)",$s:5}
A.hL.prototype={$r:"+size,table(1,2)",$s:6}
A.hM.prototype={$r:"+height,rgba,width(1,2,3)",$s:7}
A.e0.prototype={
cC(a,b,c){var s=A.l(this)
return A.qe(this,s.c,s.y[1],b,c)},
gR(a){return this.gn(this)===0},
D(a){return A.or(this)},
gci(){return new A.eT(this.lL(),A.l(this).l("eT<Z<1,2>>"))},
lL(){var s=this
return function(){var r=0,q=1,p=[],o,n,m,l,k
return function $async$gci(a,b,c){if(b===1){p.push(c)
r=q}for(;;)switch(r){case 0:o=s.gaZ(),o=o.gG(o),n=A.l(s),m=n.y[1],n=n.l("Z<1,2>")
case 2:if(!o.C()){r=3
break}l=o.gJ()
k=s.i(0,l)
r=4
return a.b=new A.Z(l,k==null?m.a(k):k,n),1
case 4:r=2
break
case 3:return 0
case 1:return a.c=p.at(-1),3}}}},
$iG:1}
A.cV.prototype={
gn(a){return this.b.length},
gfW(){var s=this.$keys
if(s==null){s=Object.keys(this.a)
this.$keys=s}return s},
W(a){if(typeof a!="string")return!1
if("__proto__"===a)return!1
return this.a.hasOwnProperty(a)},
i(a,b){if(!this.W(b))return null
return this.b[this.a[b]]},
b7(a,b){var s,r,q,p
this.$ti.l("~(1,2)").a(b)
s=this.gfW()
r=this.b
for(q=s.length,p=0;p<q;++p)b.$2(s[p],r[p])},
gaZ(){return new A.hD(this.gfW(),this.$ti.l("hD<1>"))}}
A.hD.prototype={
gn(a){return this.a.length},
gR(a){return 0===this.a.length},
gbY(a){return 0!==this.a.length},
gG(a){var s=this.a
return new A.dL(s,s.length,this.$ti.l("dL<1>"))}}
A.dL.prototype={
gJ(){var s=this.d
return s==null?this.$ti.c.a(s):s},
C(){var s=this,r=s.c
if(r>=s.b){s.d=null
return!1}s.d=s.a[r]
s.c=r+1
return!0},
$iK:1}
A.b4.prototype={
cO(){var s=this,r=s.$map
if(r==null){r=new A.fG(s.$ti.l("fG<1,2>"))
A.ru(s.a,r)
s.$map=r}return r},
W(a){return this.cO().W(a)},
i(a,b){return this.cO().i(0,b)},
b7(a,b){this.$ti.l("~(1,2)").a(b)
this.cO().b7(0,b)},
gaZ(){var s=this.cO()
return new A.bF(s,A.l(s).l("bF<1>"))},
gn(a){return this.cO().a}}
A.fe.prototype={}
A.e1.prototype={
gn(a){return this.b},
gR(a){return this.b===0},
gbY(a){return this.b!==0},
gG(a){var s,r=this,q=r.$keys
if(q==null){q=Object.keys(r.a)
r.$keys=q}s=q
return new A.dL(s,s.length,r.$ti.l("dL<1>"))},
a7(a,b){if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.hg.prototype={}
A.m4.prototype={
bP(a){var s,r,q=this,p=new RegExp(q.a).exec(a)
if(p==null)return null
s=Object.create(null)
r=q.b
if(r!==-1)s.arguments=p[r+1]
r=q.c
if(r!==-1)s.argumentsExpr=p[r+1]
r=q.d
if(r!==-1)s.expr=p[r+1]
r=q.e
if(r!==-1)s.method=p[r+1]
r=q.f
if(r!==-1)s.receiver=p[r+1]
return s}}
A.fZ.prototype={
D(a){return"Null check operator used on a null value"}}
A.j1.prototype={
D(a){var s,r=this,q="NoSuchMethodError: method not found: '",p=r.b
if(p==null)return"NoSuchMethodError: "+r.a
s=r.c
if(s==null)return q+p+"' ("+r.a+")"
return q+p+"' on '"+s+"' ("+r.a+")"}}
A.jN.prototype={
D(a){var s=this.a
return s.length===0?"Error":"Error: "+s}}
A.lF.prototype={
D(a){return"Throw of null ('"+(this.a===null?"null":"undefined")+"' from JavaScript)"}}
A.cl.prototype={
D(a){var s=this.constructor,r=s==null?null:s.name
return"Closure '"+A.rF(r==null?"unknown":r)+"'"},
gaG(a){var s=A.pb(this)
return A.bX(s==null?A.at(this):s)},
$icX:1,
gmv(){return this},
$C:"$1",
$R:1,
$D:null}
A.i9.prototype={$C:"$0",$R:0}
A.ia.prototype={$C:"$2",$R:2}
A.jI.prototype={}
A.jH.prototype={
D(a){var s=this.$static_name
if(s==null)return"Closure of unknown static method"
return"Closure '"+A.rF(s)+"'"}}
A.e_.prototype={
S(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.e_))return!1
return this.$_target===b.$_target&&this.a===b.a},
gI(a){return(A.pk(this.a)^A.hc(this.$_target))>>>0},
D(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.js(this.a)+"'")}}
A.jE.prototype={
D(a){return"RuntimeError: "+this.a}}
A.bE.prototype={
gn(a){return this.a},
gR(a){return this.a===0},
gaZ(){return new A.bF(this,A.l(this).l("bF<1>"))},
gci(){return new A.aX(this,A.l(this).l("aX<1,2>"))},
W(a){var s,r
if(typeof a=="string"){s=this.b
if(s==null)return!1
return s[a]!=null}else if(typeof a=="number"&&(a&0x3fffffff)===a){r=this.c
if(r==null)return!1
return r[a]!=null}else return this.lU(a)},
lU(a){var s=this.d
if(s==null)return!1
return this.d2(this.fI(s,a),a)>=0},
i(a,b){var s,r,q,p,o=null
if(typeof b=="string"){s=this.b
if(s==null)return o
r=s[b]
q=r==null?o:r.b
return q}else if(typeof b=="number"&&(b&0x3fffffff)===b){p=this.c
if(p==null)return o
r=p[b]
q=r==null?o:r.b
return q}else return this.lV(b)},
lV(a){var s,r,q=this.d
if(q==null)return null
s=this.fI(q,a)
r=this.d2(s,a)
if(r<0)return null
return s[r].b},
h(a,b,c){var s,r,q=this,p=A.l(q)
p.c.a(b)
p.y[1].a(c)
if(typeof b=="string"){s=q.b
q.fg(s==null?q.b=q.ew():s,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){r=q.c
q.fg(r==null?q.c=q.ew():r,b,c)}else q.lX(b,c)},
lX(a,b){var s,r,q,p,o=this,n=A.l(o)
n.c.a(a)
n.y[1].a(b)
s=o.d
if(s==null)s=o.d=o.ew()
r=o.dX(a)
q=s[r]
if(q==null)s[r]=[o.ex(a,b)]
else{p=o.d2(q,a)
if(p>=0)q[p].b=b
else q.push(o.ex(a,b))}},
d8(a,b){var s,r,q=this,p=A.l(q)
p.c.a(a)
p.l("2()").a(b)
if(q.W(a)){s=q.i(0,a)
return s==null?p.y[1].a(s):s}r=b.$0()
q.h(0,a,r)
return r},
mg(a,b){var s=this
if(typeof b=="string")return s.h8(s.b,b)
else if(typeof b=="number"&&(b&0x3fffffff)===b)return s.h8(s.c,b)
else return s.lW(b)},
lW(a){var s,r,q,p,o=this,n=o.d
if(n==null)return null
s=o.dX(a)
r=n[s]
q=o.d2(r,a)
if(q<0)return null
p=r.splice(q,1)[0]
o.hi(p)
if(r.length===0)delete n[s]
return p.b},
b7(a,b){var s,r,q=this
A.l(q).l("~(1,2)").a(b)
s=q.e
r=q.r
while(s!=null){b.$2(s.a,s.b)
if(r!==q.r)throw A.d(A.ax(q))
s=s.c}},
fg(a,b,c){var s,r=A.l(this)
r.c.a(b)
r.y[1].a(c)
s=a[b]
if(s==null)a[b]=this.ex(b,c)
else s.b=c},
h8(a,b){var s
if(a==null)return null
s=a[b]
if(s==null)return null
this.hi(s)
delete a[b]
return s.b},
fY(){this.r=this.r+1&1073741823},
ex(a,b){var s=this,r=A.l(s),q=new A.lu(r.c.a(a),r.y[1].a(b))
if(s.e==null)s.e=s.f=q
else{r=s.f
r.toString
q.d=r
s.f=r.c=q}++s.a
s.fY()
return q},
hi(a){var s=this,r=a.d,q=a.c
if(r==null)s.e=q
else r.c=q
if(q==null)s.f=r
else q.d=r;--s.a
s.fY()},
dX(a){return J.bz(a)&1073741823},
fI(a,b){return a[this.dX(b)]},
d2(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aT(a[r].a,b))return r
return-1},
D(a){return A.or(this)},
ew(){var s=Object.create(null)
s["<non-identifier-key>"]=s
delete s["<non-identifier-key>"]
return s},
$ioo:1}
A.lu.prototype={}
A.bF.prototype={
gn(a){return this.a.a},
gR(a){return this.a.a===0},
gG(a){var s=this.a
return new A.a3(s,s.r,s.e,this.$ti.l("a3<1>"))},
a7(a,b){return this.a.W(b)}}
A.a3.prototype={
gJ(){return this.d},
C(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.d(A.ax(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.a
r.c=s.c
return!0}},
$iK:1}
A.lv.prototype={
gn(a){return this.a.a},
gR(a){return this.a.a===0},
gG(a){var s=this.a
return new A.c8(s,s.r,s.e,this.$ti.l("c8<1>"))}}
A.c8.prototype={
gJ(){return this.d},
C(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.d(A.ax(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=s.b
r.c=s.c
return!0}},
$iK:1}
A.aX.prototype={
gn(a){return this.a.a},
gR(a){return this.a.a===0},
gG(a){var s=this.a
return new A.dk(s,s.r,s.e,this.$ti.l("dk<1,2>"))}}
A.dk.prototype={
gJ(){var s=this.d
s.toString
return s},
C(){var s,r=this,q=r.a
if(r.b!==q.r)throw A.d(A.ax(q))
s=r.c
if(s==null){r.d=null
return!1}else{r.d=new A.Z(s.a,s.b,r.$ti.l("Z<1,2>"))
r.c=s.c
return!0}},
$iK:1}
A.fG.prototype={
dX(a){return A.xP(a)&1073741823},
d2(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aT(a[r].a,b))return r
return-1}}
A.nV.prototype={
$1(a){return this.a(a)},
$S:15}
A.nW.prototype={
$2(a,b){return this.a(a,b)},
$S:29}
A.nX.prototype={
$1(a){return this.a(A.aQ(a))},
$S:22}
A.b_.prototype={
gaG(a){return A.bX(this.fP())},
fP(){return A.y5(this.$r,this.er())},
D(a){return this.hf(!1)},
hf(a){var s,r,q,p,o,n=this.kb(),m=this.er(),l=(a?"Record ":"")+"("
for(s=n.length,r="",q=0;q<s;++q,r=", "){l+=r
p=n[q]
if(typeof p=="string")l=l+p+": "
if(!(q<m.length))return A.a(m,q)
o=m[q]
l=a?l+A.qo(o):l+A.y(o)}l+=")"
return l.charCodeAt(0)==0?l:l},
kb(){var s,r=this.$s
while($.mJ.length<=r)B.b.t($.mJ,null)
s=$.mJ[r]
if(s==null){s=this.jd()
B.b.h($.mJ,r,s)}return s},
jd(){var s,r,q,p=this.$r,o=p.indexOf("("),n=p.substring(1,o),m=p.substring(o),l=m==="()"?0:m.replace(/[^,]/g,"").length+1,k=t.K,j=J.dh(l,k)
for(s=0;s<l;++s)j[s]=s
if(n!==""){r=n.split(",")
s=r.length
for(q=l;s>0;){--q;--s
B.b.h(j,q,r[s])}}return A.qc(j,k)}}
A.bM.prototype={
er(){return[this.a,this.b]},
S(a,b){if(b==null)return!1
return b instanceof A.bM&&this.$s===b.$s&&J.aT(this.a,b.a)&&J.aT(this.b,b.b)},
gI(a){return A.lG(this.$s,this.a,this.b,B.N)}}
A.eQ.prototype={
er(){return[this.a,this.b,this.c]},
S(a,b){var s=this
if(b==null)return!1
return b instanceof A.eQ&&s.$s===b.$s&&J.aT(s.a,b.a)&&J.aT(s.b,b.b)&&J.aT(s.c,b.c)},
gI(a){var s=this
return A.lG(s.$s,s.a,s.b,s.c)}}
A.jZ.prototype={
aT(){var s=this.b
if(s===this)throw A.d(A.ls(this.a))
return s}}
A.cy.prototype={
ghQ(a){return a.byteLength},
gaG(a){return B.p1},
cW(a,b,c){A.b0(a,b,c)
return c==null?new Uint8Array(a,b):new Uint8Array(a,b,c)},
hu(a){return this.cW(a,0,null)},
hr(a,b,c){A.b0(a,b,c)
return c==null?new Int8Array(a,b):new Int8Array(a,b,c)},
dR(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,2)
return new Uint16Array(a,b,c)},
hs(a){return this.dR(a,0,null)},
hp(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,2)
return new Int16Array(a,b,c)},
ht(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Uint32Array(a,b,c)},
hq(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Int32Array(a,b,c)},
ho(a,b,c){A.b0(a,b,c)
if(c==null)c=B.a.F(a.byteLength-b,4)
return new Float32Array(a,b,c)},
dQ(a,b,c){A.b0(a,b,c)
return c==null?new DataView(a,b):new DataView(a,b,c)},
hn(a){return this.dQ(a,0,null)},
$iT:1,
$icy:1}
A.cx.prototype={$icx:1}
A.fT.prototype={
gu(a){if(((a.$flags|0)&2)!==0)return new A.mO(a.buffer)
else return a.buffer},
ko(a,b,c,d){var s=A.aO(b,0,c,d,null)
throw A.d(s)},
fo(a,b,c,d){if(b>>>0!==b||b>c)this.ko(a,b,c,d)},
$iag:1}
A.mO.prototype={
ghQ(a){return this.a.byteLength},
cW(a,b,c){var s=A.ul(this.a,b,c)
s.$flags=3
return s},
hu(a){return this.cW(0,0,null)},
hr(a,b,c){var s=A.ug(this.a,b,c)
s.$flags=3
return s},
dR(a,b,c){var s=A.ui(this.a,b,c)
s.$flags=3
return s},
hs(a){return this.dR(0,0,null)},
hp(a,b,c){var s=A.ud(this.a,b,c)
s.$flags=3
return s},
ht(a,b,c){var s=A.uk(this.a,b,c)
s.$flags=3
return s},
hq(a,b,c){var s=A.uf(this.a,b,c)
s.$flags=3
return s},
ho(a,b,c){var s=A.uc(this.a,b,c)
s.$flags=3
return s},
dQ(a,b,c){var s=A.ub(this.a,b,c)
s.$flags=3
return s},
hn(a){return this.dQ(0,0,null)}}
A.fN.prototype={
gaG(a){return B.p2},
$iT:1,
$ioa:1}
A.az.prototype={
gn(a){return a.length},
hc(a,b,c,d,e){var s,r,q
t.dO.a(d)
s=a.length
this.fo(a,b,s,"start")
this.fo(a,c,s,"end")
if(b>c)throw A.d(A.aO(b,0,c,null,null))
r=c-b
if(e<0)throw A.d(A.aV(e))
q=d.length
if(q-e<r)throw A.d(A.qw("Not enough elements"))
if(e!==0||q!==r)d=d.subarray(e,e+r)
a.set(d,b)},
$iaH:1,
$ibf:1}
A.cz.prototype={
i(a,b){A.ck(b,a,a.length)
return a[b]},
h(a,b,c){A.r2(c)
a.$flags&2&&A.b(a)
A.ck(b,a,a.length)
a[b]=c},
a1(a,b,c,d,e){t.id.a(d)
a.$flags&2&&A.b(a,5)
if(t.dQ.b(d)){this.hc(a,b,c,d,e)
return}this.fa(a,b,c,d,e)},
ao(a,b,c,d){return this.a1(a,b,c,d,0)},
$iF:1,
$if:1,
$iw:1}
A.bg.prototype={
h(a,b,c){A.t(c)
a.$flags&2&&A.b(a)
A.ck(b,a,a.length)
a[b]=c},
a1(a,b,c,d,e){t.fm.a(d)
a.$flags&2&&A.b(a,5)
if(t.aj.b(d)){this.hc(a,b,c,d,e)
return}this.fa(a,b,c,d,e)},
ao(a,b,c,d){return this.a1(a,b,c,d,0)},
$iF:1,
$if:1,
$iw:1}
A.fO.prototype={
gaG(a){return B.p3},
aX(a,b,c){return new Float32Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$ico:1}
A.fP.prototype={
gaG(a){return B.p4},
aX(a,b,c){return new Float64Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$iof:1}
A.fQ.prototype={
gaG(a){return B.p5},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Int16Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$ilj:1}
A.fR.prototype={
gaG(a){return B.p6},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Int32Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$iel:1}
A.fS.prototype={
gaG(a){return B.p7},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Int8Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$ioj:1}
A.fU.prototype={
gaG(a){return B.pa},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Uint16Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$ioP:1}
A.fV.prototype={
gaG(a){return B.pb},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Uint32Array(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1,
$ibV:1}
A.fW.prototype={
gaG(a){return B.pc},
gn(a){return a.length},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Uint8ClampedArray(a.subarray(b,A.bj(b,c,a.length)))},
$iT:1}
A.dn.prototype={
gaG(a){return B.pd},
gn(a){return a.length},
i(a,b){A.ck(b,a,a.length)
return a[b]},
aX(a,b,c){return new Uint8Array(a.subarray(b,A.bj(b,c,a.length)))},
iu(a,b){return this.aX(a,b,null)},
$iT:1,
$idn:1,
$iaA:1}
A.hF.prototype={}
A.hG.prototype={}
A.hH.prototype={}
A.hI.prototype={}
A.bL.prototype={
l(a){return A.hU(v.typeUniverse,this,a)},
aA(a){return A.qY(v.typeUniverse,this,a)}}
A.k4.prototype={}
A.ke.prototype={
D(a){return A.b1(this.a,null)}}
A.k0.prototype={
D(a){return this.a}}
A.eU.prototype={}
A.hQ.prototype={
gJ(){var s=this.b
return s==null?this.$ti.c.a(s):s},
lb(a,b){var s,r,q
a=A.t(a)
b=b
s=this.a
for(;;)try{r=s(this,a,b)
return r}catch(q){b=q
a=1}},
C(){var s,r,q,p,o=this,n=null,m=0
for(;;){s=o.d
if(s!=null)try{if(s.C()){o.b=s.gJ()
return!0}else o.d=null}catch(r){n=r
m=1
o.d=null}q=o.lb(m,n)
if(1===q)return!0
if(0===q){o.b=null
p=o.e
if(p==null||p.length===0){o.a=A.qS
return!1}if(0>=p.length)return A.a(p,-1)
o.a=p.pop()
m=0
n=null
continue}if(2===q){m=0
n=null
continue}if(3===q){n=o.c
o.c=null
p=o.e
if(p==null||p.length===0){o.b=null
o.a=A.qS
throw n
return!1}if(0>=p.length)return A.a(p,-1)
o.a=p.pop()
m=1
continue}throw A.d(A.qw("sync*"))}return!1},
mz(a){var s,r,q=this
if(a instanceof A.eT){s=a.a()
r=q.e
if(r==null)r=q.e=[]
B.b.t(r,q.a)
q.a=s
return 2}else{q.d=J.aw(a)
return 2}},
$iK:1}
A.eT.prototype={
gG(a){return new A.hQ(this.a(),this.$ti.l("hQ<1>"))}}
A.dM.prototype={
gG(a){var s=this,r=new A.hE(s,s.r,s.$ti.l("hE<1>"))
r.c=s.e
return r},
gn(a){return this.a},
gR(a){return this.a===0},
gbY(a){return this.a!==0},
a7(a,b){var s,r
if(typeof b=="string"&&b!=="__proto__"){s=this.b
if(s==null)return!1
return t.V.a(s[b])!=null}else if(typeof b=="number"&&(b&1073741823)===b){r=this.c
if(r==null)return!1
return t.V.a(r[b])!=null}else return this.jg(b)},
jg(a){var s=this.d
if(s==null)return!1
return this.fH(s[J.bz(a)&1073741823],a)>=0},
t(a,b){var s,r,q=this
q.$ti.c.a(b)
if(typeof b=="string"&&b!=="__proto__"){s=q.b
return q.fp(s==null?q.b=A.p_():s,b)}else if(typeof b=="number"&&(b&1073741823)===b){r=q.c
return q.fp(r==null?q.c=A.p_():r,b)}else return q.iZ(b)},
iZ(a){var s,r,q,p=this
p.$ti.c.a(a)
s=p.d
if(s==null)s=p.d=A.p_()
r=J.bz(a)&1073741823
q=s[r]
if(q==null)s[r]=[p.ef(a)]
else{if(p.fH(q,a)>=0)return!1
q.push(p.ef(a))}return!0},
fp(a,b){this.$ti.c.a(b)
if(t.V.a(a[b])!=null)return!1
a[b]=this.ef(b)
return!0},
ef(a){var s=this,r=new A.k8(s.$ti.c.a(a))
if(s.e==null)s.e=s.f=r
else s.f=s.f.b=r;++s.a
s.r=s.r+1&1073741823
return r},
fH(a,b){var s,r
if(a==null)return-1
s=a.length
for(r=0;r<s;++r)if(J.aT(a[r].a,b))return r
return-1},
$iqa:1}
A.k8.prototype={}
A.hE.prototype={
gJ(){var s=this.d
return s==null?this.$ti.c.a(s):s},
C(){var s=this,r=s.c,q=s.a
if(s.b!==q.r)throw A.d(A.ax(q))
else if(r==null){s.d=null
return!1}else{s.d=s.$ti.l("1?").a(r.a)
s.c=r.b
return!0}},
$iK:1}
A.lw.prototype={
$2(a,b){this.a.h(0,this.b.a(a),this.c.a(b))},
$S:26}
A.x.prototype={
gG(a){return new A.an(a,this.gn(a),A.at(a).l("an<x.E>"))},
aK(a,b){return this.i(a,b)},
gR(a){return this.gn(a)===0},
gbY(a){return!this.gR(a)},
gd0(a){if(this.gn(a)===0)throw A.d(A.iU())
return this.i(a,0)},
gd3(a){if(this.gn(a)===0)throw A.d(A.iU())
return this.i(a,this.gn(a)-1)},
a7(a,b){var s,r=this.gn(a)
for(s=0;s<r;++s){if(J.aT(this.i(a,s),b))return!0
if(r!==this.gn(a))throw A.d(A.ax(a))}return!1},
eQ(a,b){var s,r
A.at(a).l("a6(x.E)").a(b)
s=this.gn(a)
for(r=0;r<s;++r){if(!b.$1(this.i(a,r)))return!1
if(s!==this.gn(a))throw A.d(A.ax(a))}return!0},
cH(a,b,c){var s=A.at(a)
return new A.af(a,s.aA(c).l("1(x.E)").a(b),s.l("@<x.E>").aA(c).l("af<1,2>"))},
bF(a,b){return A.dG(a,b,null,A.at(a).l("x.E"))},
i_(a,b){return A.dG(a,0,A.rp(b,"count",t.p),A.at(a).l("x.E"))},
c0(a,b){var s,r,q,p,o=this
if(o.gR(a)){s=J.iW(0,A.at(a).l("x.E"))
return s}r=o.i(a,0)
q=A.S(o.gn(a),r,!0,A.at(a).l("x.E"))
for(p=1;p<o.gn(a);++p)B.b.h(q,p,o.i(a,p))
return q},
e1(a){return this.c0(a,!0)},
t(a,b){var s
A.at(a).l("x.E").a(b)
s=this.gn(a)
this.sn(a,s+1)
this.h(a,s,b)},
dS(a,b){return new A.c_(a,A.at(a).l("@<x.E>").aA(b).l("c_<1,2>"))},
aX(a,b,c){var s,r=this.gn(a)
A.b6(b,c,r)
s=A.v(this.dj(a,b,c),A.at(a).l("x.E"))
return s},
dj(a,b,c){A.b6(b,c,this.gn(a))
return A.dG(a,b,c,A.at(a).l("x.E"))},
a_(a,b,c,d){var s
A.at(a).l("x.E?").a(d)
A.b6(b,c,this.gn(a))
for(s=b;s<c;++s)this.h(a,s,d)},
a1(a,b,c,d,e){var s,r,q,p,o
A.at(a).l("f<x.E>").a(d)
A.b6(b,c,this.gn(a))
s=c-b
if(s===0)return
A.bt(e,"skipCount")
if(t.j.b(d)){r=e
q=d}else{q=J.ku(d,e).c0(0,!1)
r=0}p=J.P(q)
if(r+s>p.gn(q))throw A.d(A.q4())
if(r<b)for(o=s-1;o>=0;--o)this.h(a,b+o,p.i(q,r+o))
else for(o=0;o<s;++o)this.h(a,b+o,p.i(q,r+o))},
ao(a,b,c,d){return this.a1(a,b,c,d,0)},
lS(a,b){var s
for(s=0;s<this.gn(a);++s)if(J.aT(this.i(a,s),b))return s
return-1},
bT(a,b,c){A.at(a).l("f<x.E>").a(c)
this.ao(a,b,b+c.length,c)},
D(a){return A.ok(a,"[","]")},
$iF:1,
$if:1,
$iw:1}
A.Y.prototype={
cC(a,b,c){var s=A.l(this)
return A.qe(this,s.l("Y.K"),s.l("Y.V"),b,c)},
b7(a,b){var s,r,q,p=A.l(this)
p.l("~(Y.K,Y.V)").a(b)
for(s=this.gaZ(),s=s.gG(s),p=p.l("Y.V");s.C();){r=s.gJ()
q=this.i(0,r)
b.$2(r,q==null?p.a(q):q)}},
gci(){return this.gaZ().cH(0,new A.lz(this),A.l(this).l("Z<Y.K,Y.V>"))},
W(a){return this.gaZ().a7(0,a)},
gn(a){var s=this.gaZ()
return s.gn(s)},
gR(a){var s=this.gaZ()
return s.gR(s)},
D(a){return A.or(this)},
$iG:1}
A.lz.prototype={
$1(a){var s=this.a,r=A.l(s)
r.l("Y.K").a(a)
s=s.i(0,a)
if(s==null)s=r.l("Y.V").a(s)
return new A.Z(a,s,r.l("Z<Y.K,Y.V>"))},
$S(){return A.l(this.a).l("Z<Y.K,Y.V>(Y.K)")}}
A.lA.prototype={
$2(a,b){var s,r=this.a
if(!r.a)this.b.a+=", "
r.a=!1
r=this.b
s=A.y(a)
r.a=(r.a+=s)+": "
s=A.y(b)
r.a+=s},
$S:8}
A.cE.prototype={
gR(a){return this.gn(this)===0},
gbY(a){return this.gn(this)!==0},
D(a){return A.ok(this,"{","}")},
bF(a,b){return A.qv(this,b,A.l(this).c)},
aK(a,b){var s,r
A.bt(b,"index")
s=this.gG(this)
for(r=b;s.C();){if(r===0)return s.gJ();--r}throw A.d(A.lh(b,b-r,this,"index"))},
$iF:1,
$if:1,
$ijG:1}
A.hO.prototype={}
A.k6.prototype={
i(a,b){var s,r=this.b
if(r==null)return this.c.i(0,b)
else if(typeof b!="string")return null
else{s=r[b]
return typeof s=="undefined"?this.jh(b):s}},
gn(a){return this.b==null?this.c.a:this.du().length},
gR(a){return this.gn(0)===0},
gaZ(){if(this.b==null){var s=this.c
return new A.bF(s,A.l(s).l("bF<1>"))}return new A.k7(this)},
W(a){if(this.b==null)return this.c.W(a)
return Object.prototype.hasOwnProperty.call(this.a,a)},
b7(a,b){var s,r,q,p,o=this
t.lc.a(b)
if(o.b==null)return o.c.b7(0,b)
s=o.du()
for(r=0;r<s.length;++r){q=s[r]
p=o.b[q]
if(typeof p=="undefined"){p=A.n_(o.a[q])
o.b[q]=p}b.$2(q,p)
if(s!==o.c)throw A.d(A.ax(o))}},
du(){var s=t.g.a(this.c)
if(s==null)s=this.c=A.i(Object.keys(this.a),t.s)
return s},
jh(a){var s
if(!Object.prototype.hasOwnProperty.call(this.a,a))return null
s=A.n_(this.a[a])
return this.b[a]=s}}
A.k7.prototype={
gn(a){return this.a.gn(0)},
aK(a,b){var s=this.a
if(s.b==null)s=s.gaZ().aK(0,b)
else{s=s.du()
if(!(b>=0&&b<s.length))return A.a(s,b)
s=s[b]}return s},
gG(a){var s=this.a
if(s.b==null){s=s.gaZ()
s=s.gG(s)}else{s=s.du()
s=new J.cP(s,s.length,A.ai(s).l("cP<1>"))}return s},
a7(a,b){return this.a.W(b)}}
A.mQ.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:true})
return s}catch(r){}return null},
$S:9}
A.mP.prototype={
$0(){var s,r
try{s=new TextDecoder("utf-8",{fatal:false})
return s}catch(r){}return null},
$S:9}
A.mM.prototype={
bp(a){var s,r,q,p=a.length,o=A.b6(0,null,p),n=new Uint8Array(o)
for(s=~this.a,r=0;r<o;++r){if(!(r<p))return A.a(a,r)
q=a.charCodeAt(r)
if((q&s)!==0)throw A.d(A.tk(a,"string","Contains invalid characters."))
if(!(r<o))return A.a(n,r)
n[r]=q}return n}}
A.kw.prototype={}
A.mL.prototype={
bp(a){var s,r,q,p,o
t.L.a(a)
s=a.length
r=A.b6(0,null,s)
for(q=~this.b,p=0;p<r;++p){if(!(p<s))return A.a(a,p)
o=a[p]
if((o&q)!==0){if(!this.a)throw A.d(A.M("Invalid value in input: "+o,null,null))
return this.ji(a,0,r)}}return A.eE(a,0,r)},
ji(a,b,c){var s,r,q,p,o
t.L.a(a)
for(s=~this.b,r=a.length,q=b,p="";q<c;++q){if(!(q<r))return A.a(a,q)
o=a[q]
p+=A.ad((o&s)!==0?65533:o)}return p.charCodeAt(0)==0?p:p}}
A.cS.prototype={}
A.ig.prototype={}
A.io.prototype={}
A.fH.prototype={
D(a){var s=A.ip(this.a)
return(this.b!=null?"Converting object to an encodable object failed:":"Converting object did not return an encodable object:")+" "+s}}
A.j3.prototype={
D(a){return"Cyclic error in JSON stringify"}}
A.j2.prototype={
ls(a,b){var s=A.xb(a,this.glI().a)
return s},
hH(a,b){var s=A.vq(a,this.glK().b,null)
return s},
glK(){return B.fj},
glI(){return B.fi}}
A.lp.prototype={}
A.lo.prototype={}
A.mG.prototype={
ia(a){var s,r,q,p,o,n,m=a.length
for(s=this.c,r=0,q=0;q<m;++q){p=a.charCodeAt(q)
if(p>92){if(p>=55296){o=p&64512
if(o===55296){n=q+1
n=!(n<m&&(a.charCodeAt(n)&64512)===56320)}else n=!1
if(!n)if(o===56320){o=q-1
o=!(o>=0&&(a.charCodeAt(o)&64512)===55296)}else o=!1
else o=!0
if(o){if(q>r)s.a+=B.n.dq(a,r,q)
r=q+1
o=A.ad(92)
s.a+=o
o=A.ad(117)
s.a+=o
o=A.ad(100)
s.a+=o
o=p>>>8&15
o=A.ad(o<10?48+o:87+o)
s.a+=o
o=p>>>4&15
o=A.ad(o<10?48+o:87+o)
s.a+=o
o=p&15
o=A.ad(o<10?48+o:87+o)
s.a+=o}}continue}if(p<32){if(q>r)s.a+=B.n.dq(a,r,q)
r=q+1
o=A.ad(92)
s.a+=o
switch(p){case 8:o=A.ad(98)
s.a+=o
break
case 9:o=A.ad(116)
s.a+=o
break
case 10:o=A.ad(110)
s.a+=o
break
case 12:o=A.ad(102)
s.a+=o
break
case 13:o=A.ad(114)
s.a+=o
break
default:o=A.ad(117)
s.a+=o
o=A.ad(48)
s.a=(s.a+=o)+o
o=p>>>4&15
o=A.ad(o<10?48+o:87+o)
s.a+=o
o=p&15
o=A.ad(o<10?48+o:87+o)
s.a+=o
break}}else if(p===34||p===92){if(q>r)s.a+=B.n.dq(a,r,q)
r=q+1
o=A.ad(92)
s.a+=o
o=A.ad(p)
s.a+=o}}if(r===0)s.a+=a
else if(r<m)s.a+=B.n.dq(a,r,m)},
ed(a){var s,r,q,p
for(s=this.a,r=s.length,q=0;q<r;++q){p=s[q]
if(a==null?p==null:a===p)throw A.d(new A.j3(a,null))}B.b.t(s,a)},
e4(a){var s,r,q,p,o=this
if(o.i9(a))return
o.ed(a)
try{s=o.b.$1(a)
if(!o.i9(s)){q=A.q8(a,null,o.gh0())
throw A.d(q)}q=o.a
if(0>=q.length)return A.a(q,-1)
q.pop()}catch(p){r=A.f0(p)
q=A.q8(a,r,o.gh0())
throw A.d(q)}},
i9(a){var s,r,q=this
if(typeof a=="number"){if(!isFinite(a))return!1
q.c.a+=B.c.D(a)
return!0}else if(a===!0){q.c.a+="true"
return!0}else if(a===!1){q.c.a+="false"
return!0}else if(a==null){q.c.a+="null"
return!0}else if(typeof a=="string"){s=q.c
s.a+='"'
q.ia(a)
s.a+='"'
return!0}else if(t.j.b(a)){q.ed(a)
q.ms(a)
s=q.a
if(0>=s.length)return A.a(s,-1)
s.pop()
return!0}else if(t.I.b(a)){q.ed(a)
r=q.mt(a)
s=q.a
if(0>=s.length)return A.a(s,-1)
s.pop()
return r}else return!1},
ms(a){var s,r,q=this.c
q.a+="["
s=J.P(a)
if(s.gbY(a)){this.e4(s.i(a,0))
for(r=1;r<s.gn(a);++r){q.a+=","
this.e4(s.i(a,r))}}q.a+="]"},
mt(a){var s,r,q,p,o,n,m=this,l={}
if(a.gR(a)){m.c.a+="{}"
return!0}s=a.gn(a)*2
r=A.S(s,null,!1,t.X)
q=l.a=0
l.b=!0
a.b7(0,new A.mH(l,r))
if(!l.b)return!1
p=m.c
p.a+="{"
for(o='"';q<s;q+=2,o=',"'){p.a+=o
m.ia(A.aQ(r[q]))
p.a+='":'
n=q+1
if(!(n<s))return A.a(r,n)
m.e4(r[n])}p.a+="}"
return!0}}
A.mH.prototype={
$2(a,b){var s,r
if(typeof a!="string")this.a.b=!1
s=this.b
r=this.a
B.b.h(s,r.a++,a)
B.b.h(s,r.a++,b)},
$S:8}
A.mF.prototype={
gh0(){var s=this.c.a
return s.charCodeAt(0)==0?s:s}}
A.j6.prototype={
be(a){var s
t.L.a(a)
s=B.fm.bp(a)
return s}}
A.lt.prototype={}
A.jP.prototype={
hC(a,b){t.L.a(a)
return(b===!0?B.pf:B.pe).bp(a)},
be(a){return this.hC(a,null)}}
A.m8.prototype={
bp(a){var s,r,q,p=a.length,o=A.b6(0,null,p)
if(o===0)return new Uint8Array(0)
s=new Uint8Array(o*3)
r=new A.mR(s)
if(r.kc(a,0,o)!==o){q=o-1
if(!(q>=0&&q<p))return A.a(a,q)
r.eH()}return B.d.aX(s,0,r.b)}}
A.mR.prototype={
eH(){var s,r=this,q=r.c,p=r.b,o=r.b=p+1
q.$flags&2&&A.b(q)
s=q.length
if(!(p<s))return A.a(q,p)
q[p]=239
p=r.b=o+1
if(!(o<s))return A.a(q,o)
q[o]=191
r.b=p+1
if(!(p<s))return A.a(q,p)
q[p]=189},
li(a,b){var s,r,q,p,o,n=this
if((b&64512)===56320){s=65536+((a&1023)<<10)|b&1023
r=n.c
q=n.b
p=n.b=q+1
r.$flags&2&&A.b(r)
o=r.length
if(!(q<o))return A.a(r,q)
r[q]=s>>>18|240
q=n.b=p+1
if(!(p<o))return A.a(r,p)
r[p]=s>>>12&63|128
p=n.b=q+1
if(!(q<o))return A.a(r,q)
r[q]=s>>>6&63|128
n.b=p+1
if(!(p<o))return A.a(r,p)
r[p]=s&63|128
return!0}else{n.eH()
return!1}},
kc(a,b,c){var s,r,q,p,o,n,m,l,k=this
if(b!==c){s=c-1
if(!(s>=0&&s<a.length))return A.a(a,s)
s=(a.charCodeAt(s)&64512)===55296}else s=!1
if(s)--c
for(s=k.c,r=s.$flags|0,q=s.length,p=a.length,o=b;o<c;++o){if(!(o<p))return A.a(a,o)
n=a.charCodeAt(o)
if(n<=127){m=k.b
if(m>=q)break
k.b=m+1
r&2&&A.b(s)
s[m]=n}else{m=n&64512
if(m===55296){if(k.b+4>q)break
m=o+1
if(!(m<p))return A.a(a,m)
if(k.li(n,a.charCodeAt(m)))o=m}else if(m===56320){if(k.b+3>q)break
k.eH()}else if(n<=2047){m=k.b
l=m+1
if(l>=q)break
k.b=l
r&2&&A.b(s)
if(!(m<q))return A.a(s,m)
s[m]=n>>>6|192
k.b=l+1
s[l]=n&63|128}else{m=k.b
if(m+2>=q)break
l=k.b=m+1
r&2&&A.b(s)
if(!(m<q))return A.a(s,m)
s[m]=n>>>12|224
m=k.b=l+1
if(!(l<q))return A.a(s,l)
s[l]=n>>>6&63|128
k.b=m+1
if(!(m<q))return A.a(s,m)
s[m]=n&63|128}}}return o}}
A.jQ.prototype={
bp(a){return new A.eV(this.a).dv(t.L.a(a),0,null,!0)}}
A.eV.prototype={
dv(a,b,c,d){var s,r,q,p,o,n,m,l=this
t.L.a(a)
s=A.b6(b,c,a.length)
if(b===s)return""
if(a instanceof Uint8Array){r=a
q=r
p=0}else{q=A.vK(a,b,s)
s-=b
p=b
b=0}if(s-b>=15){o=l.a
n=A.vJ(o,q,b,s)
if(n!=null){if(!o)return n
if(n.indexOf("\ufffd")<0)return n}}n=l.ei(q,b,s,!0)
o=l.b
if((o&1)!==0){m=A.vL(o)
l.b=0
throw A.d(A.M(m,a,p+l.c))}return n},
ei(a,b,c,d){var s,r,q=this
if(c-b>1000){s=B.a.F(b+c,2)
r=q.ei(a,b,s,!1)
if((q.b&1)!==0)return r
return r+q.ei(a,s,c,d)}return q.lz(a,b,c,d)},
lz(a,b,a0,a1){var s,r,q,p,o,n,m,l,k=this,j="AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAFFFFFFFFFFFFFFFFGGGGGGGGGGGGGGGGHHHHHHHHHHHHHHHHHHHHHHHHHHHIHHHJEEBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBKCCCCCCCCCCCCDCLONNNMEEEEEEEEEEE",i=" \x000:XECCCCCN:lDb \x000:XECCCCCNvlDb \x000:XECCCCCN:lDb AAAAA\x00\x00\x00\x00\x00AAAAA00000AAAAA:::::AAAAAGG000AAAAA00KKKAAAAAG::::AAAAA:IIIIAAAAA000\x800AAAAA\x00\x00\x00\x00 AAAAA",h=65533,g=k.b,f=k.c,e=new A.cd(""),d=b+1,c=a.length
if(!(b>=0&&b<c))return A.a(a,b)
s=a[b]
A:for(r=k.a;;){for(;;d=o){if(!(s>=0&&s<256))return A.a(j,s)
q=j.charCodeAt(s)&31
f=g<=32?s&61694>>>q:(s&63|f<<6)>>>0
p=g+q
if(!(p>=0&&p<144))return A.a(i,p)
g=i.charCodeAt(p)
if(g===0){p=A.ad(f)
e.a+=p
if(d===a0)break A
break}else if((g&1)!==0){if(r)switch(g){case 69:case 67:p=A.ad(h)
e.a+=p
break
case 65:p=A.ad(h)
e.a+=p;--d
break
default:p=A.ad(h)
e.a=(e.a+=p)+p
break}else{k.b=g
k.c=d-1
return""}g=0}if(d===a0)break A
o=d+1
if(!(d>=0&&d<c))return A.a(a,d)
s=a[d]}o=d+1
if(!(d>=0&&d<c))return A.a(a,d)
s=a[d]
if(s<128){for(;;){if(!(o<a0)){n=a0
break}m=o+1
if(!(o>=0&&o<c))return A.a(a,o)
s=a[o]
if(s>=128){n=m-1
o=m
break}o=m}if(n-d<20)for(l=d;l<n;++l){if(!(l<c))return A.a(a,l)
p=A.ad(a[l])
e.a+=p}else{p=A.eE(a,d,n)
e.a+=p}if(n===a0)break A
d=o}else d=o}if(a1&&g>32)if(r){c=A.ad(h)
e.a+=c}else{k.b=77
k.c=a0
return""}k.b=g
k.c=f
c=e.a
return c.charCodeAt(0)==0?c:c}}
A.ah.prototype={
au(a){var s,r,q=this,p=q.c
if(p===0)return q
s=!q.a
r=q.b
p=A.aP(p,r)
return new A.ah(p===0?!1:s,r,p)},
jZ(a){var s,r,q,p,o,n,m,l=this.c
if(l===0)return $.by()
s=l+a
r=this.b
q=new Uint16Array(s)
for(p=l-1,o=r.length;p>=0;--p){n=p+a
if(!(p<o))return A.a(r,p)
m=r[p]
if(!(n>=0&&n<s))return A.a(q,n)
q[n]=m}o=this.a
n=A.aP(s,q)
return new A.ah(n===0?!1:o,q,n)},
k0(a){var s,r,q,p,o,n,m,l,k=this,j=k.c
if(j===0)return $.by()
s=j-a
if(s<=0)return k.a?$.po():$.by()
r=k.b
q=new Uint16Array(s)
for(p=r.length,o=a;o<j;++o){n=o-a
if(!(o>=0&&o<p))return A.a(r,o)
m=r[o]
if(!(n<s))return A.a(q,n)
q[n]=m}n=k.a
m=A.aP(s,q)
l=new A.ah(m===0?!1:n,q,m)
if(n)for(o=0;o<a;++o){if(!(o<p))return A.a(r,o)
if(r[o]!==0)return l.ac(0,$.bP())}return l},
L(a,b){var s,r,q,p,o,n=this
if(b<0)throw A.d(A.aV("shift-amount must be posititve "+b))
s=n.c
if(s===0)return n
r=B.a.F(b,16)
if(B.a.E(b,16)===0)return n.jZ(r)
q=s+r+1
p=new Uint16Array(q)
A.qJ(n.b,s,b,p)
s=n.a
o=A.aP(q,p)
return new A.ah(o===0?!1:s,p,o)},
aP(a,b){var s,r,q,p,o,n,m,l,k,j=this
if(b<0)throw A.d(A.aV("shift-amount must be posititve "+b))
s=j.c
if(s===0)return j
r=B.a.F(b,16)
q=B.a.E(b,16)
if(q===0)return j.k0(r)
p=s-r
if(p<=0)return j.a?$.po():$.by()
o=j.b
n=new Uint16Array(p)
A.vm(o,s,b,n)
s=j.a
m=A.aP(p,n)
l=new A.ah(m===0?!1:s,n,m)
if(s){s=o.length
if(!(r>=0&&r<s))return A.a(o,r)
if((o[r]&B.a.L(1,q)-1)!==0)return l.ac(0,$.bP())
for(k=0;k<r;++k){if(!(k<s))return A.a(o,k)
if(o[k]!==0)return l.ac(0,$.bP())}}return l},
aJ(a,b){var s,r
t.kg.a(b)
s=this.a
if(s===b.a){r=A.ms(this.b,this.c,b.b,b.c)
return s?0-r:r}return s?-1:1},
dr(a,b){var s,r,q,p=this,o=p.c,n=a.c
if(o<n)return a.dr(p,b)
if(o===0)return $.by()
if(n===0)return p.a===b?p:p.au(0)
s=o+1
r=new Uint16Array(s)
A.vk(p.b,o,a.b,n,r)
q=A.aP(s,r)
return new A.ah(q===0?!1:b,r,q)},
cb(a,b){var s,r,q,p=this,o=p.c
if(o===0)return $.by()
s=a.c
if(s===0)return p.a===b?p:p.au(0)
r=new Uint16Array(o)
A.jY(p.b,o,a.b,s,r)
q=A.aP(o,r)
return new A.ah(q===0?!1:b,r,q)},
iX(a,b){var s,r,q,p,o,n,m,l,k=this.c,j=a.c
k=k<j?k:j
s=this.b
r=a.b
q=new Uint16Array(k)
for(p=s.length,o=r.length,n=0;n<k;++n){if(!(n<p))return A.a(s,n)
m=s[n]
if(!(n<o))return A.a(r,n)
l=r[n]
if(!(n<k))return A.a(q,n)
q[n]=m&l}p=A.aP(k,q)
return new A.ah(!1,q,p)},
iW(a,b){var s,r,q,p,o,n=this.c,m=this.b,l=a.b,k=new Uint16Array(n),j=a.c
if(n<j)j=n
for(s=m.length,r=l.length,q=0;q<j;++q){if(!(q<s))return A.a(m,q)
p=m[q]
if(!(q<r))return A.a(l,q)
o=l[q]
if(!(q<n))return A.a(k,q)
k[q]=p&~o}for(q=j;q<n;++q){if(!(q>=0&&q<s))return A.a(m,q)
r=m[q]
if(!(q<n))return A.a(k,q)
k[q]=r}s=A.aP(n,k)
return new A.ah(!1,k,s)},
iY(a,b){var s,r,q,p,o,n,m,l,k=this.c,j=a.c,i=k>j?k:j,h=this.b,g=a.b,f=new Uint16Array(i)
if(k<j){s=k
r=a}else{s=j
r=this}for(q=h.length,p=g.length,o=0;o<s;++o){if(!(o<q))return A.a(h,o)
n=h[o]
if(!(o<p))return A.a(g,o)
m=g[o]
if(!(o<i))return A.a(f,o)
f[o]=n|m}l=r.b
for(q=l.length,o=s;o<i;++o){if(!(o>=0&&o<q))return A.a(l,o)
p=l[o]
if(!(o<i))return A.a(f,o)
f[o]=p}q=A.aP(i,f)
return new A.ah(q!==0,f,q)},
aW(a,b){var s,r,q,p=this
t.kg.a(b)
if(p.c===0||b.c===0)return $.by()
s=p.a
if(s===b.a){if(s){s=$.bP()
return p.cb(s,!0).iY(b.cb(s,!0),!0).dr(s,!0)}return p.iX(b,!1)}if(s){r=p
q=b}else{r=b
q=p}return q.iW(r.cb($.bP(),!1),!1)},
aj(a,b){var s,r,q=this,p=q.c
if(p===0)return b
s=b.c
if(s===0)return q
r=q.a
if(r===b.a)return q.dr(b,r)
if(A.ms(q.b,p,b.b,s)>=0)return q.cb(b,r)
return b.cb(q,!r)},
ac(a,b){var s,r,q=this,p=q.c
if(p===0)return b.au(0)
s=b.c
if(s===0)return q
r=q.a
if(r!==b.a)return q.dr(b,r)
if(A.ms(q.b,p,b.b,s)>=0)return q.cb(b,r)
return b.cb(q,!r)},
aw(a,b){var s,r,q,p,o,n,m,l=this.c,k=b.c
if(l===0||k===0)return $.by()
s=l+k
r=this.b
q=b.b
p=new Uint16Array(s)
for(o=q.length,n=0;n<k;){if(!(n<o))return A.a(q,n)
A.qK(q[n],r,0,p,n,l);++n}o=this.a!==b.a
m=A.aP(s,p)
return new A.ah(m===0?!1:o,p,m)},
ek(a){var s,r,q,p
if(this.c<a.c)return $.by()
this.fF(a)
s=$.oV.aT()-$.hz.aT()
r=A.oX($.oU.aT(),$.hz.aT(),$.oV.aT(),s)
q=A.aP(s,r)
p=new A.ah(!1,r,q)
return this.a!==a.a&&q>0?p.au(0):p},
l9(a){var s,r,q,p=this
if(p.c<a.c)return p
p.fF(a)
s=A.oX($.oU.aT(),0,$.hz.aT(),$.hz.aT())
r=A.aP($.hz.aT(),s)
q=new A.ah(!1,s,r)
if($.oW.aT()>0)q=q.aP(0,$.oW.aT())
return p.a&&q.c>0?q.au(0):q},
fF(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=this,b=c.c
if(b===$.qG&&a.c===$.qI&&c.b===$.qF&&a.b===$.qH)return
s=a.b
r=a.c
q=r-1
if(!(q>=0&&q<s.length))return A.a(s,q)
p=16-B.a.gcg(s[q])
if(p>0){o=new Uint16Array(r+5)
n=A.qE(s,r,p,o)
m=new Uint16Array(b+5)
l=A.qE(c.b,b,p,m)}else{m=A.oX(c.b,0,b,b+2)
n=r
o=s
l=b}q=n-1
if(!(q>=0&&q<o.length))return A.a(o,q)
k=o[q]
j=l-n
i=new Uint16Array(l)
h=A.oY(o,n,j,i)
g=l+1
q=m.$flags|0
if(A.ms(m,l,i,h)>=0){q&2&&A.b(m)
if(!(l>=0&&l<m.length))return A.a(m,l)
m[l]=1
A.jY(m,g,i,h,m)}else{q&2&&A.b(m)
if(!(l>=0&&l<m.length))return A.a(m,l)
m[l]=0}q=n+2
f=new Uint16Array(q)
if(!(n>=0&&n<q))return A.a(f,n)
f[n]=1
A.jY(f,n+1,o,n,f)
e=l-1
for(q=m.length;j>0;){d=A.vl(k,m,e);--j
A.qK(d,f,0,m,j,n)
if(!(e>=0&&e<q))return A.a(m,e)
if(m[e]<d){h=A.oY(f,n,j,i)
A.jY(m,g,i,h,m)
while(--d,m[e]<d)A.jY(m,g,i,h,m)}--e}$.qF=c.b
$.qG=b
$.qH=s
$.qI=r
$.oU.b=m
$.oV.b=g
$.hz.b=n
$.oW.b=p},
gI(a){var s,r,q,p,o=new A.mt(),n=this.c
if(n===0)return 6707
s=this.a?83585:429689
for(r=this.b,q=r.length,p=0;p<n;++p){if(!(p<q))return A.a(r,p)
s=o.$2(s,r[p])}return new A.mu().$1(s)},
S(a,b){if(b==null)return!1
return b instanceof A.ah&&this.aJ(0,b)===0},
T(a,b){if(b.c===0)throw A.d(B.aO)
return this.ek(b)},
a6(a,b){var s=$.bP(),r=s.L(0,b-1)
return this.aW(0,r.ac(0,s)).ac(0,this.aW(0,r))},
j(a){var s,r,q,p
for(s=this.c-1,r=this.b,q=r.length,p=0;s>=0;--s){if(!(s<q))return A.a(r,s)
p=p*65536+r[s]}return this.a?-p:p},
D(a){var s,r,q,p,o,n=this,m=n.c
if(m===0)return"0"
if(m===1){if(n.a){m=n.b
if(0>=m.length)return A.a(m,0)
return B.a.D(-m[0])}m=n.b
if(0>=m.length)return A.a(m,0)
return B.a.D(m[0])}s=A.i([],t.s)
m=n.a
r=m?n.au(0):n
while(r.c>1){q=$.rW()
if(q.c===0)A.D(B.aO)
p=r.l9(q).D(0)
B.b.t(s,p)
o=p.length
if(o===1)B.b.t(s,"000")
if(o===2)B.b.t(s,"00")
if(o===3)B.b.t(s,"0")
r=r.ek(q)}q=r.b
if(0>=q.length)return A.a(q,0)
B.b.t(s,B.a.D(q[0]))
if(m)B.b.t(s,"-")
return new A.hf(s,t.hF).lZ(0)},
$ikz:1,
$ibo:1}
A.mt.prototype={
$2(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
$S:10}
A.mu.prototype={
$1(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
$S:6}
A.mx.prototype={
D(a){return this.a4()}}
A.a0.prototype={}
A.i0.prototype={
D(a){var s=this.a
if(s!=null)return"Assertion failed: "+A.ip(s)
return"Assertion failed"}}
A.ho.prototype={}
A.bA.prototype={
gem(){return"Invalid argument"+(!this.a?"(s)":"")},
gel(){return""},
D(a){var s=this,r=s.c,q=r==null?"":" ("+r+")",p=s.d,o=p==null?"":": "+A.y(p),n=s.gem()+q+o
if(!s.a)return n
return n+s.gel()+": "+A.ip(s.geT())},
geT(){return this.b}}
A.ca.prototype={
geT(){return A.b8(this.b)},
gem(){return"RangeError"},
gel(){var s,r=this.e,q=this.f
if(r==null)s=q!=null?": Not less than or equal to "+A.y(q):""
else if(q==null)s=": Not greater than or equal to "+A.y(r)
else if(q>r)s=": Not in inclusive range "+A.y(r)+".."+A.y(q)
else s=q<r?": Valid value range is empty":": Only valid value is "+A.y(r)
return s}}
A.iG.prototype={
geT(){return A.t(this.b)},
gem(){return"RangeError"},
gel(){if(A.t(this.b)<0)return": index must not be negative"
var s=this.f
if(s===0)return": no indices are valid"
return": index should be less than "+s},
$ica:1,
gn(a){return this.f}}
A.hp.prototype={
D(a){return"Unsupported operation: "+this.a}}
A.jM.prototype={
D(a){return"UnimplementedError: "+this.a}}
A.eC.prototype={
D(a){return"Bad state: "+this.a}}
A.ie.prototype={
D(a){var s=this.a
if(s==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.ip(s)+"."}}
A.jm.prototype={
D(a){return"Out of Memory"},
$ia0:1}
A.hi.prototype={
D(a){return"Stack Overflow"},
$ia0:1}
A.my.prototype={
D(a){return"Exception: "+this.a}}
A.o.prototype={
D(a){var s=this.a,r=""!==s?"FormatException: "+s:"FormatException",q=this.c
return q!=null?r+(" (at offset "+A.y(q)+")"):r}}
A.iI.prototype={
D(a){return"IntegerDivisionByZeroException"},
$ia0:1}
A.f.prototype={
dS(a,b){return A.i8(this,A.l(this).l("f.E"),b)},
cH(a,b,c){var s=A.l(this)
return A.u8(this,s.aA(c).l("1(f.E)").a(b),s.l("f.E"),c)},
a7(a,b){var s
for(s=this.gG(this);s.C();)if(J.aT(s.gJ(),b))return!0
return!1},
eQ(a,b){var s
A.l(this).l("a6(f.E)").a(b)
for(s=this.gG(this);s.C();)if(!b.$1(s.gJ()))return!1
return!0},
c0(a,b){var s=A.l(this).l("f.E")
if(b)s=A.v(this,s)
else{s=A.v(this,s)
s.$flags=1
s=s}return s},
e1(a){return this.c0(0,!0)},
gn(a){var s,r=this.gG(this)
for(s=0;r.C();)++s
return s},
gR(a){return!this.gG(this).C()},
gbY(a){return!this.gR(this)},
bF(a,b){return A.qv(this,b,A.l(this).l("f.E"))},
aK(a,b){var s,r
A.bt(b,"index")
s=this.gG(this)
for(r=b;s.C();){if(r===0)return s.gJ();--r}throw A.d(A.lh(b,b-r,this,"index"))},
D(a){return A.u_(this,"(",")")}}
A.Z.prototype={
D(a){return"MapEntry("+A.y(this.a)+": "+A.y(this.b)+")"}}
A.fY.prototype={
gI(a){return A.E.prototype.gI.call(this,0)},
D(a){return"null"}}
A.E.prototype={$iE:1,
S(a,b){return this===b},
gI(a){return A.hc(this)},
D(a){return"Instance of '"+A.js(this)+"'"},
gaG(a){return A.yc(this)},
toString(){return this.D(this)}}
A.cd.prototype={
gn(a){return this.a.length},
D(a){var s=this.a
return s.charCodeAt(0)==0?s:s},
$ius:1}
A.mI.prototype={
iV(a){var s,r,q,p,o,n,m,l=this,k=4294967296
do{s=a>>>0
a=B.a.F(a-s,k)
r=a>>>0
a=B.a.F(a-r,k)
q=(~s>>>0)+(s<<21>>>0)
p=q>>>0
r=(~r>>>0)+((r<<21|s>>>11)>>>0)+B.a.F(q-p,k)>>>0
q=((p^(p>>>24|r<<8))>>>0)*265
s=q>>>0
r=((r^r>>>24)>>>0)*265+B.a.F(q-s,k)>>>0
q=((s^(s>>>14|r<<18))>>>0)*21
s=q>>>0
r=((r^r>>>14)>>>0)*21+B.a.F(q-s,k)>>>0
s=(s^(s>>>28|r<<4))>>>0
r=(r^r>>>28)>>>0
q=(s<<31>>>0)+s
p=q>>>0
o=B.a.F(q-p,k)
q=l.a*1037
n=l.a=q>>>0
m=l.b*1037+B.a.F(q-n,k)>>>0
l.b=m
n=(n^p)>>>0
l.a=n
o=(m^r+((r<<31|s>>>1)>>>0)+o>>>0)>>>0
l.b=o}while(a!==0)
if(o===0&&n===0)l.a=23063
l.cv()
l.cv()
l.cv()
l.cv()},
cv(){var s=this,r=s.a,q=4294901760*r,p=q>>>0,o=55905*r,n=o>>>0,m=n+p+s.b
r=m>>>0
s.a=r
s.b=B.a.F(o-n+(q-p)+(m-r),4294967296)>>>0},
dY(a){var s,r,q,p=this
if(a<=0||a>4294967296)throw A.d(A.oM(u.c+a))
s=a-1
if((a&s)===0){p.cv()
return(p.a&s)>>>0}do{p.cv()
r=p.a
q=r%a}while(r-q+a>=4294967296)
return q}}
A.mD.prototype={
iU(){var s=self.crypto
if(s!=null)if(s.getRandomValues!=null)return
throw A.d(A.b7("No source of cryptographically secure random numbers available."))},
dY(a){var s,r,q,p,o,n,m,l
if(a<=0||a>4294967296)throw A.d(A.oM(u.c+a))
if(a>255)if(a>65535)s=a>16777215?4:3
else s=2
else s=1
r=this.a
r.$flags&2&&A.b(r,11)
r.setUint32(0,0,!1)
q=4-s
p=A.t(Math.pow(256,s))
for(o=a-1,n=(a&o)===0;;){crypto.getRandomValues(J.U(B.aG.gu(r),q,s))
m=r.getUint32(0,!1)
if(n)return(m&o)>>>0
l=m%a
if(m-l+a<p)return l}}}
A.mA.prototype={
lJ(a,b,c,d,e){var s,r=a.gn(0)
if(b.a===B.ak){b.af(139)
b.af(31)}else{b.af(31)
b.af(139)}b.af(8)
s=B.a.F(Date.now(),1000)
b.af(0)
b.c8(s)
b.af(0)
b.af(255)
b.c8(A.tu(a,c,b,15).d)
b.c8(r)}}
A.la.prototype={
iD(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=a.length
for(s=0;s<f;++s){r=a[s]
if(r>g.b)g.b=r
if(r<g.c)g.c=r}r=g.b
q=B.a.L(1,r)
p=g.a=new Uint32Array(q)
for(o=1,n=0,m=2;o<=r;){for(l=o<<16,s=0;s<f;++s)if(a[s]===o){for(k=n,j=0,i=0;i<o;++i){j=(j<<1|k&1)>>>0
k=k>>>1}for(h=(l|s)>>>0,i=j;i<q;i+=m){if(!(i>=0))return A.a(p,i)
p[i]=h}++n}++o
n=n<<1>>>0
m=m<<1>>>0}}}
A.mp.prototype={}
A.mT.prototype={
lE(a,b,c,d){var s,r,q,p,o,n,m=null
for(;;){s=a.c
r=a.d
r===$&&A.c()
if(!(s<r))break
r=a.b
if((r==null?0:r.length-s)<2)return!1
r.toString
q=a.c=s+1
p=r.length
if(!(s>=0&&s<p))return A.a(r,s)
o=r[s]
a.c=q+1
if(!(q>=0&&q<p))return A.a(r,q)
n=r[q]
if((o&8)!==8)return!1
if(B.a.E(o*256+n,31)!==0)return!1
if((n>>>5&1)!==0){a.m()
return!1}if(m!=null)b.i7(m)
s=new A.ev(new Uint8Array(32768),B.T)
new A.li(a,s).kl()
m=J.U(B.d.gu(s.c),s.c.byteOffset,s.b)
a.m()}if(m!=null)b.i7(m)
return!0}}
A.mq.prototype={}
A.eO.prototype={
a4(){return"_DeflateFlushMode."+this.b}}
A.kG.prototype={
km(a,b){var s,r,q,p,o=this,n=!0
if(b>=9)if(b<=15)n=a>9
if(n)return!1
s=o.kh(a)
if(s==null)return!1
$.bR.b=s
n=new Uint16Array(1146)
o.p1=n
r=new Uint16Array(122)
o.p2=r
q=new Uint16Array(78)
o.p3=q
o.as=b
p=o.Q=B.a.N(1,b)
o.at=p-1
o.db=15
o.cy=32768
o.dx=32767
o.dy=5
o.ax=new Uint8Array(p*2)
o.ch=new Uint16Array(p)
o.CW=new Uint16Array(32768)
o.y1=16384
o.f=new Uint8Array(65536)
o.r=65536
o.bM=16384
o.xr=49152
o.k4=a
o.w=o.x=o.ok=0
o.c=113
o.d=0
p=o.p4
p.a=n
p.c=$.t_()
p=o.R8
p.a=r
p.c=$.rZ()
p=o.RG
p.a=q
p.c=$.rY()
o.bf=o.aQ=0
o.bX=8
o.fT()
o.ay=2*o.Q
B.r.a_(o.CW,0,o.cy,0)
o.k2=o.fr=o.id=0
o.fx=o.k3=2
o.cx=o.go=0
return!0},
jU(a){var s,r,q,p,o=this,n=o.x
n===$&&A.c()
if(n!==0)o.eo()
n=o.a
s=n.c
n=n.d
n===$&&A.c()
r=!0
if(s>=n){n=o.k2
n===$&&A.c()
if(n===0)n=a!==B.aJ&&o.c!==666
else n=r}else n=r
if(n){switch($.bR.aT().e){case 0:q=o.jX(a)
break
case 1:q=o.jV(a)
break
case 2:q=o.jW(a)
break
default:q=-1
break}n=q===2
if(n||q===3)o.c=666
if(q===0||n)return 0
if(q===1){if(a===B.pj){o.aH(2,3)
o.cA(256,B.aw)
o.hv()
n=o.bX
n===$&&A.c()
s=o.bf
s===$&&A.c()
if(1+n+10-s<9){o.aH(2,3)
o.cA(256,B.aw)
o.hv()}o.bX=7}else{o.hg(0,0,!1)
if(a===B.pk){n=o.cy
n===$&&A.c()
s=o.CW
p=0
for(;p<n;++p){s===$&&A.c()
s.$flags&2&&A.b(s)
if(!(p<s.length))return A.a(s,p)
s[p]=0}}}o.eo()}}if(a!==B.ai)return 0
return 1},
fT(){var s=this,r=s.p1
r===$&&A.c()
B.r.a_(r,0,572,0)
r=s.p2
r===$&&A.c()
B.r.a_(r,0,60,0)
r=s.p3
r===$&&A.c()
B.r.a_(r,0,38,0)
r=s.p1
r.$flags&2&&A.b(r)
r[512]=1
s.y2=s.cj=s.aL=s.bN=0},
eB(a,b){var s,r,q,p,o,n,m=this.ry
if(!(b>=0&&b<573))return A.a(m,b)
s=m[b]
r=b<<1>>>0
q=m.$flags|0
p=this.x2
for(;;){o=this.to
o===$&&A.c()
if(!(r<=o))break
if(r<o){o=r+1
if(!(o>=0&&o<573))return A.a(m,o)
o=m[o]
if(!(r>=0&&r<573))return A.a(m,r)
o=A.pJ(a,o,m[r],p)}else o=!1
if(o)++r
if(!(r>=0&&r<573))return A.a(m,r)
if(A.pJ(a,s,m[r],p))break
o=m[r]
q&2&&A.b(m)
if(!(b>=0&&b<573))return A.a(m,b)
m[b]=o
n=r<<1>>>0
b=r
r=n}q&2&&A.b(m)
if(!(b>=0&&b<573))return A.a(m,b)
m[b]=s},
h9(a,b){var s,r,q,p,o,n,m,l,k,j,i,h=a.length
if(1>=h)return A.a(a,1)
s=a[1]
if(s===0){r=138
q=3}else{r=7
q=4}p=(b+1)*2+1
a.$flags&2&&A.b(a)
if(!(p>=0&&p<h))return A.a(a,p)
a[p]=65535
for(p=this.p3,o=0,n=-1,m=0;o<=b;s=k){++o
l=o*2+1
if(!(l<h))return A.a(a,l)
k=a[l];++m
if(m<r&&s===k)continue
else{j=3
if(m<q){p===$&&A.c()
l=s*2
if(!(l<78))return A.a(p,l)
i=p[l]
p.$flags&2&&A.b(p)
p[l]=i+m}else if(s!==0){if(s!==n){p===$&&A.c()
l=s*2
if(!(l<78))return A.a(p,l)
i=p[l]
p.$flags&2&&A.b(p)
p[l]=i+1}p===$&&A.c()
l=p[32]
p.$flags&2&&A.b(p)
p[32]=l+1}else if(m<=10){p===$&&A.c()
l=p[34]
p.$flags&2&&A.b(p)
p[34]=l+1}else{p===$&&A.c()
l=p[36]
p.$flags&2&&A.b(p)
p[36]=l+1}}if(k===0){q=j
r=138}else if(s===k){q=j
r=6}else{r=7
q=4}n=s
m=0}},
j6(){var s,r,q=this,p=q.p1
p===$&&A.c()
s=q.p4.b
s===$&&A.c()
q.h9(p,s)
s=q.p2
s===$&&A.c()
p=q.R8.b
p===$&&A.c()
q.h9(s,p)
q.RG.ec(q)
for(p=q.p3,r=18;r>=3;--r){p===$&&A.c()
s=B.aD[r]*2+1
if(!(s<78))return A.a(p,s)
if(p[s]!==0)break}p=q.aL
p===$&&A.c()
q.aL=p+(3*(r+1)+5+5+4)
return r},
ld(a,b,c){var s,r,q,p,o=this
o.aH(a-257,5)
s=b-1
o.aH(s,5)
o.aH(c-4,4)
for(r=0;r<c;++r){q=o.p3
q===$&&A.c()
if(!(r<19))return A.a(B.aD,r)
p=B.aD[r]*2+1
if(!(p<78))return A.a(q,p)
o.aH(q[p],3)}q=o.p1
q===$&&A.c()
o.ha(q,a-1)
q=o.p2
q===$&&A.c()
o.ha(q,s)},
ha(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=a.length
if(1>=e)return A.a(a,1)
s=a[1]
if(s===0){r=138
q=3}else{r=7
q=4}for(p=t.L,o=0,n=-1,m=0;o<=b;s=k){++o
l=o*2+1
if(!(l<e))return A.a(a,l)
k=a[l];++m
if(m<r&&s===k)continue
else{j=3
if(m<q){l=s*2
i=l+1
do{h=f.p3
h===$&&A.c()
p.a(h)
if(!(l<78))return A.a(h,l)
g=h[l]
if(!(i<78))return A.a(h,i)
f.aH(g&65535,h[i]&65535)}while(--m,m!==0)}else if(s!==0){if(s!==n){l=f.p3
l===$&&A.c()
p.a(l)
i=s*2
if(!(i<78))return A.a(l,i)
h=l[i];++i
if(!(i<78))return A.a(l,i)
f.aH(h&65535,l[i]&65535);--m}l=f.p3
l===$&&A.c()
p.a(l)
f.aH(l[32]&65535,l[33]&65535)
f.aH(m-3,2)}else{l=f.p3
if(m<=10){l===$&&A.c()
p.a(l)
f.aH(l[34]&65535,l[35]&65535)
f.aH(m-3,3)}else{l===$&&A.c()
p.a(l)
f.aH(l[36]&65535,l[37]&65535)
f.aH(m-11,7)}}}if(k===0){q=j
r=138}else if(s===k){q=j
r=6}else{r=7
q=4}n=s
m=0}},
kL(a,b,c){var s,r,q=this
if(c===0)return
s=q.f
s===$&&A.c()
r=q.x
r===$&&A.c()
B.d.a1(s,r,r+c,a,b)
q.x=q.x+c},
bn(a){var s,r=this.f
r===$&&A.c()
s=this.x
s===$&&A.c()
this.x=s+1
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a},
cA(a,b){var s,r,q
t.L.a(b)
s=a*2
r=b.length
if(!(s<r))return A.a(b,s)
q=b[s];++s
if(!(s<r))return A.a(b,s)
this.aH(q&65535,b[s]&65535)},
aH(a,b){var s,r=this,q=r.bf
q===$&&A.c()
s=r.aQ
if(q>16-b){s===$&&A.c()
q=r.aQ=(s|B.a.L(a,q)&65535)>>>0
r.bn(q)
r.bn(A.bb(q,8))
r.aQ=A.bb(a,16-r.bf)
r.bf=r.bf+(b-16)}else{s===$&&A.c()
r.aQ=(s|B.a.L(a,q)&65535)>>>0
r.bf=q+b}},
cU(a,b){var s,r,q,p,o,n=this,m=n.f
m===$&&A.c()
s=n.bM
s===$&&A.c()
r=n.y2
r===$&&A.c()
r=s+r*2
s=A.bb(a,8)
m.$flags&2&&A.b(m)
if(!(r<m.length))return A.a(m,r)
m[r]=s
s=n.f
r=n.bM
m=n.y2
r=r+m*2+1
s.$flags&2&&A.b(s)
q=s.length
if(!(r<q))return A.a(s,r)
s[r]=a
r=n.xr
r===$&&A.c()
r+=m
if(!(r<q))return A.a(s,r)
s[r]=b
n.y2=m+1
if(a===0){m=n.p1
m===$&&A.c()
s=b*2
if(!(s>=0&&s<1146))return A.a(m,s)
r=m[s]
m.$flags&2&&A.b(m)
m[s]=r+1}else{m=n.cj
m===$&&A.c()
n.cj=m+1
m=n.p1
m===$&&A.c()
if(!(b>=0&&b<256))return A.a(B.b8,b)
s=(B.b8[b]+256+1)*2
if(!(s<1146))return A.a(m,s)
r=m[s]
m.$flags&2&&A.b(m)
m[s]=r+1
r=n.p2
r===$&&A.c()
s=A.qO(a-1)*2
if(!(s<122))return A.a(r,s)
m=r[s]
r.$flags&2&&A.b(r)
r[s]=m+1}m=n.y2
if((m&8191)===0){s=n.k4
s===$&&A.c()
s=s>2}else s=!1
if(s){p=m*8
m=n.id
m===$&&A.c()
s=n.fr
s===$&&A.c()
for(r=n.p2,o=0;o<30;++o){r===$&&A.c()
q=o*2
if(!(q<122))return A.a(r,q)
p+=r[q]*(5+B.aa[o])}p=A.bb(p,3)
r=n.cj
r===$&&A.c()
q=n.y2
if(r<q/2&&p<(m-s)/2)return!0
m=q}s=n.y1
s===$&&A.c()
return m===s-1},
fq(a,b){var s,r,q,p,o,n,m,l,k=this,j=t.L
j.a(a)
j.a(b)
j=k.y2
j===$&&A.c()
if(j!==0){s=0
do{j=k.f
j===$&&A.c()
r=k.bM
r===$&&A.c()
r+=s*2
q=j.length
if(!(r<q))return A.a(j,r)
p=j[r];++r
if(!(r<q))return A.a(j,r)
o=p<<8&65280|j[r]&255
r=k.xr
r===$&&A.c()
r+=s
if(!(r<q))return A.a(j,r)
n=j[r]&255;++s
if(o===0)k.cA(n,a)
else{m=B.b8[n]
k.cA(m+256+1,a)
if(!(m<29))return A.a(B.b2,m)
l=B.b2[m]
if(l!==0)k.aH(n-B.h3[m],l);--o
m=A.qO(o)
k.cA(m,b)
if(!(m<30))return A.a(B.aa,m)
l=B.aa[m]
if(l!==0)k.aH(o-B.ix[m],l)}}while(s<k.y2)}k.cA(256,a)
if(513>=a.length)return A.a(a,513)
k.bX=a[513]},
io(){var s,r,q,p,o
for(s=this.p1,r=0,q=0;r<7;){s===$&&A.c()
p=r*2
if(!(p<1146))return A.a(s,p)
q+=s[p];++r}for(o=0;r<128;){s===$&&A.c()
p=r*2
if(!(p<1146))return A.a(s,p)
o+=s[p];++r}while(r<256){s===$&&A.c()
p=r*2
if(!(p<1146))return A.a(s,p)
q+=s[p];++r}this.y=q>A.bb(o,2)?0:1},
hv(){var s=this,r=s.bf
r===$&&A.c()
if(r===16){r=s.aQ
r===$&&A.c()
s.bn(r)
s.bn(A.bb(r,8))
s.bf=s.aQ=0}else if(r>=8){r=s.aQ
r===$&&A.c()
s.bn(r)
s.aQ=A.bb(s.aQ,8)
s.bf=s.bf-8}},
fk(){var s=this,r=s.bf
r===$&&A.c()
if(r>8){r=s.aQ
r===$&&A.c()
s.bn(r)
s.bn(A.bb(r,8))}else if(r>0){r=s.aQ
r===$&&A.c()
s.bn(r)}s.bf=s.aQ=0},
c4(a){var s,r,q,p,o,n=this,m=n.fr
m===$&&A.c()
if(m>=0)s=m
else s=-1
r=n.id
r===$&&A.c()
m=r-m
r=n.k4
r===$&&A.c()
if(r>0){if(n.y===2)n.io()
n.p4.ec(n)
n.R8.ec(n)
q=n.j6()
r=n.aL
r===$&&A.c()
p=A.bb(r+3+7,3)
r=n.bN
r===$&&A.c()
o=A.bb(r+3+7,3)
if(o<=p)p=o}else{o=m+5
p=o
q=0}if(m+4<=p&&s!==-1)n.hg(s,m,a)
else if(o===p){n.aH(2+(a?1:0),3)
n.fq(B.aw,B.ch)}else{n.aH(4+(a?1:0),3)
m=n.p4.b
m===$&&A.c()
s=n.R8.b
s===$&&A.c()
n.ld(m+1,s+1,q+1)
s=n.p1
s===$&&A.c()
m=n.p2
m===$&&A.c()
n.fq(s,m)}n.fT()
if(a)n.fk()
n.fr=n.id
n.eo()},
jX(a){var s,r,q,p,o,n=this,m=n.r
m===$&&A.c()
s=m-5
s=65535>s?s:65535
for(m=a===B.aJ;;){r=n.k2
r===$&&A.c()
if(r<=1){n.en()
r=n.k2
q=r===0
if(q&&m)return 0
if(q)break}q=n.id
q===$&&A.c()
r=n.id=q+r
n.k2=0
q=n.fr
q===$&&A.c()
p=q+s
if(r>=p){n.k2=r-p
n.id=p
n.c4(!1)}r=n.id
q=n.fr
o=n.Q
o===$&&A.c()
if(r-q>=o-262)n.c4(!1)}m=a===B.ai
n.c4(m)
return m?3:1},
hg(a,b,c){var s,r=this
r.aH(c?1:0,3)
r.fk()
r.bX=8
r.bn(b)
r.bn(A.bb(b,8))
s=(~b>>>0)+65536&65535
r.bn(s)
r.bn(A.bb(s,8))
s=r.ax
s===$&&A.c()
r.kL(s,a,b)},
en(){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=h.a
do{s=h.ay
s===$&&A.c()
r=h.k2
r===$&&A.c()
q=h.id
q===$&&A.c()
p=s-r-q
if(p===0&&q===0&&r===0){s=h.Q
s===$&&A.c()
p=s}else{s=h.Q
s===$&&A.c()
if(q>=s+s-262){r=h.ax
r===$&&A.c()
B.d.a1(r,0,s,r,s)
s=h.k1
o=h.Q
h.k1=s-o
h.id=h.id-o
s=h.fr
s===$&&A.c()
h.fr=s-o
s=h.cy
s===$&&A.c()
r=h.CW
r===$&&A.c()
q=r.length
n=r.$flags|0
m=s
l=m
do{--m
if(!(m>=0&&m<q))return A.a(r,m)
k=r[m]&65535
s=k>=o?k-o:0
n&2&&A.b(r)
r[m]=s}while(--l,l!==0)
s=h.ch
s===$&&A.c()
r=s.length
q=s.$flags|0
m=o
l=m
do{--m
if(!(m>=0&&m<r))return A.a(s,m)
k=s[m]&65535
n=k>=o?k-o:0
q&2&&A.b(s)
s[m]=n}while(--l,l!==0)
p+=o}}s=g.c
r=g.d
r===$&&A.c()
if(s>=r)return
s=h.ax
s===$&&A.c()
l=h.kO(s,h.id+h.k2,p)
s=h.k2=h.k2+l
if(s>=3){r=h.ax
q=h.id
n=r.length
if(q>>>0!==q||q>=n)return A.a(r,q)
j=r[q]&255
h.cx=j
i=h.dy
i===$&&A.c()
i=B.a.L(j,i);++q
if(!(q<n))return A.a(r,q)
q=r[q]
r=h.dx
r===$&&A.c()
h.cx=((i^q&255)&r)>>>0}}while(s<262&&!(g.c>=g.d))},
jV(a){var s,r,q,p,o,n,m,l,k,j,i,h=this
for(s=a===B.aJ,r=$.bR.a,q=0;;){p=h.k2
p===$&&A.c()
if(p<262){h.en()
p=h.k2
if(p<262&&s)return 0
if(p===0)break}if(p>=3){p=h.cx
p===$&&A.c()
o=h.dy
o===$&&A.c()
o=B.a.L(p,o)
p=h.ax
p===$&&A.c()
n=h.id
n===$&&A.c()
m=n+2
if(!(m>=0&&m<p.length))return A.a(p,m)
m=p[m]
p=h.dx
p===$&&A.c()
p=((o^m&255)&p)>>>0
h.cx=p
m=h.CW
m===$&&A.c()
if(!(p<m.length))return A.a(m,p)
o=m[p]
q=o&65535
l=h.ch
l===$&&A.c()
k=h.at
k===$&&A.c()
k=(n&k)>>>0
l.$flags&2&&A.b(l)
if(!(k>=0&&k<l.length))return A.a(l,k)
l[k]=o
m.$flags&2&&A.b(m)
m[p]=n}if(q!==0){p=h.id
p===$&&A.c()
o=h.Q
o===$&&A.c()
o=(p-q&65535)<=o-262
p=o}else p=!1
if(p){p=h.ok
p===$&&A.c()
if(p!==2)h.fx=h.fX(q)}p=h.fx
p===$&&A.c()
o=h.id
if(p>=3){o===$&&A.c()
j=h.cU(o-h.k1,p-3)
p=h.k2
o=h.fx
p-=o
h.k2=p
n=$.bR.b
if(n===$.bR)A.D(A.ls(r))
if(o<=n.b&&p>=3){p=h.fx=o-1
do{o=h.id=h.id+1
n=h.cx
n===$&&A.c()
m=h.dy
m===$&&A.c()
m=B.a.L(n,m)
n=h.ax
n===$&&A.c()
l=o+2
if(!(l>=0&&l<n.length))return A.a(n,l)
l=n[l]
n=h.dx
n===$&&A.c()
n=((m^l&255)&n)>>>0
h.cx=n
l=h.CW
l===$&&A.c()
if(!(n<l.length))return A.a(l,n)
m=l[n]
q=m&65535
k=h.ch
k===$&&A.c()
i=h.at
i===$&&A.c()
i=(o&i)>>>0
k.$flags&2&&A.b(k)
if(!(i>=0&&i<k.length))return A.a(k,i)
k[i]=m
l.$flags&2&&A.b(l)
l[n]=o}while(p=h.fx=p-1,p!==0)
h.id=o+1}else{p=h.id=h.id+o
h.fx=0
o=h.ax
o===$&&A.c()
n=o.length
if(!(p>=0&&p<n))return A.a(o,p)
m=o[p]&255
h.cx=m
l=h.dy
l===$&&A.c()
l=B.a.L(m,l);++p
if(!(p<n))return A.a(o,p)
p=o[p]
o=h.dx
o===$&&A.c()
h.cx=((l^p&255)&o)>>>0}}else{p=h.ax
p===$&&A.c()
o===$&&A.c()
if(!(o>=0&&o<p.length))return A.a(p,o)
j=h.cU(0,p[o]&255)
h.k2=h.k2-1
h.id=h.id+1}if(j)h.c4(!1)}s=a===B.ai
h.c4(s)
return s?3:1},
jW(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(s=a===B.aJ,r=$.bR.a,q=0;;){p=g.k2
p===$&&A.c()
if(p<262){g.en()
p=g.k2
if(p<262&&s)return 0
if(p===0)break}if(p>=3){p=g.cx
p===$&&A.c()
o=g.dy
o===$&&A.c()
o=B.a.L(p,o)
p=g.ax
p===$&&A.c()
n=g.id
n===$&&A.c()
m=n+2
if(!(m>=0&&m<p.length))return A.a(p,m)
m=p[m]
p=g.dx
p===$&&A.c()
p=((o^m&255)&p)>>>0
g.cx=p
m=g.CW
m===$&&A.c()
if(!(p<m.length))return A.a(m,p)
o=m[p]
q=o&65535
l=g.ch
l===$&&A.c()
k=g.at
k===$&&A.c()
k=(n&k)>>>0
l.$flags&2&&A.b(l)
if(!(k>=0&&k<l.length))return A.a(l,k)
l[k]=o
m.$flags&2&&A.b(m)
m[p]=n}p=g.fx
p===$&&A.c()
g.k3=p
g.fy=g.k1
g.fx=2
o=!1
if(q!==0){n=$.bR.b
if(n===$.bR)A.D(A.ls(r))
if(p<n.b){p=g.id
p===$&&A.c()
o=g.Q
o===$&&A.c()
o=(p-q&65535)<=o-262
p=o}else p=o}else p=o
o=2
if(p){p=g.ok
p===$&&A.c()
if(p!==2){p=g.fX(q)
g.fx=p}else p=o
n=!1
if(p<=5)if(g.ok!==1){if(p===3){n=g.id
n===$&&A.c()
n=n-g.k1>4096}}else n=!0
if(n){g.fx=2
p=o}}else p=o
o=g.k3
if(o>=3&&p<=o){p=g.id
p===$&&A.c()
j=p+g.k2-3
i=g.cU(p-1-g.fy,o-3)
o=g.k2
p=g.k3
g.k2=o-(p-1)
p=g.k3=p-2
do{o=g.id=g.id+1
if(o<=j){n=g.cx
n===$&&A.c()
m=g.dy
m===$&&A.c()
m=B.a.L(n,m)
n=g.ax
n===$&&A.c()
l=o+2
if(!(l>=0&&l<n.length))return A.a(n,l)
l=n[l]
n=g.dx
n===$&&A.c()
n=((m^l&255)&n)>>>0
g.cx=n
l=g.CW
l===$&&A.c()
if(!(n<l.length))return A.a(l,n)
m=l[n]
q=m&65535
k=g.ch
k===$&&A.c()
h=g.at
h===$&&A.c()
h=(o&h)>>>0
k.$flags&2&&A.b(k)
if(!(h>=0&&h<k.length))return A.a(k,h)
k[h]=m
l.$flags&2&&A.b(l)
l[n]=o}}while(p=g.k3=p-1,p!==0)
g.go=0
g.fx=2
g.id=o+1
if(i)g.c4(!1)}else{p=g.go
p===$&&A.c()
if(p!==0){p=g.ax
p===$&&A.c()
o=g.id
o===$&&A.c();--o
if(!(o>=0&&o<p.length))return A.a(p,o)
if(g.cU(0,p[o]&255))g.c4(!1)
g.id=g.id+1
g.k2=g.k2-1}else{g.go=1
p=g.id
p===$&&A.c()
g.id=p+1
g.k2=g.k2-1}}}s=g.go
s===$&&A.c()
if(s!==0){s=g.ax
s===$&&A.c()
r=g.id
r===$&&A.c();--r
if(!(r>=0&&r<s.length))return A.a(s,r)
g.cU(0,s[r]&255)
g.go=0}s=a===B.ai
g.c4(s)
return s?3:1},
fX(a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=this,b=$.bR.aT().d,a=c.id
a===$&&A.c()
s=c.k3
s===$&&A.c()
r=c.Q
r===$&&A.c()
r-=262
q=a>r?a-r:0
p=$.bR.aT().c
r=c.at
r===$&&A.c()
o=c.id+258
n=c.ax
n===$&&A.c()
m=a+s
l=m-1
k=n.length
if(!(l>=0&&l<k))return A.a(n,l)
j=n[l]
if(!(m>=0&&m<k))return A.a(n,m)
i=n[m]
if(c.k3>=$.bR.aT().a)b=b>>>2
n=c.k2
n===$&&A.c()
if(p>n)p=n
h=o-258
g=s
f=a
do{A:{a=c.ax
s=a0+g
n=a.length
if(!(s>=0&&s<n))return A.a(a,s)
m=!0
if(a[s]===i){--s
if(!(s>=0))return A.a(a,s)
if(a[s]===j){if(!(a0>=0&&a0<n))return A.a(a,a0)
s=a[a0]
if(!(f>=0&&f<n))return A.a(a,f)
if(s===a[f]){e=a0+1
if(!(e<n))return A.a(a,e)
s=a[e]
m=f+1
if(!(m<n))return A.a(a,m)
m=s!==a[m]
s=m}else{s=m
e=a0}}else{s=m
e=a0}}else{s=m
e=a0}if(s)break A
f+=2;++e
do{++f
if(!(f>=0&&f<n))return A.a(a,f)
s=a[f];++e
if(!(e>=0&&e<n))return A.a(a,e)
m=!1
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
if(s===a[e]){++f
if(!(f<n))return A.a(a,f)
s=a[f];++e
if(!(e<n))return A.a(a,e)
s=s===a[e]&&f<o}else s=m}else s=m}else s=m}else s=m}else s=m}else s=m}else s=m}while(s)
d=258-(o-f)
if(d>g){c.k1=a0
if(d>=p){g=d
break}a=c.ax
s=h+d
n=s-1
m=a.length
if(!(n>=0&&n<m))return A.a(a,n)
j=a[n]
if(!(s<m))return A.a(a,s)
i=a[s]
g=d}f=h}a=c.ch
a===$&&A.c()
s=a0&r
if(!(s>=0&&s<a.length))return A.a(a,s)
a0=a[s]&65535
if(a0>q){--b
a=b!==0}else a=!1}while(a)
a=c.k2
if(g<=a)return g
return a},
kO(a,b,c){var s,r,q,p,o,n,m=this
if(c!==0){s=m.a
r=s.c
s=s.d
s===$&&A.c()
s=r>=s}else s=!0
if(s)return 0
q=m.a.ai(c)
p=q.gn(0)
if(p===0)return 0
o=q.a2()
n=o.length
if(p>n)p=n
B.d.ao(a,b,b+p,o)
m.e+=p
m.d=A.cM(o,m.d)
return p},
eo(){var s,r=this,q=r.x
q===$&&A.c()
s=r.f
s===$&&A.c()
r.b.i8(s,q)
s=r.w
s===$&&A.c()
r.w=s+q
q=r.x-q
r.x=q
if(q===0)r.w=0},
kh(a){switch(a){case 0:return new A.bv(0,0,0,0,0)
case 1:return new A.bv(4,4,8,4,1)
case 2:return new A.bv(4,5,16,8,1)
case 3:return new A.bv(4,6,32,32,1)
case 4:return new A.bv(4,4,16,16,2)
case 5:return new A.bv(8,16,32,32,2)
case 6:return new A.bv(8,16,128,128,2)
case 7:return new A.bv(8,32,128,256,2)
case 8:return new A.bv(32,128,258,1024,2)
case 9:return new A.bv(32,258,258,4096,2)}return null}}
A.bv.prototype={}
A.mC.prototype={
kf(a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=this,a3=a2.a
a3===$&&A.c()
s=a2.c
s===$&&A.c()
r=s.a
q=s.b
p=s.c
o=s.e
for(s=a4.rx,n=s.$flags|0,m=0;m<=15;++m){n&2&&A.b(s)
s[m]=0}l=a4.ry
k=a4.x1
k===$&&A.c()
if(!(k>=0&&k<573))return A.a(l,k)
j=l[k]*2+1
a3.$flags&2&&A.b(a3)
i=a3.length
if(!(j>=0&&j<i))return A.a(a3,j)
a3[j]=0
for(h=k+1,k=r!=null,j=q.length,g=0;h<573;++h){f=l[h]
e=f*2
d=e+1
if(!(d>=0&&d<i))return A.a(a3,d)
c=a3[d]*2+1
if(!(c<i))return A.a(a3,c)
m=a3[c]+1
if(m>o){++g
m=o}a3.$flags&2&&A.b(a3)
a3[d]=m
c=a2.b
c===$&&A.c()
if(f>c)continue
if(!(m<16))return A.a(s,m)
c=s[m]
n&2&&A.b(s)
s[m]=c+1
if(f>=p){c=f-p
if(!(c>=0&&c<j))return A.a(q,c)
b=q[c]}else b=0
if(!(e>=0&&e<i))return A.a(a3,e)
a=a3[e]
e=a4.aL
e===$&&A.c()
a4.aL=e+a*(m+b)
if(k){e=a4.bN
e===$&&A.c()
if(!(d<r.length))return A.a(r,d)
a4.bN=e+a*(r[d]+b)}}if(g===0)return
m=o-1
do{a0=m
for(;;){if(!(a0>=0&&a0<16))return A.a(s,a0)
k=s[a0]
if(!(k===0))break;--a0}n&2&&A.b(s)
s[a0]=k-1
k=a0+1
if(!(k<16))return A.a(s,k)
s[k]=s[k]+2
if(!(o<16))return A.a(s,o)
s[o]=s[o]-1
g-=2}while(g>0)
for(m=o;m!==0;--m){if(!(m>=0))return A.a(s,m)
f=s[m]
while(f!==0){--h
if(!(h>=0&&h<573))return A.a(l,h)
a1=l[h]
n=a2.b
n===$&&A.c()
if(a1>n)continue
n=a1*2
k=n+1
if(!(k>=0&&k<i))return A.a(a3,k)
j=a3[k]
if(j!==m){e=a4.aL
e===$&&A.c()
if(!(n>=0&&n<i))return A.a(a3,n)
a4.aL=e+(m-j)*a3[n]
a3.$flags&2&&A.b(a3)
a3[k]=m}--f}}},
ec(a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this,a0=a.a
a0===$&&A.c()
s=a.c
s===$&&A.c()
r=s.a
q=s.d
a1.to=0
a1.x1=573
for(s=a0.length,p=a1.ry,o=p.$flags|0,n=a1.x2,m=n.$flags|0,l=a0.$flags|0,k=0,j=-1;k<q;++k){i=k*2
if(!(i<s))return A.a(a0,i)
if(a0[i]!==0){i=++a1.to
o&2&&A.b(p)
if(!(i>=0&&i<573))return A.a(p,i)
p[i]=k
m&2&&A.b(n)
if(!(k<573))return A.a(n,k)
n[k]=0
j=k}else{++i
l&2&&A.b(a0)
if(!(i<s))return A.a(a0,i)
a0[i]=0}}for(i=r!=null;h=a1.to,h<2;){++h
a1.to=h
if(j<2){++j
g=j}else g=0
o&2&&A.b(p)
if(!(h>=0))return A.a(p,h)
p[h]=g
h=g*2
l&2&&A.b(a0)
if(!(h>=0&&h<s))return A.a(a0,h)
a0[h]=1
m&2&&A.b(n)
if(!(g>=0))return A.a(n,g)
n[g]=0
f=a1.aL
f===$&&A.c()
a1.aL=f-1
if(i){f=a1.bN
f===$&&A.c();++h
if(!(h<r.length))return A.a(r,h)
a1.bN=f-r[h]}}a.b=j
for(k=B.a.F(h,2);k>=1;--k)a1.eB(a0,k)
g=q
do{k=p[1]
i=a1.to--
if(!(i>=0&&i<573))return A.a(p,i)
i=p[i]
o&2&&A.b(p)
p[1]=i
a1.eB(a0,1)
e=p[1]
i=--a1.x1
if(!(i>=0&&i<573))return A.a(p,i)
p[i]=k;--i
a1.x1=i
if(!(i>=0))return A.a(p,i)
p[i]=e
i=g*2
h=k*2
if(!(h>=0&&h<s))return A.a(a0,h)
f=a0[h]
d=e*2
if(!(d>=0&&d<s))return A.a(a0,d)
c=a0[d]
l&2&&A.b(a0)
if(!(i<s))return A.a(a0,i)
a0[i]=f+c
if(!(k>=0&&k<573))return A.a(n,k)
c=n[k]
if(!(e>=0&&e<573))return A.a(n,e)
f=n[e]
i=c>f?c:f
m&2&&A.b(n)
if(!(g<573))return A.a(n,g)
n[g]=i+1;++h;++d
if(!(d<s))return A.a(a0,d)
a0[d]=g
if(!(h<s))return A.a(a0,h)
a0[h]=g
b=g+1
p[1]=g
a1.eB(a0,1)
if(a1.to>=2){g=b
continue}else break}while(!0)
s=--a1.x1
o=p[1]
if(!(s>=0&&s<573))return A.a(p,s)
p[s]=o
a.kf(a1)
A.vn(a0,j,a1.rx)}}
A.mK.prototype={}
A.li.prototype={
gbG(){var s=this.a
if(s==null)return s
s.d===$&&A.c()
return s},
kl(){var s,r,q=this
q.e=q.d=0
if(q.gbG()==null)return
for(;;){s=q.gbG()
r=s.c
s=s.d
s===$&&A.c()
if(!(r<s))break
if(!q.kt())return}},
kt(){var s,r,q,p=this,o=p.gbG()
if(o!=null){s=o.c
r=o.d
r===$&&A.c()
r=s>=r
s=r}else s=!0
if(s)return!1
q=p.bo(3)
switch(B.a.k(q,1)){case 0:if(p.kD()===-1)return!1
break
case 1:if(p.fz($.rI(),$.rH())===-1)return!1
break
case 2:if(p.ku()===-1)return!1
break
default:return!1}return(q&1)===0},
bo(a){var s,r,q,p,o=this
if(a===0)return 0
while(s=o.e,s<a){s=o.gbG()
r=s.c
s=s.d
s===$&&A.c()
if(r>=s)return-1
s=o.gbG()
r=s.b
r.toString
s=s.c++
if(!(s>=0&&s<r.length))return A.a(r,s)
q=r[s]
s=o.d
r=o.e
o.d=(s|B.a.L(q,r))>>>0
o.e=r+8}r=o.d
p=B.a.N(1,a)
o.d=B.a.Z(r,a)
o.e=s-a
return(r&p-1)>>>0},
eC(a){var s,r,q,p,o,n,m,l=this,k=a.a
k===$&&A.c()
s=a.b
while(r=l.e,r<s){r=l.gbG()
q=r.c
r=r.d
r===$&&A.c()
if(q>=r)return-1
r=l.gbG()
q=r.b
q.toString
r=r.c++
if(!(r>=0&&r<q.length))return A.a(q,r)
p=q[r]
r=l.d
q=l.e
l.d=(r|B.a.L(p,q))>>>0
l.e=q+8}q=l.d
o=(q&B.a.L(1,s)-1)>>>0
if(!(o<k.length))return A.a(k,o)
n=k[o]
m=n>>>16
if(m===0)return-1
l.d=B.a.Z(q,m)
l.e=r-m
return n&65535},
kD(){var s,r,q=this
q.e=q.d=0
s=q.bo(16)
r=q.bo(16)
if(s!==0&&s!==(r^65535)>>>0)return-1
if(s>q.gbG().gn(0))return-1
q.c.mu(q.gbG().ai(s))
return 0},
ku(){var s,r,q,p,o,n,m,l,k,j,i=this,h=i.bo(5)
if(h===-1)return-1
h+=257
if(h>288)return-1
s=i.bo(5)
if(s===-1)return-1;++s
if(s>32)return-1
r=i.bo(4)
if(r===-1)return-1
r+=4
if(r>19)return-1
q=new Uint8Array(19)
for(p=0;p<r;++p){o=i.bo(3)
if(o===-1)return-1
n=B.aD[p]
if(!(n<19))return A.a(q,n)
q[n]=o}m=A.iz(q)
n=h+s
l=new Uint8Array(n)
k=J.U(B.d.gu(l),0,h)
j=J.U(B.d.gu(l),h,s)
if(i.jm(n,m,l)===-1)return-1
return i.fz(A.iz(k),A.iz(j))},
fz(a,b){var s,r,q,p,o,n,m,l=this
for(s=l.c;;){r=l.eC(a)
if(r<0||r>285)return-1
if(r===256)break
if(r<256){s.af(r&255)
continue}q=r-257
if(!(q>=0&&q<29))return A.a(B.cE,q)
p=B.cE[q]
o=l.bo(B.nS[q])
n=l.eC(b)
if(n<0||n>29)return-1
if(!(n>=0&&n<30))return A.a(B.cF,n)
m=B.cF[n]+l.bo(B.aa[n])
if(m<1||m>s.b)return-1
s.mr(m,p+o)}while(s=l.e,s>=8){l.e=s-8
s=l.gbG()
p=--s.c
o=s.d
o===$&&A.c()
s.c=B.a.M(p,0,o)}return 0},
jm(a,b,c){var s,r,q,p,o,n,m,l,k=this
for(s=0,r=0;r<a;){q=k.eC(b)
if(q===-1)return-1
p=0
switch(q){case 16:o=k.bo(2)
if(o===-1)return-1
o+=3
if(r+o>a)return-1
for(n=c.$flags|0;m=o-1,o>0;o=m,r=l){l=r+1
n&2&&A.b(c)
if(!(r>=0&&r<c.length))return A.a(c,r)
c[r]=s}break
case 17:o=k.bo(3)
if(o===-1)return-1
o+=3
if(r+o>a)return-1
for(n=c.$flags|0;m=o-1,o>0;o=m,r=l){l=r+1
n&2&&A.b(c)
if(!(r>=0&&r<c.length))return A.a(c,r)
c[r]=0}s=p
break
case 18:o=k.bo(7)
if(o===-1)return-1
o+=11
if(r+o>a)return-1
for(n=c.$flags|0;m=o-1,o>0;o=m,r=l){l=r+1
n&2&&A.b(c)
if(!(r>=0&&r<c.length))return A.a(c,r)
c[r]=0}s=p
break
default:if(q<0||q>15)return-1
l=r+1
c.$flags&2&&A.b(c)
if(!(r>=0&&r<c.length))return A.a(c,r)
c[r]=q
r=l
s=q
break}}return 0}}
A.mo.prototype={
bz(a){var s
t.L.a(a)
s=A.um(B.T,32768)
B.dD.lE(A.oh(a,B.ak,null,null),s,!1,!1)
return s.ie()}}
A.i7.prototype={
a4(){return"ByteOrder."+this.b}}
A.fz.prototype={
iN(a,b,c,d){var s,r
if(d==null)d=0
if(c==null)c=a.length-d
s=a.length
if(d+c>s)c=s-d
r=t.D.b(a)?a:new Uint8Array(A.A(a))
s=J.U(B.d.gu(r),r.byteOffset+d,c)
this.b=s
this.d=s.length},
gn(a){var s=this.b
return s==null?0:s.length-this.c},
iv(a,b){var s=this.b
if(s==null)return A.oh(A.i([],t.t),B.T,null,null)
return A.oh(s,this.a,a,b)},
K(){var s,r=this.b
r.toString
s=this.c++
if(!(s>=0&&s<r.length))return A.a(r,s)
return r[s]},
a2(){var s,r,q,p=this,o=p.b
if(o==null)return new Uint8Array(0)
s=p.gn(0)
r=p.c
q=o.length
if(r+s>q)s=q-r
return J.U(B.d.gu(o),p.b.byteOffset+p.c,s)}}
A.iH.prototype={
m(){var s=this,r=s.K(),q=s.K(),p=s.K(),o=s.K()
if(s.a===B.ak)return(r<<24|q<<16|p<<8|o)>>>0
return(o<<24|p<<16|q<<8|r)>>>0},
ai(a){var s=this,r=s.iv(a,s.c)
s.c=s.c+r.gn(0)
return r}}
A.ev.prototype={
ie(){return J.U(B.d.gu(this.c),this.c.byteOffset,this.b)},
af(a){var s,r,q=this
if(q.b===q.c.length)q.k8()
s=q.c
r=q.b++
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=a},
i8(a,b){var s,r,q,p,o=this
t.L.a(a)
if(b==null)b=a.length
while(s=o.b,r=s+b,q=o.c,p=q.length,r>p)o.dB(r-p)
B.d.ao(q,s,r,a)
o.b+=b},
i7(a){return this.i8(a,null)},
mu(a){var s,r,q,p,o,n,m=this
for(;;){s=m.b
r=a.b
q=r==null
p=q?0:r.length-a.c
o=m.c
n=o.length
if(!(s+p>n))break
m.dB(s+(q?0:r.length-a.c)-n)}if(!q)B.d.a1(o,s,s+a.gn(0),r,a.c)
m.b=m.b+a.gn(0)},
mr(a,b){var s,r,q,p,o,n,m,l,k,j,i=this
while(s=i.b,r=s+b,q=i.c,p=q.length,r>p)i.dB(r-p)
o=s-a
if(a>=b)B.d.a1(q,s,r,q,o)
else for(n=q.$flags|0,m=o;s<r;s=l,m=k){l=s+1
k=m+1
if(!(m>=0&&m<p))return A.a(q,m)
j=q[m]
n&2&&A.b(q)
if(!(s>=0))return A.a(q,s)
q[s]=j}i.b+=b},
dB(a){var s,r=this.c,q=r.length,p=q+(a==null?1:a),o=q===0?32768:q*2
if(o<p)o=p
s=new Uint8Array(o)
B.d.ao(s,0,q,r)
this.c=s},
k8(){return this.dB(null)},
gn(a){return this.b}}
A.jn.prototype={
c8(a){var s=this,r=a&255
if(s.a===B.ak){s.af(B.a.k(a,24)&255)
s.af(B.a.k(a,16)&255)
s.af(B.a.k(a,8)&255)
s.af(r)}else{s.af(r)
s.af(B.a.k(a,8)&255)
s.af(B.a.k(a,16)&255)
s.af(B.a.k(a,24)&255)}}}
A.er.prototype={
D(a){return this.a}}
A.lU.prototype={}
A.nz.prototype={
$1(a){return B.b.t(this.a,a.a)},
$S:69}
A.nb.prototype={
$1(a){return A.aQ(a)},
$S:11}
A.m6.prototype={}
A.ny.prototype={
$1(a){var s,r,q=this
if(a!=null&&a>=0&&a<q.b.length){s=q.b
if(a>>>0!==a||a>=s.length)return A.a(s,a)
return s[a]}s=q.a
r=s.a
if(r==null){r=q.c
r=s.a=r.cB(A.os(r.w.bh(),"",null,"physicallyBased"),t.l).a
s=r}else s=r
return s},
$S:24}
A.nx.prototype={
$0(){return A.i([],t.t)},
$S:12}
A.nw.prototype={
$1(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=A.i([],t.aa),e=g.a,d=e.d,c=g.b
if(!(c<d.length))return A.a(d,c)
s=d[c]
for(d=s.b,r=d.length,q=g.d,p=g.e,o=g.f,n=s.d,m=s.c,l=g.r,k=g.c,j=0,i=0;i<d.length;d.length===r||(0,A.I)(d),++i){h=d[i]
if(h.d!==4)continue
B.b.t(f,new A.ae(A.vU(p,h,e,o,A.xk(h,e,j,!1,q,a?k.i(0,c):null),m,a,n),l.$1(h.c)));++j}return f},
$S:21}
A.mW.prototype={
$1(a){this.a.t(0,J.U(B.u.gu(a),a.byteOffset,a.byteLength))},
$S:32}
A.n4.prototype={
$0(){return A.i([],t.A)},
$S:37}
A.bY.prototype={
eS(a,b,c){var s=this
if(s.r){s.a=s.d=a
s.b=s.e=b
s.c=s.f=c
s.r=!1
return}if(a<s.a)s.a=a
if(b<s.b)s.b=b
if(c<s.c)s.c=c
if(a>s.d)s.d=a
if(b>s.e)s.e=b
if(c>s.f)s.f=c},
hI(a){if(a.r)return
this.eS(a.a,a.b,a.c)
this.eS(a.d,a.e,a.f)},
mk(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this
if(d.r)return
s=d.a
r=d.d
q=d.b
p=d.e
o=d.c
n=d.f
m=(r-s)*0.5
l=(p-q)*0.5
k=(n-o)*0.5
j=new A.R(new Float32Array(3))
j.bc((s+r)*0.5,(q+p)*0.5,(o+n)*0.5)
i=a.mm(j)
h=a.a
g=Math.abs(h[0])*m+Math.abs(h[4])*l+Math.abs(h[8])*k
f=Math.abs(h[1])*m+Math.abs(h[5])*l+Math.abs(h[9])*k
e=Math.abs(h[2])*m+Math.abs(h[6])*l+Math.abs(h[10])*k
j=i.a
n=j[0]
d.a=n-g
o=j[1]
d.b=o-f
j=j[2]
d.c=j-e
d.d=n+g
d.e=o+f
d.f=j+e}}
A.nv.prototype={
$0(){return A.i([],t.o0)},
$S:39}
A.dO.prototype={
il(a){var s,r,q,p,o,n,m,l,k,j,i=this,h=i.b==="rotation",g=h?4:3,f=i.e,e=f?g*3:g,d=f?g:0
f=i.c
s=f.length
if(s===0)return A.S(g,0,!1,t.i)
if(a<=B.u.gd0(f))return i.dI(0,e,d,g)
if(a>=B.u.gd3(f))return i.dI(s-1,e,d,g)
r=s-1
for(q=0;r-q>1;){p=B.a.k(q+r,1)
if(!(p<s))return A.a(f,p)
if(f[p]<=a)q=p
else r=p}if(!(q>=0&&q<s))return A.a(f,q)
o=f[q]
if(!(r>=0&&r<s))return A.a(f,r)
n=f[r]-o
m=n===0?0:(a-o)/n
l=i.dI(q,e,d,g)
k=i.dI(r,e,d,g)
if(h)return A.xy(l,k,m)
h=A.i([],t.n)
for(j=0;j<g;++j){if(!(j<l.length))return A.a(l,j)
f=l[j]
if(!(j<k.length))return A.a(k,j)
h.push(f+(k[j]-f)*m)}return h},
dI(a,b,c,d){var s,r,q,p,o=a*b+c,n=A.i([],t.n)
for(s=this.d,r=s.length,q=0;q<d;++q){p=o+q
if(!(p>=0&&p<r))return A.a(s,p)
n.push(s[p])}return n}}
A.kb.prototype={}
A.mX.prototype={
$1(b8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=this,b6=b5.a,b7=b6.i(0,b8)
if(b7!=null)return b7
s=b5.b.i(0,b8)
if(s==null){b6.h(0,b8,A.lB())
b6=b6.i(0,b8)
b6.toString
return b6}r=b5.c.i(0,b8)
q=s.a
p=s.b
o=s.c
n=!1
if(r!=null)for(m=J.aw(r),l=b5.d;m.C();){k=m.gJ()
j=k.il(l)
i=!0
switch(k.b){case"translation":k=j.length
if(0>=k)return A.a(j,0)
h=j[0]
if(1>=k)return A.a(j,1)
g=j[1]
if(2>=k)return A.a(j,2)
k=j[2]
f=new Float32Array(3)
q=new A.R(f)
f[2]=k
f[1]=g
f[0]=h
n=i
break
case"rotation":k=j.length
if(0>=k)return A.a(j,0)
h=j[0]
if(1>=k)return A.a(j,1)
g=j[1]
if(2>=k)return A.a(j,2)
f=j[2]
if(3>=k)return A.a(j,3)
k=j[3]
e=new Float32Array(4)
p=new A.bU(e)
e[0]=h
e[1]=g
e[2]=f
e[3]=k
n=i
break
case"scale":k=j.length
if(0>=k)return A.a(j,0)
h=j[0]
if(1>=k)return A.a(j,1)
g=j[1]
if(2>=k)return A.a(j,2)
k=j[2]
f=new Float32Array(3)
o=new A.R(f)
f[2]=k
f[1]=g
f[0]=h
n=i
break}}if(!n&&s.d!=null){m=s.d
m.toString
d=new A.aI(new Float32Array(16))
d.bb(m)}else{m=new Float32Array(16)
d=new A.aI(m)
c=p.a
b=c[0]
a=c[1]
a0=c[2]
a1=c[3]
a2=b+b
a3=a+a
a4=a0+a0
a5=b*a2
a6=b*a3
a7=b*a4
a8=a*a3
a9=a*a4
b0=a0*a4
b1=a1*a2
b2=a1*a3
b3=a1*a4
b4=q.a
m[0]=1-(a8+b0)
m[1]=a6+b3
m[2]=a7-b2
m[3]=0
m[4]=a6-b3
m[5]=1-(a5+b0)
m[6]=a9+b1
m[7]=0
m[8]=a7+b2
m[9]=a9-b1
m[10]=1-(a5+a8)
m[11]=0
m[12]=b4[0]
m[13]=b4[1]
m[14]=b4[2]
m[15]=1
m=o.a
d.im(m[0],m[1],m[2],1)}b6.h(0,b8,d)
return d},
$S:42}
A.mZ.prototype={
$1(a){var s=this.a,r=s.a
if(!(a>=0&&a<r.length))return A.a(r,a)
return A.bc(r[a],s.b,s.c)},
$S:43}
A.kX.prototype={
a4(){return"GltfCoordinatePolicy."+this.b}}
A.j7.prototype={
f0(){var s,r=this.a,q=new Int32Array(r)
for(s=0;s<r;++s){if(!(s<r))return A.a(q,s)
q[s]=s}return q},
i5(a){a.x=null},
$ioC:1}
A.i3.prototype={
lx(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g="stream truncated",f=a.aN()
if(f===0)throw A.d(A.k("attributes decoder declares no attributes"))
s=a.a
r=s.length
if(f>5*(r-a.c))throw A.d(A.k("unreasonable attribute count"))
for(q=this.b,p=b.e,o=0;o<f;++o){n=a.c
m=n+1
if(m>r)A.D(A.k(g))
a.c=m
if(!(n>=0&&n<r))return A.a(s,n)
l=s[n]
n=m+1
if(n>r)A.D(A.k(g))
a.c=n
if(!(m>=0&&m<r))return A.a(s,m)
k=s[m]
m=n+1
if(m>r)A.D(A.k(g))
a.c=m
if(!(n>=0&&n<r))return A.a(s,n)
j=s[n]
n=m+1
if(n>r)A.D(A.k(g))
a.c=n
if(!(m>=0&&m<r))return A.a(s,m)
if(l>=5)throw A.d(A.k("invalid attribute type "+l))
if(k===0||k>=12)throw A.d(A.k("invalid attribute data type "+k))
if(j===0)throw A.d(A.k("attribute has zero components"))
i=a.aN()
n=new Uint8Array(0)
m=A.tw(k)
if(m<=0)A.D(A.k("unsupported attribute data type "+k))
B.b.t(p,new A.ik(l,k,j,i,m,n))
B.b.t(q,p.length-1)}for(p=this.c,o=0;o<f;++o){n=a.c
m=n+1
if(m>r)A.D(A.k(g))
a.c=m
if(!(n>=0&&n<r))return A.a(s,n)
h=this.jl(s[n])
if(!(o<q.length))return A.a(q,o)
h.dW(b,q[o])
B.b.t(p,h)}},
jl(a){switch(a){case 0:return new A.cj()
case 1:return new A.hN()
case 2:return new A.ka(new A.ky(new Float32Array(0)))
case 3:return new A.k9(new A.kx())
default:throw A.d(A.k("unknown sequential decoder type "+a))}},
lw(a,b){var s,r,q,p,o,n,m,l,k=this,j=k.a
k.d=j.f0()
for(s=k.b,r=s.length,q=b.e,p=0;p<s.length;s.length===r||(0,A.I)(s),++p){o=s[p]
if(!(o>=0&&o<q.length))return A.a(q,o)
j.i5(q[o])}for(j=k.c,s=j.length,p=0;r=j.length,p<r;j.length===s||(0,A.I)(j),++p){n=j[p]
r=k.d
q=n.b
q===$&&A.c()
m=q.c
if(m<=0)A.D(A.k("attribute has zero components"))
l=r.length
q.r=l
q.w=new Uint8Array(l*(q.f*m))
n.hF(r,a)}for(p=0;s=j.length,p<s;j.length===r||(0,A.I)(j),++p)j[p].eN(k.d,a)
for(p=0;p<j.length;j.length===s||(0,A.I)(j),++p)j[p].i1(k.d)},
m3(a){var s,r,q,p
for(s=this.b,r=s.length,q=0;q<r;++q)if(s[q]===a){s=this.c
if(!(q<s.length))return A.a(s,q)
s=s[q]
p=s.d
r=!1
if(p!=null)if(p.e==null){r=s.b
r===$&&A.c()
r=r.x!=null}if(r){s=s.b
s===$&&A.c()
p.e=s.x}return p}return null}}
A.cj.prototype={
gll(){var s=this.b
s===$&&A.c()
return s},
dW(a,b){var s
this.a=a
this.c=b
s=a.e
if(!(b>=0&&b<s.length))return A.a(s,b)
this.b=s[b]},
hF(a,b){var s,r,q,p,o,n,m=this.b
m===$&&A.c()
s=m.f*m.c
r=a.length
q=m.w
for(p=0,o=0;o<r;++o,p=n){n=p+s
B.d.ao(q,p,n,b.bz(s))}},
eN(a,b){},
i1(a){},
lT(a){var s,r,q,p
for(s=0;s<a.geW();++s){r=this.a
r===$&&A.c()
q=r.m0(a.eZ(s))
if(q===-1)throw A.d(A.k("missing prediction parent attribute"))
p=this.a.m4(q)
if(p==null)throw A.d(A.k("prediction parent attribute not decoded"))
a.e5(p)}}}
A.hN.prototype={
ghU(){var s=this.b
s===$&&A.c()
return s.c},
ft(a,b){var s,r
if(b!==1)throw A.d(A.k("unsupported prediction transform "+b))
s=new A.jV()
r=this.a
r===$&&A.c()
r=r.eM(a,s,this.c)
return r==null?new A.fg(s):r},
hF(a,b){var s,r,q=this,p=b.eO()
if(p<-2||p>=7)throw A.d(A.k("invalid prediction method "+p))
if(p!==-2){s=b.eO()
if(s<-1||s>=4)throw A.d(A.k("invalid prediction transform "+s))
q.e=q.ft(p,s)}r=q.e
if(r!=null)q.lT(r)
q.jF(a,b)},
jF(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=e.ghU()
if(d<=0)throw A.d(A.k("attribute has zero components"))
s=a.length*d
r=e.b
r===$&&A.c()
q=new Int32Array(s)
e.d=new A.lO(r.a,d,q)
if(b.aM()>0)A.pe(s,d,b,J.aD(B.m.gu(q),q.byteOffset,s))
else{p=b.aM()
if(p===4){o=A.a7(b.bz(4*s),0,null)
for(n=0;n<s;++n)q[n]=o.getInt32(n*4,!0)}else{if(p<1||p>4||b.a.length-b.c<p*s)throw A.d(A.k("invalid integer attribute encoding"))
for(r=b.a,m=r.length,n=0;n<s;++n){for(l=0,k=0;k<p;++k){j=b.c
i=j+1
if(i>m)A.D(A.k("stream truncated"))
b.c=i
if(!(j>=0&&j<m))return A.a(r,j)
l=(l|B.a.N(r[j],k*8))>>>0}q[n]=l}}}h=e.e
r=s>0
if(r)m=h==null||!h.a.ghm()
else m=!1
if(m){g=J.aD(B.m.gu(q),q.byteOffset,s)
for(m=g.length,n=0;n<s;++n){if(!(n<m))return A.a(g,n)
j=g[n]
f=j>>>1
q[n]=(j&1)===0?f:-f-1}}if(h!=null){h.d_(b)
if(r)h.cE(q,q,s,d,a)}},
i1(a){this.eG(a.length)},
eG(a){var s,r,q,p,o,n,m=this.d.d,l=this.b
l===$&&A.c()
s=a*l.c
r=l.w
switch(l.b){case 2:q=r
break
case 1:q=J.kr(B.d.gu(r),r.byteOffset,s)
break
case 4:q=J.px(B.d.gu(r),r.byteOffset,s)
break
case 3:q=J.pw(B.d.gu(r),r.byteOffset,s)
break
case 6:q=J.aD(B.d.gu(r),r.byteOffset,s)
break
case 5:q=J.o6(B.d.gu(r),r.byteOffset,s)
break
default:throw A.d(A.k("unsupported integer attribute data type "+this.gll().b))}for(l=m.length,p=q.$flags|0,o=0;o<s;++o){if(!(o<l))return A.a(m,o)
n=m[o]
p&2&&A.b(q)
if(!(o<q.length))return A.a(q,o)
q[o]=n}}}
A.ka.prototype={
dW(a,b){var s
this.fc(a,b)
s=this.b
s===$&&A.c()
if(s.b!==9)throw A.d(A.k("quantized attribute is not float32"))},
eN(a,b){this.y.lB(this.d.b,b)},
eG(a){var s,r=this.d
r.toString
s=this.b
s===$&&A.c()
this.y.eU(r,s)}}
A.k9.prototype={
dW(a,b){var s
this.fc(a,b)
s=this.b
s===$&&A.c()
if(s.c!==3||s.b!==9)throw A.d(A.k("normal attribute is not 3 float32 components"))},
ghU(){return 2},
ft(a,b){var s,r
switch(b){case 2:s=new A.jl(new Int32Array(2),new A.eu())
break
case 3:s=new A.jk(new Int32Array(2),new A.eu())
break
default:throw A.d(A.k("unsupported normal prediction transform "+b))}r=this.a
r===$&&A.c()
r=r.eM(a,s,this.c)
return r==null?new A.fg(s):r},
eN(a,b){this.y.a=b.aM()},
eG(a){var s,r=this.d
r.toString
s=this.b
s===$&&A.c()
this.y.eU(r,s)}}
A.ik.prototype={
m2(a){var s,r,q,p,o,n,m,l=this,k=l.x
if(k==null){s=l.r
if(s<a)throw A.d(A.k("attribute has fewer values than points"))
r=l.w
return s===a?r:A.a4(r,0,a*(l.f*l.c))}if(k.length<a)throw A.d(A.k("attribute mapping has fewer entries than points"))
q=l.f*l.c
p=new Uint8Array(a*q)
for(o=0;o<a;o=m){n=k[o]
if(n>=l.r)throw A.d(A.k("attribute mapping out of range"))
m=o+1
B.d.a1(p,o*q,m*q,l.w,n*q)}return p}}
A.lO.prototype={}
A.ky.prototype={
lB(a,b){var s,r,q,p,o,n,m,l=this
l.b=new Float32Array(a)
for(s=b.b,r=b.a.length,q=0;q<a;++q){p=l.b
o=b.c
if(o+4>r)A.D(A.k("stream truncated"))
n=s.getFloat32(o,!0)
b.c+=4
p.$flags&2&&A.b(p)
if(!(q<p.length))return A.a(p,q)
p[q]=n}l.c=b.ly()
m=b.aM()
if(m<1||m>30)throw A.d(A.k("invalid quantization bits "+m))
l.a=m},
eU(a,b){var s,r,q,p,o,n,m,l,k,j,i
if(b.b!==9)throw A.d(A.k("quantized attribute must dequantize to float32"))
s=B.a.L(1,this.a)
r=this.c
q=$.kn()
q.$flags&2&&A.b(q)
q[0]=s-1
q[0]=r/q[0]
p=q[0]
o=b.c
q=b.r
n=a.d
m=J.kq(B.d.gu(b.w),b.w.byteOffset,q*o)
for(s=n.length,r=m.$flags|0,l=0,k=0;k<b.r;++k)for(j=0;j<o;++j){if(!(l>=0&&l<s))return A.a(n,l)
q=n[l]
i=$.kn()
i.$flags&2&&A.b(i)
i[0]=q
i[0]=i[0]*p
i=i[0]
q=this.b
if(!(j<q.length))return A.a(q,j)
q=q[j]
r&2&&A.b(m)
if(!(l<m.length))return A.a(m,l)
m[l]=i+q;++l}}}
A.eu.prototype={
e7(a){var s,r,q=this
if(a<2||a>30)throw A.d(A.k("invalid octahedron quantization bits "+a))
q.a=a
s=B.a.L(1,a)-1
q.b=s
s=q.c=s-1
r=$.kn()
r.$flags&2&&A.b(r)
r[0]=s
r[0]=2/r[0]
q.d=r[0]
q.e=B.a.F(s,2)}}
A.kx.prototype={
eU(a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0
if(a2.b!==9||a2.c!==3)throw A.d(A.k("octahedron attribute must decode to 3 float32"))
s=new A.eu()
s.e7(this.a)
r=a2.r
q=a1.d
p=J.kq(B.d.gu(a2.w),a2.w.byteOffset,r*3)
o=new Float32Array(3)
for(n=q.length,m=p.$flags|0,l=0,k=0,j=0;j<r;++j){if(!(l<n))return A.a(q,l)
i=q[l]
h=l+1
if(!(h<n))return A.a(q,h)
h=q[h]
g=$.kn()
g.$flags&2&&A.b(g)
g[0]=i
i=g[0]
f=s.d
g[0]=i*f
g[0]=g[0]-1
e=g[0]
g[0]=h
g[0]=g[0]*f
g[0]=g[0]-1
d=g[0]
g[0]=1-Math.abs(e)
g[0]=g[0]-Math.abs(d)
c=g[0]
b=-c
if(b<0)b=0
g[0]=e+(e<0?b:-b)
e=g[0]
g[0]=d+(d<0?b:-b)
d=g[0]
g[0]=c*c
i=g[0]
g[0]=e*e
g[0]=i+g[0]
i=g[0]
g[0]=d*d
g[0]=i+g[0]
a=g[0]
if(a<0.000001){o[0]=0
o[1]=0
o[2]=0}else{g[0]=Math.sqrt(a)
g[0]=1/g[0]
a0=g[0]
g[0]=c*a0
o[0]=g[0]
g[0]=e*a0
o[1]=g[0]
g[0]=d*a0
o[2]=g[0]}l+=2
i=o[0]
m&2&&A.b(p)
h=p.length
if(!(k<h))return A.a(p,k)
p[k]=i
i=k+1
g=o[1]
if(!(i<h))return A.a(p,i)
p[i]=g
g=k+2
i=o[2]
if(!(g<h))return A.a(p,g)
p[g]=i
k+=3}}}
A.ff.prototype={
fd(a){var s,r,q=A.eY(a)
if(q<0)s=-1
else{r=this.gbQ()
if(!(q<r.length))return A.a(r,q)
s=r[q]}return s<0?-1:A.eY(s)},
bx(a){var s,r,q=A.eZ(a)
if(q<0)s=-1
else{r=this.gbQ()
if(!(q<r.length))return A.a(r,q)
s=r[q]}return s<0?-1:A.eZ(s)}}
A.ih.prototype={
ge_(){return this.a},
gdZ(){return this.a*3},
geX(){return this.e},
dP(){var s,r=this,q=r.e++,p=r.d,o=p.length
if(q>=o){p=o+64
s=new Int32Array(p)
B.m.a_(s,0,p,-1)
p=r.d
B.m.ao(s,0,p.length,p)
r.d=s
p=s}p.$flags&2&&A.b(p)
if(!(q<p.length))return A.a(p,q)
p[q]=-1
return q},
gbK(){return this.b},
gbQ(){return this.c},
gi6(){return this.d}}
A.ja.prototype={
ge_(){return this.a.a},
gdZ(){return this.a.a*3},
geX(){return this.r},
gbQ(){var s,r,q,p,o,n,m,l=this,k=l.f
if(k==null){s=l.a
r=s.a*3
k=new Int32Array(r)
q=s.c
for(s=q.length,p=l.b,o=p.length,n=0;n<r;++n){if(!(n<o))return A.a(p,n)
if(p[n]!==0)m=-1
else{if(!(n<s))return A.a(q,n)
m=q[n]}k[n]=m}l.f=k}return k},
mf(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=this,a1=a0.a,a2=a1.e,a3=a1.a*3,a4=new Int32Array(a3),a5=a0.gbQ(),a6=a1.c,a7=a1.d
for(a1=a6.length,s=a0.d,r=s.$flags|0,q=a0.b,p=a5.length,o=a0.c,n=o.length,m=a7.length,l=q.length,k=0,j=0;j<a2;++j){if(!(j<m))return A.a(a7,j)
i=a7[j]
if(i===-1)continue
if(!(j<n))return A.a(o,j)
h=k+1
if(o[j]===0){if(!(k>=0&&k<a3))return A.a(a4,k)
a4[k]=i
r&2&&A.b(s)
g=s.length
if(!(i>=0&&i<g))return A.a(s,i)
s[i]=k
f=B.a.E(i,3)===0?i+2:i-1
if(!(f>=0&&f<a1))return A.a(a6,f)
f=a6[f]
if(f<0)e=-1
else e=B.a.E(f,3)===0?f+2:f-1
for(;;){if(!(e!==-1&&e!==i))break
if(!(e>=0&&e<g))return A.a(s,e)
s[e]=k
f=B.a.E(e,3)===0?e+2:e-1
if(!(f>=0&&f<a1))return A.a(a6,f)
f=a6[f]
if(f<0)e=-1
else e=B.a.E(f,3)===0?f+2:f-1}k=h}else{if(i<0)g=-1
else g=B.a.E(i,3)===2?i-2:i+1
if(!(g>=0&&g<p))return A.a(a5,g)
g=a5[g]
if(g<0)e=-1
else e=B.a.E(g,3)===2?g-2:g+1
for(d=i;e!==-1;d=e,e=c){if(e<0)g=-1
else g=B.a.E(e,3)===2?e-2:e+1
if(!(g>=0&&g<p))return A.a(a5,g)
g=a5[g]
if(g<0)c=-1
else c=B.a.E(g,3)===2?g-2:g+1
if(c===i)throw A.d(A.k("non-manifold attribute seam"))}r&2&&A.b(s)
g=s.length
if(!(d>=0&&d<g))return A.a(s,d)
s[d]=k
if(!(k>=0&&k<a3))return A.a(a4,k)
a4[k]=d
f=B.a.E(d,3)===0?d+2:d-1
if(!(f>=0&&f<a1))return A.a(a6,f)
f=a6[f]
if(f<0)e=-1
else e=B.a.E(f,3)===0?f+2:f-1
b=k
k=h
for(;;){if(!(e!==-1&&e!==d))break
f=e<0
if(f)a=-1
else a=B.a.E(e,3)===2?e-2:e+1
if(!(a>=0&&a<l))return A.a(q,a)
if(q[a]!==0){h=k+1
if(!(k>=0&&k<a3))return A.a(a4,k)
a4[k]=e
b=k
k=h}if(!(e>=0&&e<g))return A.a(s,e)
s[e]=b
if(f)f=-1
else f=B.a.E(e,3)===0?e+2:e-1
if(!(f>=0&&f<a1))return A.a(a6,f)
f=a6[f]
if(f<0)e=-1
else e=B.a.E(f,3)===0?f+2:f-1}}}a0.r=k
a0.e=A.oi(a4,0,k)},
gbK(){return this.d},
gi6(){return this.e}}
A.jb.prototype={
c6(a){this.a=new Int32Array(a)
this.b=new Int32Array(a)
this.c=0}}
A.cm.prototype={
cz(a){if(this.c+a>this.a.length)throw A.d(A.k("stream truncated"))},
aM(){var s,r
this.cz(1)
s=this.a
r=this.c++
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
eO(){this.cz(1)
return this.b.getInt8(this.c++)},
lH(){var s,r=this
r.cz(2)
s=r.b.getUint16(r.c,!0)
r.c+=2
return s},
cF(){var s,r=this
r.cz(4)
s=r.b.getInt32(r.c,!0)
r.c+=4
return s},
ly(){var s,r=this
r.cz(4)
s=r.b.getFloat32(r.c,!0)
r.c+=4
return s},
bz(a){var s,r,q=this
q.cz(a)
s=q.c
r=A.a4(q.a,s,s+a)
q.c+=a
return r},
eJ(a){var s=this.c+a
if(s>this.a.length)throw A.d(A.k("stream truncated"))
this.c=s},
aN(){var s,r,q,p,o,n,m,l,k=this,j=k.aM()
if((j&128)===0)return j
s=A.i([j&127],t.t)
for(r=k.a,q=r.length,p=1;p<10;++p){o=k.c
n=o+1
if(n>q)A.D(A.k("stream truncated"))
k.c=n
if(!(o>=0&&o<q))return A.a(r,o)
j=r[o]
if((j&128)!==0)B.b.t(s,j&127)
else{B.b.t(s,j)
r=s.length
q=r-1
if(!(q>=0))return A.a(s,q)
m=s[q]
for(l=r-2;l>=0;--l)m=m*128+s[l]
return m}}throw A.d(A.k("varint too long"))},
ea(a){var s=this,r=a?s.aN():0
s.e=!0
s.f=s.c
s.r=0
return r},
eP(){var s,r=this
r.e=!1
s=r.f+B.a.k(r.r+7,3)
r.c=s
if(s>r.a.length)throw A.d(A.k("stream truncated"))},
dT(a){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=h.r
for(s=h.a,r=s.length,q=h.f,p=0,o=0;o<a;){n=q+B.a.k(g,3)
if(n>=r)throw A.d(A.k("bitstream truncated"))
m=g&7
l=8-m
k=a-o
j=l<k?l:k
i=B.a.L(1,j)
if(!(n>=0))return A.a(s,n)
p=(p|B.a.L((s[n]>>>m&i-1)>>>0,o))>>>0
o+=j
g+=j}h.r=g
return p}}
A.jW.prototype={}
A.kd.prototype={}
A.im.prototype={
hD(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2=this,b3="invalid vertex count",b4="invalid symbol count",b5=b2.a.aM()
switch(b5){case 0:case 2:break
case 1:throw A.d(A.k("predictive EdgeBreaker traversal is not part of bitstream 2.2"))
default:throw A.d(A.k("unknown EdgeBreaker traversal method "+b5))}b2.ax=b2.a.aN()
s=b2.c=b2.a.aN()
if(s>715827882)throw A.d(A.k("too many faces"))
r=b2.ax
if(r>s*3)throw A.d(A.k(b3))
q=B.a.F(3*s,2)
if(B.a.F(r*(r-1),2)<q)throw A.d(A.k(b3))
p=b2.a.aM()
o=b2.a.aN()
s=b2.c
if(s<o)throw A.d(A.k(b4))
if(s>o+B.a.F(o,3))throw A.d(A.k(b4))
n=b2.a.aN()
if(n>o)throw A.d(A.k("invalid split symbol count"))
m=b2.ax+n
s=b2.c
r=s*3
l=new Int32Array(r)
B.m.a_(l,0,r,-1)
k=new Int32Array(r)
B.m.a_(k,0,r,-1)
r=new Int32Array(m)
B.m.a_(r,0,m,-1)
b2.w=new A.ih(s,l,k,r)
r=b2.z
B.b.cD(r)
for(j=0;j<p;++j){s=b2.c
l=new Int32Array(0)
k=new Int32Array(0)
B.b.t(r,new A.jW(new A.jb(l,k),new Int32Array(s*3)))}s=new Uint8Array(m)
B.d.a_(s,0,m,1)
b2.at=s
b2.jP()
if(b5===2){s=b2.w
s=new A.jc(s,new Int32Array(0),A.i([],t.gF),A.i([],t.t),A.i([],t.jj))}else s=new A.fL(A.i([],t.jj))
b2.x=s
l=b2.a
k=A.a4(l.a,l.c,null)
l=l.d
s.a=new A.cm(k,A.a7(k,0,null),l)
b2.x.f3(m)
l=b2.x
l.e=p
i=l.f8()
h=b2.jy(o)
b2.a=i
if(r.length!==0)b2.jt()
g=b2.x.b
if(g!=null&&g.e)g.eP()
for(s=r.length,f=0;f<r.length;r.length===s||(0,A.I)(r),++f){e=r[f]
l=b2.w
k=new Int32Array(0)
d=l.a*3
c=new Uint8Array(d)
b=l.e
a=new Uint8Array(b)
a0=new Int32Array(d)
B.m.a_(a0,0,d,-1)
a1=new A.ja(l,c,a,a0,k)
for(k=e.f,a0=l.c,a2=a0.length,a3=e.e,a4=a3.length,a5=l.b,l=a5.length,a6=0;a6<k;++a6){if(!(a6<a4))return A.a(a3,a6)
a7=a3[a6]
if(!(a7>=0&&a7<d))return A.a(c,a7)
c[a7]=1
a8=B.a.E(a7,3)===2?a7-2:a7+1
if(!(a8>=0&&a8<l))return A.a(a5,a8)
a8=a5[a8]
if(!(a8>=0&&a8<b))return A.a(a,a8)
a[a8]=1
a8=B.a.E(a7,3)===0?a7+2:a7-1
if(!(a8>=0&&a8<l))return A.a(a5,a8)
a8=a5[a8]
if(!(a8>=0&&a8<b))return A.a(a,a8)
a[a8]=1
if(!(a7<a2))return A.a(a0,a7)
a9=a0[a7]
if(a9!==-1){if(!(a9>=0&&a9<d))return A.a(c,a9)
c[a9]=1
a7=B.a.E(a9,3)===2?a9-2:a9+1
if(!(a7>=0&&a7<l))return A.a(a5,a7)
a7=a5[a7]
if(!(a7>=0&&a7<b))return A.a(a,a7)
a[a7]=1
a7=B.a.E(a9,3)===0?a9+2:a9-1
if(!(a7>=0&&a7<l))return A.a(a5,a7)
a7=a5[a7]
if(!(a7>=0&&a7<b))return A.a(a,a7)
a[a7]=1}}a1.mf()
e.b=a1}b2.Q.c6(b2.w.e)
for(s=r.length,f=0;f<s;++f){e=r[f]
b0=e.b.r
b1=b2.w.e
if(b0<b1)b0=b1
l=e.d
l.a=new Int32Array(b0)
l.b=new Int32Array(b0)
l.c=0}b2.j1(h)},
jP(){var s,r,q,p,o,n=this,m=n.a.aN()
if(m===0)return
s=n.w
s===$&&A.c()
if(m>s.a)throw A.d(A.k("invalid topology split count"))
for(s=n.y,r=0,q=0;q<m;++q){p=new A.kd()
r=p.a=n.a.aN()+r
o=n.a.aN()
if(o>r)throw A.d(A.k("invalid topology split"))
p.b=r-o
B.b.t(s,p)}n.a.ea(!1)
for(q=0;q<m;++q){if(!(q<s.length))return A.a(s,q)
s[q].c=n.a.dT(1)&1}n.a.eP()},
kE(a){var s,r,q=this.y
if(q.length===0)return null
s=B.b.gd3(q)
r=s.a
if(r>a)throw A.d(A.k("invalid topology split"))
if(r!==a)return null
if(0>=q.length)return A.a(q,-1)
q.pop()
return new A.ae(s.c,s.b)},
jy(f2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,e0=this,e1="empty active corner stack",e2="invalid C symbol",e3="vertex count exceeds header",e4="invalid S symbol",e5="invalid interior start face",e6=f2+e0.y.length+16,e7=new Int32Array(e6),e8=t.p,e9=A.C(e8,e8),f0=A.i([],t.t),f1=e0.z.length===0
e8=e0.at
e8===$&&A.c()
s=e8.length
e8=e0.w
e8===$&&A.c()
r=e8.b
q=e8.c
for(e8=r.length,p=r.$flags|0,o=q.length,n=q.$flags|0,m=0,l=0,k=0;k<f2;++k,l=j){j=l+1
i=e0.x
i===$&&A.c()
h=i.dU()
if(h===0){if(m===0)throw A.d(A.k(e1))
i=m-1
if(!(i>=0&&i<e6))return A.a(e7,i)
g=e7[i]
f=g<0
if(f)e=-1
else e=B.a.E(g,3)===2?g-2:g+1
if(!(e>=0&&e<e8))return A.a(r,e)
d=r[e]
e=e0.w.d
c=e.length
if(!(d>=0&&d<c))return A.a(e,d)
b=e[d]
if(b<0)a=-1
else a=B.a.E(b,3)===2?b-2:b+1
if(g===a)throw A.d(A.k(e2))
if(!(g>=0&&g<o))return A.a(q,g)
if(q[g]===-1){if(!(a>=0&&a<o))return A.a(q,a)
b=q[a]!==-1}else b=!0
if(b)throw A.d(A.k(e2))
a0=3*l
b=a0+1
n&2&&A.b(q)
q[g]=b
if(!(b<o))return A.a(q,b)
q[b]=g
a1=a0+2
if(!(a>=0&&a<o))return A.a(q,a)
q[a]=a1
if(!(a1<o))return A.a(q,a1)
q[a1]=a
if(f)f=-1
else f=B.a.E(g,3)===0?g+2:g-1
if(!(f>=0&&f<e8))return A.a(r,f)
a2=r[f]
f=B.a.E(a,3)===2?a-2:a+1
if(!(f>=0&&f<e8))return A.a(r,f)
a3=r[f]
if(d===a2||d===a3)throw A.d(A.k("non-manifold edge"))
p&2&&A.b(r)
if(!(a0<e8))return A.a(r,a0)
r[a0]=d
if(!(b<e8))return A.a(r,b)
r[b]=a3
if(!(a1<e8))return A.a(r,a1)
r[a1]=a2
e.$flags&2&&A.b(e)
if(!(a2>=0&&a2<c))return A.a(e,a2)
e[a2]=a1
f=e0.at
f.$flags&2&&A.b(f)
if(!(d<f.length))return A.a(f,d)
f[d]=0
e7[i]=a0
a4=!1}else{i=h===5
if(i||h===3){if(m===0)throw A.d(A.k(e1))
f=m-1
if(!(f>=0&&f<e6))return A.a(e7,f)
g=e7[f]
if(!(g>=0&&g<o))return A.a(q,g)
if(q[g]!==-1)throw A.d(A.k("invalid R or L symbol"))
a0=3*l
a5=a0+2
a6=a0+1
if(i)a7=a0
else{a7=a5
a5=a6
a6=a0}n&2&&A.b(q)
if(!(a5<o))return A.a(q,a5)
q[a5]=g
q[g]=a5
a8=e0.w.dP()
i=e0.w
if(i.e>s)throw A.d(A.k(e3))
p&2&&A.b(r)
if(!(a5<e8))return A.a(r,a5)
r[a5]=a8
i=i.d
i.$flags&2&&A.b(i)
e=i.length
if(!(a8<e))return A.a(i,a8)
i[a8]=a5
c=B.a.E(g,3)===0?g+2:g-1
if(!(c>=0&&c<e8))return A.a(r,c)
a9=r[c]
if(!(a7<e8))return A.a(r,a7)
r[a7]=a9
if(!(a9>=0&&a9<e))return A.a(i,a9)
i[a9]=a7
i=B.a.E(g,3)===2?g-2:g+1
if(!(i>=0&&i<e8))return A.a(r,i)
i=r[i]
if(!(a6<e8))return A.a(r,a6)
r[a6]=i
e7[f]=a0
a4=!0}else{i=h===1
if(i){if(m===0)throw A.d(A.k(e1));--m
if(!(m>=0&&m<e6))return A.a(e7,m)
a=e7[m]
b0=e9.i(0,k)
if(b0!=null){b1=m+1
e7[m]=b0
m=b1}if(m===0)throw A.d(A.k(e1))
f=m-1
if(!(f>=0&&f<e6))return A.a(e7,f)
g=e7[f]
if(g===a)throw A.d(A.k(e4))
if(!(g>=0&&g<o))return A.a(q,g)
if(q[g]===-1){if(!(a>=0&&a<o))return A.a(q,a)
e=q[a]!==-1}else e=!0
if(e)throw A.d(A.k(e4))
a0=3*l
e=a0+2
n&2&&A.b(q)
q[g]=e
if(!(e<o))return A.a(q,e)
q[e]=g
c=a0+1
if(!(a>=0&&a<o))return A.a(q,a)
q[a]=c
if(!(c<o))return A.a(q,c)
q[c]=a
b=B.a.E(g,3)===0?g+2:g-1
if(!(b>=0&&b<e8))return A.a(r,b)
b2=r[b]
p&2&&A.b(r)
if(!(a0<e8))return A.a(r,a0)
r[a0]=b2
b=B.a.E(g,3)===2?g-2:g+1
if(!(b>=0&&b<e8))return A.a(r,b)
b=r[b]
if(!(c<e8))return A.a(r,c)
r[c]=b
c=B.a.E(a,3)===0?a+2:a-1
if(!(c>=0&&c<e8))return A.a(r,c)
b3=r[c]
if(!(e<e8))return A.a(r,e)
r[e]=b3
c=e0.w.d
c.$flags&2&&A.b(c)
if(!(b3>=0&&b3<c.length))return A.a(c,b3)
c[b3]=e
b4=B.a.E(a,3)===2?a-2:a+1
if(!(b4>=0&&b4<e8))return A.a(r,b4)
b5=r[b4]
e0.x.hR(b2,b5)
e=e0.w.d
c=e.length
if(!(b5>=0&&b5<c))return A.a(e,b5)
b=e[b5]
e.$flags&2&&A.b(e)
if(!(b2>=0&&b2<c))return A.a(e,b2)
e[b2]=b
for(b6=b4;b6!==-1;){if(!(b6>=0&&b6<e8))return A.a(r,b6)
r[b6]=b2
c=B.a.E(b6,3)===2?b6-2:b6+1
if(!(c>=0&&c<o))return A.a(q,c)
b7=q[c]
b6=-1
if(!(b7<0)){c=B.a.E(b7,3)===2?b7-2:b7+1
b6=c}if(b6===b4)throw A.d(A.k("non-manifold S symbol"))}e[b5]=-1
if(f1)B.b.t(f0,b5)
e7[f]=a0}else{if(h===7){a0=3*l
b8=e0.w.dP()
e0.w.dP()
e0.w.dP()
f=e0.w
if(f.e>s)throw A.d(A.k(e3))
p&2&&A.b(r)
if(!(a0<e8))return A.a(r,a0)
r[a0]=b8
e=a0+1
c=b8+1
if(!(e<e8))return A.a(r,e)
r[e]=c
b=a0+2
a1=b8+2
if(!(b<e8))return A.a(r,b)
r[b]=a1
f=f.d
f.$flags&2&&A.b(f)
b9=f.length
if(!(b8<b9))return A.a(f,b8)
f[b8]=a0
if(!(c<b9))return A.a(f,c)
f[c]=e
if(!(a1<b9))return A.a(f,a1)
f[a1]=b
b1=m+1
if(!(m>=0&&m<e6))return A.a(e7,m)
e7[m]=a0}else throw A.d(A.k("invalid EdgeBreaker symbol"))
m=b1}a4=!i}}i=e0.x
f=m-1
if(!(f>=0&&f<e6))return A.a(e7,f)
i.hT(e7[f])
if(a4){c0=f2-k-1
for(;;){c1=e0.kE(c0)
if(c1==null)break
c2=c1.a
c3=c1.b
c4=e7[f]
c5=-1
if(c2===1){if(!(c4<0)){i=B.a.E(c4,3)===2?c4-2:c4+1
c5=i}}else if(!(c4<0)){i=B.a.E(c4,3)===0?c4+2:c4-1
c5=i}e9.h(0,f2-c3-1,c5)}}}if(e0.w.e>s)throw A.d(A.k(e3))
while(m>0){--m
if(!(m<e6))return A.a(e7,m)
a0=e7[m]
i=e0.x
i===$&&A.c()
c6=i.c
if(c6==null)A.D(A.k("missing start face data"))
if(c6.cZ()){i=e0.w
if(l>=i.a)throw A.d(A.k("too many interior faces"))
if(a0<0)f=-1
else f=B.a.E(a0,3)===2?a0-2:a0+1
if(!(f>=0&&f<e8))return A.a(r,f)
c7=r[f]
i=i.d
f=i.length
if(!(c7>=0&&c7<f))return A.a(i,c7)
e=i[c7]
if(e<0)a=-1
else a=B.a.E(e,3)===2?e-2:e+1
if(a<0)e=-1
else e=B.a.E(a,3)===2?a-2:a+1
if(!(e>=0&&e<e8))return A.a(r,e)
c8=r[e]
if(!(c8>=0&&c8<f))return A.a(i,c8)
i=i[c8]
if(i<0)c9=-1
else c9=B.a.E(i,3)===2?i-2:i+1
if(a0===a||a0===c9||a===c9)throw A.d(A.k(e5))
if(!(a0>=0&&a0<o))return A.a(q,a0)
i=!0
if(q[a0]===-1){if(!(a>=0&&a<o))return A.a(q,a)
if(q[a]===-1){if(!(c9>=0&&c9<o))return A.a(q,c9)
i=q[c9]!==-1}}if(i)throw A.d(A.k(e5))
if(c9<0)i=-1
else i=B.a.E(c9,3)===2?c9-2:c9+1
if(!(i>=0&&i<e8))return A.a(r,i)
d0=r[i]
j=l+1
d1=3*l
n&2&&A.b(q)
if(!(d1<o))return A.a(q,d1)
q[d1]=a0
q[a0]=d1
i=d1+1
if(!(i<o))return A.a(q,i)
q[i]=a
if(!(a>=0&&a<o))return A.a(q,a)
q[a]=i
f=d1+2
if(!(f<o))return A.a(q,f)
q[f]=c9
if(!(c9>=0&&c9<o))return A.a(q,c9)
q[c9]=f
p&2&&A.b(r)
if(!(d1<e8))return A.a(r,d1)
r[d1]=c8
if(!(i<e8))return A.a(r,i)
r[i]=d0
if(!(f<e8))return A.a(r,f)
r[f]=c7
f=e0.at
f.$flags&2&&A.b(f)
i=f.length
if(!(c8<i))return A.a(f,c8)
f[c8]=0
if(!(d0>=0&&d0<i))return A.a(f,d0)
f[d0]=0
if(!(c7<i))return A.a(f,c7)
f[c7]=0
l=j}}e6=e0.w
if(l!==e6.a)throw A.d(A.k("face count mismatch"))
d2=e6.e
for(e6=f0.length,d3=0;d3<f0.length;f0.length===e6||(0,A.I)(f0),++d3){d4=f0[d3]
d5=d2-1
o=e0.w.d
n=o.length
for(;;){if(!(d5>=0&&d5<n))return A.a(o,d5)
d6=o[d5]
if(!(d6===-1))break;--d2
d5=d2-1}if(d5<d4)continue
for(d7=d6,d8=!0;d7!==-1;){if(!(d7>=0&&d7<e8))return A.a(r,d7)
if(r[d7]!==d5)throw A.d(A.k("invalid connectivity"))
p&2&&A.b(r)
r[d7]=d4
o=e0.w
if(d8){d9=o.fd(d7)
o=d9===-1
if(o)d7=e0.w.bx(d6)
else{if(d9===d6)break
d7=d9}d8=!o}else d7=o.bx(d7)}o=e0.w.d
n=o.length
if(!(d5<n))return A.a(o,d5)
i=o[d5]
o.$flags&2&&A.b(o)
if(!(d4>=0&&d4<n))return A.a(o,d4)
o[d4]=i
o[d5]=-1
o=e0.at
i=o.length
if(!(d5<i))return A.a(o,d5)
n=o[d5]
o.$flags&2&&A.b(o)
if(!(d4<i))return A.a(o,d4)
o[d4]=n
o[d5]=0;--d2}return d2},
jt(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this.w
d===$&&A.c()
s=d.c
r=this.x
r===$&&A.c()
q=r.d
p=d.a*3
for(d=s.length,r=this.z,o=0;o<p;o+=3){n=B.a.F(o,3)
for(m=0;m<3;++m){l=o+m
if(!(l<d))return A.a(s,l)
k=s[l]
if(k===-1)for(j=r.length,i=0;i<j;++i){h=r[i]
g=h.e
f=h.f++
g.$flags&2&&A.b(g)
if(!(f<g.length))return A.a(g,f)
g[f]=l}else if(B.a.F(k,3)>=n)for(e=0;e<r.length;++e){if(!(e<q.length))return A.a(q,e)
if(q[e].cZ()){if(!(e<r.length))return A.a(r,e)
h=r[e]
j=h.e
g=h.f++
j.$flags&2&&A.b(j)
if(!(g<j.length))return A.a(j,g)
j[g]=l}}}}},
j1(a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6=this,a7=a6.w
a7===$&&A.c()
s=a7.a*3
r=new Int32Array(s)
a6.d=r
q=a6.z
p=q.length
if(p===0){B.m.bT(r,0,a7.b)
a6.b=a8
return}o=new Int32Array(s)
n=a7.e
m=a7.d
a7=A.i([],t.aQ)
for(r=q.length,l=0;l<q.length;q.length===r||(0,A.I)(q),++l)a7.push(q[l].b.d)
r=A.i([],t.a)
for(k=q.length,l=0;l<q.length;q.length===k||(0,A.I)(q),++l)r.push(q[l].b.c)
for(q=m.length,j=0,i=0;i<n;++i){if(!(i<q))return A.a(m,i)
h=m[i]
if(h===-1)continue
k=a6.at
k===$&&A.c()
if(!(i<k.length))return A.a(k,i)
k=k[i]===0
g=!k
f=r.length
e=0
for(;;){if(!(e<p&&!g))break
if(!(e<f))return A.a(r,e)
d=r[e]
if(!(i<d.length))return A.a(d,i)
g=d[i]!==0;++e}if(!g){c=j+1
if(!(h>=0&&h<s))return A.a(o,h)
o[h]=j
b=a6.w.bx(h)
for(;;){if(!(b!==-1&&b!==h))break
if(!(b>=0&&b<s))return A.a(o,b)
o[b]=j
b=a6.w.bx(b)}j=c
continue}if(k)for(a=h,e=0;e<p;++e){if(!(e<r.length))return A.a(r,e)
k=r[e]
if(!(i<k.length))return A.a(k,i)
if(k[i]===0)continue
if(!(e<a7.length))return A.a(a7,e)
a0=a7[e]
k=a0.length
if(!(h>=0&&h<k))return A.a(a0,h)
a1=a0[h]
a2=a6.w.bx(h)
for(;;){if(!(a2!==h)){a3=!1
break}if(a2===-1)throw A.d(A.k("invalid connectivity"))
if(!(a2>=0&&a2<k))return A.a(a0,a2)
if(a0[a2]!==a1){a=a2
a3=!0
break}a2=a6.w.bx(a2)}if(a3)break}else a=h
c=j+1
if(!(a>=0&&a<s))return A.a(o,a)
o[a]=j
h=a6.w.bx(a)
a4=a
j=c
for(;;){if(!(h!==-1&&h!==a))break
k=a7.length
e=0
for(;;){if(!(e<p)){a5=!1
break}if(!(e<k))return A.a(a7,e)
a0=a7[e]
f=a0.length
if(!(h>=0&&h<f))return A.a(a0,h)
d=a0[h]
if(!(a4>=0&&a4<f))return A.a(a0,a4)
if(d!==a0[a4]){a5=!0
break}++e}if(a5){c=j+1
k=j
j=c}else{if(!(a4>=0&&a4<s))return A.a(o,a4)
k=o[a4]}if(!(h>=0&&h<s))return A.a(o,h)
o[h]=k
b=a6.w.bx(h)
a4=h
h=b}}B.m.bT(a6.d,0,o)
a6.b=j},
j2(a){var s,r,q,p,o,n
for(s=this.z,r=s.length,q=this.f,p=0;p<s.length;s.length===r||(0,A.I)(s),++p){o=s[p]
n=o.a
if(n<0||n>=q.length)continue
if(!(n>=0&&n<q.length))return A.a(q,n)
if(B.b.a7(q[n].b,a))return o.c?o.b:null}return null},
j3(a){var s,r,q,p,o,n
for(s=this.z,r=s.length,q=this.f,p=0;p<s.length;s.length===r||(0,A.I)(s),++p){o=s[p]
n=o.a
if(n<0||n>=q.length)continue
if(!(n>=0&&n<q.length))return A.a(q,n)
if(B.b.a7(q[n].b,a))return o.d}return this.Q},
eM(a,b,c){var s,r=this.j3(c),q=this.j2(c)
if(q==null){s=this.w
s===$&&A.c()}else s=q
return A.xU(a,b,new A.lD(s,r.b,r.a))},
hA(a){var s,r,q,p,o,n,m,l=this,k=l.a.eO(),j=l.a.aM()
if(k>=0){s=l.z
if(k>=s.length)throw A.d(A.k("invalid attribute data id"))
s=s[k]
if(s.a>=0)throw A.d(A.k("duplicate attribute data id"))
s.a=a}else{if(l.as>=0)throw A.d(A.k("duplicate position attribute decoder"))
l.as=a}r=l.a.aM()
if(r>=2)throw A.d(A.k("unknown traversal method "+r))
if(j===0){if(k<0)q=l.Q
else{s=l.z
if(!(k<s.length))return A.a(s,k)
s=s[k]
q=s.d
s.c=!1}s=l.w
s===$&&A.c()
p=s}else{if(j===1){if(r!==0||k<0)throw A.d(A.k("invalid corner attribute decoder"))
s=l.z
if(!(k>=0&&k<s.length))return A.a(s,k)
s=s[k]
q=s.d
s=s.b
s.toString}else throw A.d(A.k("unsupported attribute element type "+j))
p=s}if(r===1){s=t.t
s=A.i([A.i([],s),A.i([],s),A.i([],s)],t.S)
o=new A.j9(s,new Int32Array(0))}else o=new A.ii()
s=l.d
n=l.b
m=new A.jj(s,n,q,o,new Int32Array(0))
o.a=p
o.b=new A.lC(s,m,q)
s=p.ge_()
o.c=new Uint8Array(s)
s=p.geX()
o.d=new Uint8Array(s)
o.e=0
return A.pB(m)}}
A.fL.prototype={
f3(a){},
f8(){var s,r,q,p=this,o=null,n=p.a
n===$&&A.c()
n=A.a4(n.a,n.c,o)
s=p.a.d
r=new A.cm(n,A.a7(n,0,o),s)
q=r.ea(!0)
p.b=r
n=A.a4(n,r.c,o)
s=p.a.d
s=new A.cm(n,A.a7(n,0,o),s)
p.a=s
if(q>n.length)A.D(A.k("traversal section truncated"))
s.eJ(q)
p.fE()
p.fu()
n=p.a
n=A.a4(n.a,n.c,o)
s=p.a.d
return new A.cm(n,A.a7(n,0,o),s)},
dU(){var s=this.b,r=s.dT(1)
if(r===0)return r
return(r|s.dT(2)<<1)>>>0},
hT(a){},
hR(a,b){},
fE(){var s=new A.cD(new Uint8Array(0)),r=this.a
r===$&&A.c()
s.c3(r)
this.c=s},
fu(){var s,r,q,p
for(s=this.d,r=0;r<this.e;++r){q=new A.cD(new Uint8Array(0))
p=this.a
p===$&&A.c()
q.c3(p)
B.b.t(s,q)}}}
A.jc.prototype={
f3(a){this.r=a},
f8(){var s,r,q,p,o,n,m,l=this
l.fE()
l.fu()
s=l.a
s===$&&A.c()
s=A.a4(s.a,s.c,null)
r=l.a.d
q=new A.cm(s,A.a7(s,0,null),r)
r=l.r
l.y=new Int32Array(r)
for(s=l.z,r=l.Q,p=l.f.a,o=0;o<6;++o){n=q.aN()
if(n>p)throw A.d(A.k("invalid valence symbol count"))
m=new Uint32Array(n)
if(n>0)A.pe(n,1,q,m)
B.b.t(s,m)
B.b.t(r,n)}return q},
dU(){var s,r,q,p=this,o=p.x
if(o===-1)return p.w=7
s=p.Q
if(!(o>=0&&o<s.length))return A.a(s,o)
r=s[o]-1
B.b.h(s,o,r)
if(r<0)return 9
o=p.z
s=p.x
if(!(s>=0&&s<o.length))return A.a(o,s)
s=o[s]
if(!(r<s.length))return A.a(s,r)
q=s[r]
if(q>4)return 9
return p.w=B.ls[q]},
hT(a){var s,r,q,p,o,n,m=this,l=m.f.b,k=A.eY(a),j=A.eZ(a)
switch(m.w){case 0:case 1:s=m.y
r=l.length
if(!(k>=0&&k<r))return A.a(l,k)
q=l[k]
p=s.length
if(!(q>=0&&q<p))return A.a(s,q)
o=s[q]
s.$flags&2&&A.b(s)
s[q]=o+1
if(!(j>=0&&j<r))return A.a(l,j)
r=l[j]
if(!(r>=0&&r<p))return A.a(s,r)
s[r]=s[r]+1
break
case 5:s=m.y
r=l.length
if(!(a>=0&&a<r))return A.a(l,a)
q=l[a]
p=s.length
if(!(q>=0&&q<p))return A.a(s,q)
o=s[q]
s.$flags&2&&A.b(s)
s[q]=o+1
if(!(k>=0&&k<r))return A.a(l,k)
o=l[k]
if(!(o>=0&&o<p))return A.a(s,o)
s[o]=s[o]+1
if(!(j>=0&&j<r))return A.a(l,j)
r=l[j]
if(!(r>=0&&r<p))return A.a(s,r)
s[r]=s[r]+2
break
case 3:s=m.y
r=l.length
if(!(a>=0&&a<r))return A.a(l,a)
q=l[a]
p=s.length
if(!(q>=0&&q<p))return A.a(s,q)
o=s[q]
s.$flags&2&&A.b(s)
s[q]=o+1
if(!(k>=0&&k<r))return A.a(l,k)
o=l[k]
if(!(o>=0&&o<p))return A.a(s,o)
s[o]=s[o]+2
if(!(j>=0&&j<r))return A.a(l,j)
r=l[j]
if(!(r>=0&&r<p))return A.a(s,r)
s[r]=s[r]+1
break
case 7:s=m.y
r=l.length
if(!(a>=0&&a<r))return A.a(l,a)
q=l[a]
p=s.length
if(!(q>=0&&q<p))return A.a(s,q)
o=s[q]
s.$flags&2&&A.b(s)
s[q]=o+2
if(!(k>=0&&k<r))return A.a(l,k)
o=l[k]
if(!(o>=0&&o<p))return A.a(s,o)
s[o]=s[o]+2
if(!(j>=0&&j<r))return A.a(l,j)
r=l[j]
if(!(r>=0&&r<p))return A.a(s,r)
s[r]=s[r]+2
break}s=m.y
if(!(k>=0&&k<l.length))return A.a(l,k)
r=l[k]
if(!(r>=0&&r<s.length))return A.a(s,r)
n=s[r]
if(n<2)n=2
else if(n>7)n=7
m.x=n-2},
hR(a,b){var s,r=this.y,q=r.length
if(!(a>=0&&a<q))return A.a(r,a)
s=r[a]
if(!(b>=0&&b<q))return A.a(r,b)
q=r[b]
r.$flags&2&&A.b(r)
r[a]=s+q}}
A.kJ.prototype={}
A.nB.prototype={
$1(a){var s,r,q=this.a,p=q.gn(q)
q.t(0,a)
s=a.length
r=B.a.E(4-B.a.E(s,4),4)
if(r!==0)q.t(0,new Uint8Array(r))
q=this.b
B.b.t(q,new A.bp(s,p,null,null))
return q.length-1},
$S:45}
A.kI.prototype={
lm(a){var s,r,q,p
for(s=this.d,r=s.length,q=0;q<r;++q){p=s[q]
if(p.e===a)return p}return null}}
A.il.prototype={
m0(a){var s,r,q
for(s=this.e,r=s.length,q=0;q<r;++q)if(s[q].a===a)return q
return-1},
m4(a){var s,r
if(a<0||a>=this.r.length)return null
s=this.f
r=this.r
if(!(a>=0&&a<r.length))return A.a(r,a)
r=r[a]
if(!(r<s.length))return A.a(s,r)
return s[r].m3(a)},
eM(a,b,c){return null},
lD(){var s,r,q,p,o,n,m,l=this,k=l.a.aM()
for(s=l.f,r=0;r<k;++r)B.b.t(s,l.hA(r))
for(q=s.length,p=0;p<s.length;s.length===q||(0,A.I)(s),++p)s[p].lx(l.a,l)
for(q=l.r,r=0;o=s.length,r<o;++r)for(o=s[r].b,n=o.length,p=0;p<o.length;o.length===n||(0,A.I)(o),++p){m=o[p]
while(q.length<=m)B.b.t(q,0)
B.b.h(q,m,r)}for(p=0;p<s.length;s.length===o||(0,A.I)(s),++p)s[p].lw(l.a,l)},
$iob:1}
A.jF.prototype={
hD(){var s,r,q,p=this
p.c=p.a.aN()
p.b=p.a.aN()
s=p.c
if(s>1431655765)throw A.d(A.k("too many faces"))
r=p.a
if(s>B.a.F(r.a.length-r.c,3))throw A.d(A.k("face count exceeds stream size"))
p.d=new Int32Array(s*3)
q=r.aM()
if(q===0)p.jx()
else if(q===1)p.jQ()
else throw A.d(A.k("unknown sequential connectivity method"))},
jx(){var s,r,q,p,o,n,m=this.c*3,l=new Uint32Array(m)
A.pe(m,1,this.a,l)
for(s=this.d,r=s.$flags|0,q=0,p=0;p<m;++p){o=l[p]
n=o>>>1
if((o&1)!==0){if(n>q)throw A.d(A.k("negative index"))
n=-n}else if(n>2147483647-q)throw A.d(A.k("index overflow"))
q+=n
r&2&&A.b(s)
if(!(p<s.length))return A.a(s,p)
s[p]=q}},
jQ(){var s,r,q,p,o,n,m,l=this,k="stream truncated",j=l.c*3,i=l.b
if(i<256)for(s=0;s<j;++s){i=l.d
r=l.a
q=r.c
p=q+1
o=r.a
n=o.length
if(p>n)A.D(A.k(k))
r.c=p
if(!(q>=0&&q<n))return A.a(o,q)
r=o[q]
i.$flags&2&&A.b(i)
if(!(s<i.length))return A.a(i,s)
i[s]=r}else if(i<65536)for(s=0;s<j;++s){i=l.d
r=l.a
q=r.c
if(q+2>r.a.length)A.D(A.k(k))
m=r.b.getUint16(q,!0)
r.c+=2
i.$flags&2&&A.b(i)
if(!(s<i.length))return A.a(i,s)
i[s]=m}else if(i<2097152)for(s=0;s<j;++s){i=l.d
r=l.a.aN()
i.$flags&2&&A.b(i)
if(!(s<i.length))return A.a(i,s)
i[s]=r}else for(s=0;s<j;++s){i=l.d
r=l.a
q=r.c
if(q+4>r.a.length)A.D(A.k(k))
m=r.b.getUint32(q,!0)
r.c+=4
i.$flags&2&&A.b(i)
if(!(s<i.length))return A.a(i,s)
i[s]=m}},
hA(a){return A.pB(new A.j7(this.b))}}
A.lD.prototype={}
A.je.prototype={}
A.jh.prototype={
cE(a,b,c,d,e){var s,r,q,p,o,n,m,l,k,j=this.a
j.c6(d)
s=this.b
r=s.a
q=r.gbQ()
p=r.gbK()
o=s.c
n=s.b
m=new Int32Array(d)
j.aY(m,0,a,0,b,0)
for(s=n.length,l=1;l<s;++l){k=l*d
if(A.p5(l,n[l],q,p,o,b,d,m))j.aY(m,0,a,k,b,k)
else j.aY(b,k-d,a,k,b,k)}}}
A.jg.prototype={
cE(a,b,a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=this.a
c.c6(a1)
s=this.b
r=s.a
q=r.gbQ()
p=r.gbK()
o=s.c
n=s.b
m=new Int32Array(a1)
l=new Int32Array(a1)
c.aY(m,0,a,0,b,0)
for(s=n.length,k=1;k<s;++k){j=n[k]
B.m.a_(m,0,a1,0)
for(i=j,h=0;i!==-1;){if(A.p5(k,i,q,p,o,b,a1,l)){for(g=0;g<a1;++g){f=m[g]
e=l[g]
if(!(g<a1))return A.a(m,g)
m[g]=f+e}++h}i=r.bx(i)
if(i===j)i=-1}d=k*a1
if(h===0)c.aY(b,d-a1,a,d,b,d)
else{for(g=0;g<a1;++g){f=B.a.T(m[g],h)
if(!(g<a1))return A.a(m,g)
m[g]=f}c.aY(m,0,a,d,b,d)}}}}
A.jd.prototype={
d_(a){var s,r,q,p,o,n,m,l
for(s=this.b.a,r=this.d,q=0;q<4;++q){p=a.aN()
if(p>s.gdZ())throw A.d(A.k("invalid crease edge flag count"))
if(p>0){o=new Uint8Array(p)
n=new A.cD(new Uint8Array(0))
n.c3(a)
for(m=0;m<p;++m){l=n.cZ()?1:0
if(!(m<p))return A.a(o,m)
o[m]=l}B.b.h(r,q,o)}}this.fb(a)},
cE(a8,a9,b0,b1,b2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7=this.a
a7.c6(b1)
s=this.b
r=s.a
q=r.gbQ()
p=r.gbK()
o=s.c
n=s.b
m=J.dh(4,t.e)
for(l=0;l<4;++l)m[l]=new Int32Array(b1)
k=new Int32Array(4)
j=new Int32Array(b1)
if(0>=m.length)return A.a(m,0)
a7.aY(m[0],0,a8,0,a9,0)
for(s=n.length,i=this.d,h=1;h<s;++h){g=n[h]
for(f=g,e=0,d=!0;f!==-1;){if(!(e<m.length))return A.a(m,e)
if(A.p5(h,f,q,p,o,a9,b1,m[e])){++e
if(e===4)break}f=d?r.fd(f):r.bx(f)
if(f===g)break
if(f===-1&&d){f=r.bx(g)
d=!1}}c=0
if(e>0){B.m.a_(j,0,b1,0)
b=e-1
for(a=m.length,a0=0;a0<e;++a0){if(!(b<4))return A.a(k,b)
a1=k[b]
if(!(b<4))return A.a(k,b)
k[b]=a1+1
a2=i[b]
a3=a2.length
if(a3<=a1)throw A.d(A.k("crease edge flags exhausted"))
if(!(a1>=0))return A.a(a2,a1)
if(a2[a1]===0){++c
for(a4=0;a4<b1;++a4){a3=j[a4]
if(!(a0<a))return A.a(m,a0)
a5=m[a0]
if(!(a4<a5.length))return A.a(a5,a4)
a5=a5[a4]
if(!(a4<b1))return A.a(j,a4)
j[a4]=a3+a5}}}}a6=h*b1
if(c===0)a7.aY(a9,a6-b1,a8,a6,a9,a6)
else{for(a4=0;a4<b1;++a4){a=B.a.T(j[a4],c)
if(!(a4<b1))return A.a(j,a4)
j[a4]=a}a7.aY(j,0,a8,a6,a9,a6)}}}}
A.ji.prototype={
geW(){return 1},
eZ(a){return 0},
e5(a){if(a.a!==0||a.b!==3)throw A.d(A.k("tex coords prediction needs int32 vec3 positions"))
this.d=a},
d_(a){var s,r,q,p,o,n=this,m=a.cF()
if(m<0)throw A.d(A.k("invalid orientation count"))
n.e=new Uint8Array(m)
n.f=m
s=new A.cD(new Uint8Array(0))
s.c3(a)
for(r=!0,q=0;q<m;++q){if(!s.cZ())r=!r
p=n.e
o=r?1:0
p.$flags&2&&A.b(p)
if(!(q<p.length))return A.a(p,q)
p[q]=o}n.fb(a)},
cE(a,b,c,d,e){var s,r,q,p,o,n,m,l,k=this
if(d!==2)throw A.d(A.k("tex coords prediction needs 2 components"))
s=k.d
if(s==null)throw A.d(A.k("missing position parent attribute"))
r=k.a
r.c6(d)
q=k.b.b
p=q.length
o=A.r4(s,e,p)
for(n=k.r,m=0;m<p;++m){k.jf(q[m],b,m,o)
l=m*2
r.aY(n,0,a,l,b,l)}},
jf(f2,f3,f4,f5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,e0,e1,e2,e3,e4,e5,e6=this,e7="tex coords prediction overflow",e8="orientation bits exhausted",e9=e6.b,f0=e9.a.gbK(),f1=e9.c
e9=A.eY(f2)
s=f0.length
if(!(e9>=0&&e9<s))return A.a(f0,e9)
e9=f0[e9]
r=f1.length
if(!(e9>=0&&e9<r))return A.a(f1,e9)
q=f1[e9]
e9=A.eZ(f2)
if(!(e9>=0&&e9<s))return A.a(f0,e9)
e9=f0[e9]
if(!(e9>=0&&e9<r))return A.a(f1,e9)
p=f1[e9]
if(p<f4&&q<f4){o=q*2
n=p*2
e9=f3.length
if(!(o>=0&&o<e9))return A.a(f3,o)
m=f3[o]
s=o+1
if(!(s<e9))return A.a(f3,s)
l=f3[s]
if(!(n>=0&&n<e9))return A.a(f3,n)
k=f3[n]
s=n+1
if(!(s<e9))return A.a(f3,s)
j=f3[s]
if(k===m&&j===l){e9=e6.r
e9.$flags&2&&A.b(e9)
e9[0]=k
e9[1]=j
return}i=f4*3
e9=f5.length
if(!(i<e9))return A.a(f5,i)
h=f5[i]
s=i+1
if(!(s<e9))return A.a(f5,s)
g=f5[s]
s=i+2
if(!(s<e9))return A.a(f5,s)
f=f5[s]
i=q*3
if(!(i>=0&&i<e9))return A.a(f5,i)
e=f5[i]
s=i+1
if(!(s<e9))return A.a(f5,s)
d=f5[s]
s=i+2
if(!(s<e9))return A.a(f5,s)
c=f5[s]
i=p*3
if(!(i>=0&&i<e9))return A.a(f5,i)
b=f5[i]
s=i+1
if(!(s<e9))return A.a(f5,s)
a=f5[s]
s=i+2
if(!(s<e9))return A.a(f5,s)
a0=b-e
a1=a-d
a2=f5[s]-c
a3=a0*a0+a1*a1+a2*a2
if(a3!==0){a4=h-e
a5=g-d
a6=f-c
a7=a0*a4+a1*a5+a2*a6
a8=k-m
a9=j-l
b0=Math.abs(m)
b1=Math.abs(l)
b0=b0>b1?b0:b1
if(b0>9223372036854776e3/a3)throw A.d(A.k(e7))
b2=Math.abs(a8)
b3=Math.abs(a9)
b2=b2>b3?b2:b3
b4=Math.abs(a7)
e9=b2>0
if(e9&&b4>9223372036854776e3/b2)throw A.d(A.k(e7))
b5=Math.abs(a0)
b6=Math.abs(a1)
if(b6>b5)b5=b6
b6=Math.abs(a2)
if(b6>b5)b5=b6
s=9007199254740992/a3
r=!0
if(!(a4*a4+a5*a5+a6*a6>s))if(!(b0>s))if(!(e9&&b4>9007199254740992/b2))e9=b5>0&&b4>9007199254740992/b5
else e9=r
else e9=r
else e9=r
if(e9){b7=[A.bh(h),A.bh(g),A.bh(f)]
b8=[A.bh(e),A.bh(d),A.bh(c)]
b9=[A.bh(a0),A.bh(a1),A.bh(a2)]
c0=A.bh(m)
c1=A.bh(l)
c2=A.bh(a3)
e9=b7[0]
s=b8[0]
a4=e9.ac(0,s)
r=b7[1]
c3=b8[1]
a5=r.ac(0,c3)
c4=b7[2]
c5=b8[2]
a6=c4.ac(0,c5)
b5=b9[0]
c6=b5.aw(0,a4)
b6=b9[1]
c6=c6.aj(0,b6.aw(0,a5))
c7=b9[2]
a7=c6.aj(0,c7.aw(0,a6))
a8=A.bh(k).ac(0,c0)
a9=A.bh(j).ac(0,c1)
c6=c0.a
c8=c6?c0.au(0):c0
c9=c1.a
if(c8.aJ(0,c9?c1.au(0):c1)>0)b0=c6?c0.au(0):c0
else b0=c9?c1.au(0):c1
c6=$.rJ()
if(b0.aJ(0,c6.T(0,c2))>0)A.D(A.k(e7))
c8=a8.a
c9=c8?a8.au(0):a8
d0=a9.a
if(c9.aJ(0,d0?a9.au(0):a9)>0)b2=c8?a8.au(0):a8
else b2=d0?a9.au(0):a9
c8=$.by()
if(b2.aJ(0,c8)>0){c9=a7.a?a7.au(0):a7
c9=c9.aJ(0,c6.T(0,b2))>0}else c9=!1
if(c9)A.D(A.k(e7))
d1=c0.aw(0,c2).aj(0,a7.aw(0,a8)).a6(0,64)
d2=c1.aw(0,c2).aj(0,a7.aw(0,a9)).a6(0,64)
d3=b5.a?b5.au(0):b5
c9=b6.a
if((c9?b6.au(0):b6).aJ(0,d3)>0)d3=c9?b6.au(0):b6
c9=c7.a
if((c9?c7.au(0):c7).aJ(0,d3)>0)d3=c9?c7.au(0):c7
if(d3.aJ(0,c8)>0){c8=a7.a?a7.au(0):a7
c6=c8.aJ(0,c6.T(0,d3))>0}else c6=!1
if(c6)A.D(A.k(e7))
d4=s.aj(0,a7.aw(0,b5).T(0,c2))
d5=c3.aj(0,a7.aw(0,b6).T(0,c2))
d6=c5.aj(0,a7.aw(0,c7).T(0,c2))
d7=e9.ac(0,d4)
d8=r.ac(0,d5)
d9=c4.ac(0,d6)
e9=d7.aw(0,d7).aj(0,d8.aw(0,d8)).aj(0,d9.aw(0,d9)).aw(0,c2)
s=$.bP()
e0=A.u9(e9.aW(0,s.L(0,64).ac(0,s)))
e1=a9.aw(0,e0).a6(0,64)
e2=a8.au(0).aw(0,e0).a6(0,64)
e9=e6.f
if(e9===0)A.D(A.k(e8))
r=e6.e;--e9
e6.f=e9
if(!(e9>=0&&e9<r.length))return A.a(r,e9)
if(r[e9]!==0){e3=d1.aW(0,s.L(0,64).ac(0,s)).aj(0,e1.aW(0,s.L(0,64).ac(0,s))).aW(0,s.L(0,64).ac(0,s))
e4=d2.aW(0,s.L(0,64).ac(0,s)).aj(0,e2.aW(0,s.L(0,64).ac(0,s))).aW(0,s.L(0,64).ac(0,s))}else{e3=d1.aW(0,s.L(0,64).ac(0,s)).ac(0,e1.aW(0,s.L(0,64).ac(0,s))).aW(0,s.L(0,64).ac(0,s))
e4=d2.aW(0,s.L(0,64).ac(0,s)).ac(0,e2.aW(0,s.L(0,64).ac(0,s))).aW(0,s.L(0,64).ac(0,s))}e9=e6.r
s=e3.a6(0,64).T(0,c2).a6(0,32).j(0)
e9.$flags&2&&A.b(e9)
e9[0]=s
e9[1]=e4.a6(0,64).T(0,c2).a6(0,32).j(0)
return}d1=m*a3+a7*a8
d2=l*a3+a7*a9
if(b5>0&&b4>9223372036854776e3/b5)throw A.d(A.k(e7))
d7=h-(e+B.a.T(a7*a0,a3))
d8=g-(d+B.a.T(a7*a1,a3))
d9=f-(c+B.a.T(a7*a2,a3))
e0=B.c.cG(Math.sqrt((d7*d7+d8*d8+d9*d9)*a3))
e1=a9*e0
e2=-a8*e0
e9=e6.f
if(e9===0)throw A.d(A.k(e8))
s=e6.e;--e9
e6.f=e9
if(!(e9>=0&&e9<s.length))return A.a(s,e9)
r=e6.r
c3=r.$flags|0
if(s[e9]!==0){e9=B.a.T(d1+e1,a3)
c3&2&&A.b(r)
r[0]=e9
r[1]=B.a.T(d2+e2,a3)}else{e9=B.a.T(d1-e1,a3)
c3&2&&A.b(r)
r[0]=e9
r[1]=B.a.T(d2-e2,a3)}return}}if(q<f4)e5=q*2
else if(f4>0)e5=(f4-1)*2
else{e9=e6.r
e9.$flags&2&&A.b(e9)
e9[0]=0
e9[1]=0
return}e9=e6.r
s=f3.length
if(!(e5>=0&&e5<s))return A.a(f3,e5)
r=f3[e5]
e9.$flags&2&&A.b(e9)
e9[0]=r
r=e5+1
if(!(r<s))return A.a(f3,r)
e9[1]=f3[r]}}
A.jf.prototype={
geW(){return 1},
eZ(a){return 0},
e5(a){if(a.a!==0||a.b!==3)throw A.d(A.k("normal prediction needs int32 vec3 positions"))
this.f=a},
d_(a){this.a.dV(a)
this.e.c3(a)},
cE(a8,a9,b0,b1,b2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6=this,a7=a6.f
if(a7==null)throw A.d(A.k("missing position parent attribute"))
s=a6.d
r=t.bj.a(a6.a)
s.e7(r.a.a)
q=a6.b
p=q.b
o=p.length
n=A.r4(a7,b2,o)
m=q.a
l=m.gbK()
k=m.gbQ()
j=q.c
i=m.gdZ()
h=new Int32Array(i)
for(q=j.length,g=l.length,f=0;f<i;++f){if(!(f<g))return A.a(l,f)
e=l[f]
if(e<0)d=-1
else{if(!(e<q))return A.a(j,e)
d=j[e]*3}h[f]=d}c=new Int32Array(3)
b=new Int32Array(2)
for(q=a6.e,a=0;a<o;++a){a6.je(p[a],n,h,k,c)
g=c[0]
d=c[1]
a0=c[2]
a1=Math.abs(g)+Math.abs(d)+Math.abs(a0)
a2=s.e
if(a1===0)c[0]=a2
else{c[0]=B.a.T(g*a2,a1)
c[1]=B.a.T(d*a2,a1)
if(a0>=0)c[2]=a2-Math.abs(c[0])-Math.abs(c[1])
else c[2]=-(a2-Math.abs(c[0])-Math.abs(c[1]))}if(q.cZ()){c[0]=-c[0]
c[1]=-c[1]
c[2]=-c[2]}if(c[0]>=0){g=c[1]
d=s.e
a3=g+d
a4=c[2]+d}else{g=c[1]
if(g<0){d=c[2]
a3=Math.abs(d)}else{d=s.c
a0=c[2]
a3=d-Math.abs(a0)
d=a0}a4=Math.abs(g)
a4=d<0?a4:s.c-a4}g=a3===0
d=!0
if(!(g&&a4===0))if(!(g&&a4===s.c))d=a3===s.c&&a4===0
if(d){a3=s.c
a4=a3}else if(g&&a4>s.e){g=s.e
a4=g-(a4-g)}else{g=s.c
if(a3===g&&a4<s.e){g=s.e
a4=g+(g-a4)}else if(a4===g&&a3<s.e){g=s.e
a3=g+(g-a3)}else if(a4===0&&a3>s.e){g=s.e
a3=g-(a3-g)}}b[0]=a3
b[1]=a4
a5=a*2
r.aY(b,0,a8,a5,a9,a5)}},
je(b1,b2,b3,b4,b5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0=b3.length
if(!(b1>=0&&b1<b0))return A.a(b3,b1)
s=b3[b1]
r=b2.length
if(!(s>=0&&s<r))return A.a(b2,s)
q=b2[s]
p=s+1
if(!(p<r))return A.a(b2,p)
o=b2[p]
p=s+2
if(!(p<r))return A.a(b2,p)
n=b2[p]
for(p=b4.length,m=b1-1,l=b1+2,k=b1,j=0,i=0,h=0,g=!0;k>=0;){f=B.a.E(k,3)===2?k-2:k+1
e=B.a.E(k,3)===0?k+2:k-1
if(!(f>=0&&f<b0))return A.a(b3,f)
d=b3[f]
if(!(d>=0&&d<r))return A.a(b2,d)
c=b2[d]-q
b=d+1
if(!(b<r))return A.a(b2,b)
a=b2[b]-o
b=d+2
if(!(b<r))return A.a(b2,b)
a0=b2[b]-n
if(!(e>=0&&e<b0))return A.a(b3,e)
d=b3[e]
if(!(d>=0&&d<r))return A.a(b2,d)
a1=b2[d]-q
b=d+1
if(!(b<r))return A.a(b2,b)
a2=b2[b]-o
b=d+2
if(!(b<r))return A.a(b2,b)
a3=b2[b]-n
j+=a*a3-a0*a2
i+=a0*a1-c*a3
h+=c*a2-a*a1
k=-1
if(g){if(!(f<p))return A.a(b4,f)
a4=b4[f]
a5=-1
if(!(a4<0)){b=B.a.E(a4,3)===2?a4-2:a4+1
a5=b}b=a5<0
if(b){a6=B.a.E(b1,3)===0?l:m
if(!(a6>=0&&a6<p))return A.a(b4,a6)
a7=b4[a6]
if(!(a7<0)){a6=B.a.E(a7,3)===0?a7+2:a7-1
k=a6}}else k=a5===b1?-1:a5
g=!b}else{if(!(e<p))return A.a(b4,e)
a4=b4[e]
if(!(a4<0)){b=B.a.E(a4,3)===0?a4+2:a4-1
k=b}}}a8=Math.abs(j)+Math.abs(i)+Math.abs(h)
if(a8>536870912){a9=B.a.F(a8,536870912)
j=B.a.T(j,a9)
i=B.a.T(i,a9)
h=B.a.T(h,a9)}b5.$flags&2&&A.b(b5)
if(0>=3)return A.a(b5,0)
b5[0]=j
if(1>=3)return A.a(b5,1)
b5[1]=i
if(2>=3)return A.a(b5,2)
b5[2]=h}}
A.bI.prototype={
geW(){return 0},
eZ(a){return-1},
e5(a){throw A.d(A.k("prediction scheme takes no parent attribute"))},
d_(a){this.a.dV(a)}}
A.fg.prototype={
cE(a,b,c,d,e){var s,r=this.a
r.c6(d)
r.aY(new Int32Array(d),0,a,0,b,0)
for(s=d;s<c;s+=d)r.aY(b,s-d,a,s,b,s)}}
A.dD.prototype={
c6(a){}}
A.jV.prototype={
gaO(){return 1},
ghm(){return!1},
c6(a){this.a=a},
dV(a){var s,r,q,p=this,o="invalid wrap transform bounds"
p.b=a.cF()
s=p.c=a.cF()
r=p.b
if(r>s)throw A.d(A.k(o))
q=s-r
if(q<0||q>=2147483647)throw A.d(A.k(o))
p.d=1+q},
aY(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(s=g.a,r=e.$flags|0,q=g.b,p=g.c,o=c.length,n=a.length,m=g.d,l=0;l<s;++l){k=b+l
if(!(k>=0&&k<n))return A.a(a,k)
j=a[k]
if(j>p)j=p
else if(j<q)j=q
k=d+l
if(!(k<o))return A.a(c,k)
i=j+c[k]>>>0
h=i>=2147483648?i-4294967296:i
if(h>p)h-=m
else if(h<q)h+=m
k=f+l
r&2&&A.b(e)
if(!(k<e.length))return A.a(e,k)
e[k]=h}}}
A.dp.prototype={
ghm(){return!0},
hb(a){var s,r
if((a&1)===0)throw A.d(A.k("invalid octahedron max quantized value"))
for(s=a,r=0;s>0;){s=B.a.k(s,1);++r}this.a.e7(r)},
dG(a){var s,r,q,p,o,n,m,l,k,j=this.a.e,i=a[0],h=a[1]
if(i>=0&&h>=0){s=1
r=1}else if(i<=0&&h<=0){s=-1
r=-1}else{s=i>0?1:-1
r=h>0?1:-1}q=s*j
p=r*j
o=A.dV(i*2-q)
n=A.dV(h*2-p)
if(s*r>=0){m=-n
n=-o
o=m}else{l=n
n=o
o=l}k=B.a.F(o+q,2)
a.$flags&2&&A.b(a)
a[0]=k
a[1]=B.a.F(n+p,2)},
dH(a){var s=this.a,r=s.e
if(a>r)return a-s.b
if(a<-r)return a+s.b
return a}}
A.jl.prototype={
gaO(){return 2},
dV(a){this.hb(a.cF())},
aY(a,b,c,d,e,f){var s,r,q,p,o,n,m=this,l=m.a.e,k=a.length
if(!(b>=0&&b<k))return A.a(a,b)
s=a[b]-l
r=b+1
if(!(r<k))return A.a(a,r)
q=a[r]-l
k=Math.abs(s)+Math.abs(q)>l
if(k){r=m.b
r.$flags&2&&A.b(r)
r[0]=s
r[1]=q
m.dG(r)
s=r[0]
q=r[1]}r=c.length
if(!(d<r))return A.a(c,d)
p=m.dH(A.dV(s+c[d]))
o=d+1
if(!(o<r))return A.a(c,o)
n=m.dH(A.dV(q+c[o]))
if(k){k=m.b
k.$flags&2&&A.b(k)
k[0]=p
k[1]=n
m.dG(k)
p=k[0]
n=k[1]}k=A.dV(p+l)
e.$flags&2&&A.b(e)
r=e.length
if(!(f<r))return A.a(e,f)
e[f]=k
k=f+1
o=A.dV(n+l)
if(!(k<r))return A.a(e,k)
e[k]=o}}
A.jk.prototype={
gaO(){return 3},
dV(a){var s,r=a.cF()
a.cF()
this.hb(r)
s=this.a.a
if(s<2||s>30)throw A.d(A.k("invalid octahedron quantization bits"))},
aY(a,b,c,a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=f.a.e,d=c.length
if(!(a0<d))return A.a(c,a0)
s=c[a0]
r=a0+1
if(!(r<d))return A.a(c,r)
q=c[r]
r=a.length
if(!(b>=0&&b<r))return A.a(a,b)
p=a[b]-e
d=b+1
if(!(d<r))return A.a(a,d)
o=a[d]-e
d=Math.abs(p)+Math.abs(o)>e
if(d){r=f.b
r.$flags&2&&A.b(r)
r[0]=p
r[1]=o
f.dG(r)
p=r[0]
o=r[1]}r=p===0
if(!(r&&o===0))n=p<0&&o<=0
else n=!0
if(r)if(o>0)m=3
else m=o<0?1:0
else if(p>0)m=o>=0?2:1
else m=o>0?3:0
if(!n){switch(m){case 1:l=-p
p=o
o=l
break
case 2:p=-p
o=-o
break
case 3:k=-o
o=p
p=k
break}n=!1}j=f.dH(A.dV(p+s))
i=f.dH(A.dV(o+q))
if(!n)switch(4-m&3){case 1:h=-j
j=i
i=h
break
case 2:j=-j
i=-i
break
case 3:g=-i
i=j
j=g
break}if(d){d=f.b
d.$flags&2&&A.b(d)
d[0]=j
d[1]=i
f.dG(d)
j=d[0]
i=d[1]}a1.$flags&2&&A.b(a1)
d=a1.length
if(!(a2<d))return A.a(a1,a2)
a1[a2]=j+e
r=a2+1
if(!(r<d))return A.a(a1,r)
a1[r]=i+e}}
A.cD.prototype={
c3(a){var s,r,q,p,o,n,m=this,l="rANS bit stream truncated",k="invalid rANS bit stream state",j=a.aM()
m.d=j
m.e=256-j
s=a.aN()
j=a.a
r=a.c
if(s>j.length-r)throw A.d(A.k(l))
q=A.a4(j,r,null)
a.eJ(s)
if(s<1)A.D(A.k("empty rANS bit stream"))
m.a=q
j=s-1
r=q.length
if(!(j>=0&&j<r))return A.a(q,j)
p=q[j]
o=p>>>6
if(o===0){m.b=j
m.c=p&63}else if(o===1){if(s<2)A.D(A.k(l))
j=s-2
m.b=j
if(!(j>=0&&j<r))return A.a(q,j)
m.c=(q[j]|p<<8)&16383}else if(o===2){if(s<3)A.D(A.k(l))
j=s-3
m.b=j
if(!(j>=0&&j<r))return A.a(q,j)
j=q[j]
n=s-2
if(!(n>=0&&n<r))return A.a(q,n)
m.c=(j|q[n]<<8|p<<16)&4194303}else A.D(A.k(k))
if((m.c+=4096)>=1048576)A.D(A.k(k))},
cZ(){var s,r,q,p,o,n=this,m=n.c
if(m<4096&&n.b>0){s=n.a
r=--n.b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=n.c=(m<<8|s[r])>>>0
m=r}q=B.a.k(m,8)
p=m&255
s=n.e
o=q*s
if(p<s){n.c=o+p
return!0}n.c=m-o-s
return!1}}
A.lW.prototype={
gev(){var s=this.y
return s===$?this.y=this.b*4:s},
hz(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f="stream truncated"
if(a.d===0)throw A.d(A.k("missing bitstream version"))
s=this.c=a.aN()
r=B.a.F(s,64)
q=a.a
p=q.length
o=a.c
if(r>p-o)throw A.d(A.k("unreasonable symbol count"))
n=new Uint32Array(s)
for(r=o,m=0;o=this.c,m<o;++m){l=r+1
if(l>p)A.D(A.k(f))
a.c=l
if(!(r>=0&&r<p))return A.a(q,r)
k=q[r]
j=k&3
i=k>>>2
if(j===3){m+=i
if(m>=o)throw A.d(A.k("invalid probability table"))
r=l}else{for(r=l,h=i,g=0;g<j;r=o){o=r+1
if(o>p)A.D(A.k(f))
a.c=o
if(!(r>=0&&r<p))return A.a(q,r);++g
h=(h|B.a.L(q[r],8*g-2))>>>0}if(!(m>=0&&m<s))return A.a(n,m)
n[m]=h}}this.j8(n)},
j8(a){var s,r,q,p,o,n,m=this,l="invalid probability table"
m.d=a
s=m.c
m.e=new Uint32Array(s)
s=m.b
m.f=new Uint32Array(s)
for(r=a.length,q=0,p=0;p<m.c;++p){if(!(p<r))return A.a(a,p)
o=a[p]
n=m.e
n.$flags&2&&A.b(n)
if(!(p<n.length))return A.a(n,p)
n[p]=q
q+=o
if(q>s)throw A.d(A.k(l))
B.l.a_(m.f,q-o,q,p)}if(q!==s)throw A.d(A.k(l))},
c3(a){var s,r,q,p,o,n=this,m="rANS stream truncated",l=a.aN(),k=a.a,j=a.c
if(l>k.length-j)throw A.d(A.k(m))
s=A.a4(k,j,null)
a.eJ(l)
if(l<1)A.D(A.k("empty rANS stream"))
n.r=s
k=l-1
j=s.length
if(!(k>=0&&k<j))return A.a(s,k)
r=s[k]
q=r>>>6
if(q===0){n.w=k
k=n.x=r&63}else if(q===1){if(l<2)A.D(A.k(m))
k=l-2
n.w=k
if(!(k>=0&&k<j))return A.a(s,k)
r=(s[k]|r<<8)&16383
n.x=r
k=r}else if(q===2){if(l<3)A.D(A.k(m))
k=l-3
n.w=k
if(!(k>=0&&k<j))return A.a(s,k)
k=s[k]
p=l-2
if(!(p>=0&&p<j))return A.a(s,p)
r=(k|s[p]<<8|r<<16)&4194303
n.x=r
k=r}else{if(l<4)A.D(A.k(m))
k=l-4
n.w=k
if(!(k>=0&&k<j))return A.a(s,k)
k=s[k]
p=l-3
if(!(p>=0&&p<j))return A.a(s,p)
p=s[p]
o=l-2
if(!(o>=0&&o<j))return A.a(s,o)
r=(k|p<<8|s[o]<<16|r<<24)&1073741823
n.x=r
k=r}j=n.gev()
k+=j
n.x=k
if(k>=j*256)A.D(A.k("invalid rANS stream state"))},
dU(){var s,r,q,p,o,n=this,m=n.x,l=n.w
for(;;){if(!(m<n.gev()&&l>0))break
s=n.r;--l
if(!(l>=0&&l<s.length))return A.a(s,l)
m=(m<<8|s[l])>>>0}r=(m&n.b-1)>>>0
s=n.f
s===$&&A.c()
if(!(r>=0&&r<s.length))return A.a(s,r)
q=s[r]
s=B.a.k(m,n.a)
p=n.d
p===$&&A.c()
if(!(q<p.length))return A.a(p,q)
p=p[q]
o=n.e
o===$&&A.c()
if(!(q<o.length))return A.a(o,q)
n.x=s*p+r-o[q]
n.w=l
return q},
lF(a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=e.r,c=e.gev(),b=e.a,a=e.b-1,a0=e.f
a0===$&&A.c()
s=e.d
s===$&&A.c()
r=e.e
r===$&&A.c()
q=e.x
p=e.w
for(o=a0.length,n=a1.$flags|0,m=s.length,l=r.length,k=d.length,j=0;j<a2;++j){for(;;){if(!(q<c&&p>0))break;--p
if(!(p>=0&&p<k))return A.a(d,p)
q=(q<<8|d[p])>>>0}i=(q&a)>>>0
if(!(i>=0&&i<o))return A.a(a0,i)
h=a0[i]
n&2&&A.b(a1)
if(!(j<a1.length))return A.a(a1,j)
a1[j]=h
g=B.a.k(q,b)
if(!(h<m))return A.a(s,h)
f=s[h]
if(!(h<l))return A.a(r,h)
q=g*f+i-r[h]}e.x=q
e.w=p}}
A.lC.prototype={
cl(a,b){var s,r,q=this.b,p=this.a
if(!(b>=0&&b<p.length))return A.a(p,b)
p=p[b]
s=q.e
q=q.f++
s.$flags&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p
p=this.c
r=p.c
q=p.b
q.$flags&2&&A.b(q)
if(!(r<q.length))return A.a(q,r)
q[r]=b
q=p.a
q.$flags&2&&A.b(q)
if(!(a>=0&&a<q.length))return A.a(q,a)
q[a]=r
p.c=r+1}}
A.fM.prototype={
hV(){}}
A.ii.prototype={
i3(b1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9="invalid connectivity",b0=a8.c
b0===$&&A.c()
s=B.a.F(b1,3)
if(!(s<b0.length))return A.a(b0,s)
if(b0[s]!==0)return
b0=a8.a
b0===$&&A.c()
r=b0.gbK()
q=a8.a.gbQ()
p=a8.a.gi6()
b0=a8.a.gdZ()
o=new Int32Array(b0)
if(0>=b0)return A.a(o,0)
o[0]=b1
n=A.eY(b1)
m=A.eZ(b1)
s=r.length
if(!(n>=0&&n<s))return A.a(r,n)
l=r[n]
if(!(m>=0&&m<s))return A.a(r,m)
k=r[m]
if(l===-1||k===-1)throw A.d(A.k(a9))
j=a8.d
j===$&&A.c()
if(!(l>=0&&l<j.length))return A.a(j,l)
if(j[l]===0){j.$flags&2&&A.b(j)
j[l]=1
j=a8.b
j===$&&A.c()
j.cl(l,n)}j=a8.d
if(!(k>=0&&k<j.length))return A.a(j,k)
if(j[k]===0){j.$flags&2&&A.b(j)
j[k]=1
j=a8.b
j===$&&A.c()
j.cl(k,m)}for(j=q.length,i=p.length,h=1;h>0;){g=h-1
if(!(g<b0))return A.a(o,g)
f=o[g]
e=f<0?-1:B.a.F(f,3)
if(f!==-1){d=a8.c
if(!(e>=0&&e<d.length))return A.a(d,e)
d=d[e]!==0}else d=!0
if(d){h=g
continue}for(;;){d=a8.c
d.$flags&2&&A.b(d)
if(!(e>=0&&e<d.length))return A.a(d,e)
d[e]=1;++a8.e
if(!(f>=0&&f<s))return A.a(r,f)
c=r[f]
if(c===-1)throw A.d(A.k(a9))
d=a8.d
if(!(c>=0&&c<d.length))return A.a(d,c)
if(d[c]===0){if(!(c<i))return A.a(p,c)
b=p[c]
if(b>=0){a=B.a.E(b,3)===2?b-2:b+1
if(!(a>=0&&a<j))return A.a(q,a)
a0=q[a]<0}else a0=!0
d.$flags&2&&A.b(d)
d[c]=1
d=a8.b
d===$&&A.c()
d.cl(c,f)
if(!a0){d=B.a.E(f,3)===2?f-2:f+1
if(!(d>=0&&d<j))return A.a(q,d)
f=q[d]
e=B.a.F(f,3)
continue}}d=B.a.E(f,3)===2?f-2:f+1
if(!(d>=0&&d<j))return A.a(q,d)
a1=q[d]
d=B.a.E(f,3)===0?f+2:f-1
if(!(d>=0&&d<j))return A.a(q,d)
a2=q[d]
a3=a1===-1?-1:B.a.F(a1,3)
a4=a2===-1?-1:B.a.F(a2,3)
if(a3!==-1){d=a8.c
if(!(a3>=0&&a3<d.length))return A.a(d,a3)
a5=d[a3]!==0}else a5=!0
if(a4!==-1){d=a8.c
if(!(a4>=0&&a4<d.length))return A.a(d,a4)
a6=d[a4]!==0}else a6=!0
if(a5){if(a6){h=g
break}e=a4
f=a2}else{if(!a6){if(!(g<b0))return A.a(o,g)
o[g]=a2
a7=h+1
if(!(h<b0))return A.a(o,h)
o[h]=a1
h=a7
break}e=a3
f=a1}}}}}
A.j9.prototype={
hV(){var s=this.a
s===$&&A.c()
s=s.geX()
this.w=new Int32Array(s)},
fs(a){var s,r,q,p=this.a
p===$&&A.c()
p=p.gbK()
if(!(a>=0&&a<p.length))return A.a(p,a)
s=p[a]
p=this.d
p===$&&A.c()
if(!(s>=0&&s<p.length))return A.a(p,s)
if(p[s]===0){p=this.w
if(!(s<p.length))return A.a(p,s)
r=p[s]+1
p.$flags&2&&A.b(p)
p[s]=r
q=r>1?1:2}else q=0
return q},
eA(){var s,r,q,p,o
for(s=this.r,r=this.f;s<3;++s){q=r[s]
p=q.length
if(p!==0){if(0>=p)return A.a(q,-1)
o=q.pop()
this.r=s
return o}}return-1},
i3(a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=this
if(a0.w.length===0)return
s=a0.a
s===$&&A.c()
r=s.gbK()
q=a0.a.gbQ()
s=a0.f
B.b.t(s[0],a1)
a0.r=0
p=A.eY(a1)
o=A.eZ(a1)
n=r.length
if(!(p>=0&&p<n))return A.a(r,p)
m=r[p]
if(!(o>=0&&o<n))return A.a(r,o)
l=r[o]
k=a0.d
k===$&&A.c()
if(!(m>=0&&m<k.length))return A.a(k,m)
if(k[m]===0){k.$flags&2&&A.b(k)
k[m]=1
k=a0.b
k===$&&A.c()
k.cl(m,p)}k=a0.d
if(!(l>=0&&l<k.length))return A.a(k,l)
if(k[l]===0){k.$flags&2&&A.b(k)
k[l]=1
k=a0.b
k===$&&A.c()
k.cl(l,o)}if(!(a1<n))return A.a(r,a1)
j=r[a1]
k=a0.d
if(!(j>=0&&j<k.length))return A.a(k,j)
if(k[j]===0){k.$flags&2&&A.b(k)
k[j]=1
k=a0.b
k===$&&A.c()
k.cl(j,a1)}i=a0.eA()
for(k=q.length;i!==-1;){h=a0.c
h===$&&A.c()
g=B.a.F(i,3)
if(!(g>=0&&g<h.length))return A.a(h,g)
if(h[g]!==0){i=a0.eA()
continue}for(;;){h=a0.c
g=B.a.F(i,3)
h.$flags&2&&A.b(h)
if(!(g>=0&&g<h.length))return A.a(h,g)
h[g]=1;++a0.e
if(!(i>=0&&i<n))return A.a(r,i)
f=r[i]
h=a0.d
if(!(f>=0&&f<h.length))return A.a(h,f)
if(h[f]===0){h.$flags&2&&A.b(h)
h[f]=1
h=a0.b
h===$&&A.c()
h.cl(f,i)}h=B.a.E(i,3)===2?i-2:i+1
if(!(h>=0&&h<k))return A.a(q,h)
e=q[h]
h=B.a.E(i,3)===0?i+2:i-1
if(!(h>=0&&h<k))return A.a(q,h)
d=q[h]
if(e!==-1){h=a0.c
g=B.a.F(e,3)
if(!(g>=0&&g<h.length))return A.a(h,g)
c=h[g]!==0}else c=!0
if(d!==-1){h=a0.c
g=B.a.F(d,3)
if(!(g>=0&&g<h.length))return A.a(h,g)
b=h[g]!==0}else b=!0
if(!b){a=a0.fs(d)
if(c&&a<=a0.r){i=d
continue}if(!(a<3))return A.a(s,a)
B.b.t(s[a],d)
if(a<a0.r)a0.r=a}if(!c){a=a0.fs(e)
if(a<=a0.r){i=e
continue}if(!(a<3))return A.a(s,a)
B.b.t(s[a],e)
if(a<a0.r)a0.r=a}break}i=a0.eA()}}}
A.jj.prototype={
f0(){var s,r,q,p,o,n=this
n.f=0
n.e=new Int32Array(n.b)
s=n.d
s.hV()
r=s.a
r===$&&A.c()
q=r.ge_()
p=0
for(;;){if(!(p<q&&s.e<q))break
s.i3(3*p);++p}s=n.f
r=n.e
if(s<r.length)n.e=A.oi(r,0,s)
s=n.c
r=s.c
o=s.b
if(r<o.length)s.b=A.oi(o,0,r)
return n.e},
i5(a){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=h.d,f=g.a
f===$&&A.c()
s=f.ge_()*3
r=g.a.gbK()
q=h.c.a
g=h.b
p=new Uint32Array(g)
for(f=q.length,o=h.a,n=o.length,m=r.length,l=0;l<s;++l){if(!(l<m))return A.a(r,l)
k=r[l]
if(k<0)throw A.d(A.k("invalid connectivity"))
if(!(k<f))return A.a(q,k)
j=q[k]
if(!(l<n))return A.a(o,l)
i=o[l]
if(i>=g||j>=g)throw A.d(A.k("invalid attribute mapping"))
if(!(i>=0&&i<g))return A.a(p,i)
p[i]=j}a.x=p},
$ioC:1}
A.jO.prototype={}
A.m7.prototype={
$1(a){A.aQ(a)
return B.d7.a7(0,a)?a+" (support planned)":a+" (unsupported)"},
$S:11}
A.kR.prototype={}
A.nC.prototype={
$1(a){return t.B.a(a).e!=null},
$S:48}
A.n2.prototype={
$1(a){return this.b[this.a.b-1-a&31]},
$S:6}
A.n3.prototype={
$1(a){return this.b[this.a.a-1-a&15]},
$S:6}
A.n0.prototype={
$1(a){var s=this.b,r=this.a,q=r.b
s.$flags&2&&A.b(s)
if(!(q<32))return A.a(s,q)
s[q]=a
r.b=q+1&31},
$S:13}
A.n1.prototype={
$1(a){var s=this.b,r=this.a,q=r.a
s.$flags&2&&A.b(s)
if(!(q<16))return A.a(s,q)
s[q]=a
r.a=q+1&15},
$S:13}
A.kc.prototype={
d9(){var s,r,q,p,o=this,n=o.a,m=o.b,l=o.b=m+1,k=n.length
if(!(m>=0&&m<k))return A.a(n,m)
s=n[m]
if(s<128)return s
s-=128
for(m=l,r=128,q=0;q<4;++q,m=l){l=m+1
o.b=l
if(!(m>=0&&m<k))return A.a(n,m)
p=n[m]
s=B.a.E(s+(p&127)*r,4294967296)
if(p<128)break
r*=128}return s}}
A.k5.prototype={
e2(a){var s,r=this,q=r.b,p=r.a,o=r.c,n=p.$flags|0
if(q===2){s=B.a.E(a,65536)
n&2&&A.b(p,10)
p.setUint16(o,s,!0)}else{s=B.a.E(a,4294967296)
n&2&&A.b(p,11)
p.setUint32(o,s,!0)}r.c+=q}}
A.n6.prototype={
$1(a){var s=this.b,r=this.c
return this.a?s.getInt16(r+a*2,!0):s.getInt8(r+a)},
$S:70}
A.n7.prototype={
$2(a,b){var s=B.c.aV(b),r=this.b,q=this.c,p=r.$flags|0
if(this.a){p&2&&A.b(r,7)
r.setInt16(q+a*2,s,!0)}else{p&2&&A.b(r,6)
r.setInt8(q+a,s)}},
$S:14}
A.n8.prototype={
$2(a,b){var s=this.a,r=B.c.aV(b*32767)
s.$flags&2&&A.b(s,7)
s.setInt16(this.b+((this.c+a&3)<<1),r,!0)
return null},
$S:14}
A.nh.prototype={
$1(a){return B.c.j(A.cK(a))},
$S:23}
A.n9.prototype={
$1(a){return this.a.$1(t.f.a(a))},
$S(){return this.b.l("0(@)")}}
A.nm.prototype={
$1(a){return A.cK(a)},
$S:5}
A.nl.prototype={
$1(a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d="attributes",c=null,b="extensions",a="material"
t.f.a(a0)
s=t.Y
r=s.a(a0.i(0,d))
q=r==null?c:r.cC(0,t.N,t.p)
if(q==null)q=B.cS
r=t.p
p=A.C(r,r)
o=s.a(a0.i(0,b))
n=s.a(o==null?c:o.i(0,"KHR_materials_variants"))
o=n==null?c:n.i(0,"mappings")
m=t.g
m.a(o)
o=J.aw(o==null?B.x:o)
l=t.I
while(o.C()){k=l.a(o.gJ())
j=A.a5(k.i(0,a))
if(j==null)continue
i=m.a(k.i(0,"variants"))
i=J.aw(i==null?B.x:i)
while(i.C())p.d8(A.t(i.gJ()),new A.nk(j))}o=s.a(a0.i(0,b))
h=s.a(o==null?c:o.i(0,"KHR_draco_mesh_compression"))
if(h!=null){o=A.t(h.i(0,"bufferView"))
s=s.a(h.i(0,d))
s=s==null?c:s.cC(0,t.N,r)
g=new A.kZ(o,s==null?B.cS:s)}else g=c
s=A.a5(a0.i(0,"indices"))
o=A.a5(a0.i(0,a))
i=A.a5(a0.i(0,"mode"))
if(i==null)i=4
f=A.i([],t.li)
m=m.a(a0.i(0,"targets"))
m=J.aw(m==null?B.x:m)
e=t.N
while(m.C())f.push(l.a(m.gJ()).cC(0,e,r))
return new A.e7(q,s,o,i,p,g,f)},
$S:25}
A.nk.prototype={
$0(){return this.a},
$S:16}
A.ni.prototype={
$1(a){return A.cK(a)},
$S:5}
A.nj.prototype={
$1(a){return A.cK(a)},
$S:5}
A.ns.prototype={
$1(a){return A.cK(a)},
$S:5}
A.nf.prototype={
$1(a){var s,r=t.f
r.a(a)
s=r.a(a.i(0,"target"))
return new A.e4(A.t(a.i(0,"sampler")),A.a5(s.i(0,"node")),A.aQ(s.i(0,"path")))},
$S:27}
A.ng.prototype={
$1(a){var s,r,q
t.f.a(a)
s=A.t(a.i(0,"input"))
r=A.t(a.i(0,"output"))
q=A.aK(a.i(0,"interpolation"))
return new A.e5(s,r,q==null?"LINEAR":q)},
$S:28}
A.lK.prototype={}
A.lJ.prototype={}
A.nc.prototype={
$1(a){return t.dV.a(a).W("NORMAL")},
$S:17}
A.nd.prototype={
$1(a){return t.dV.a(a).W("TANGENT")},
$S:17}
A.ne.prototype={
$3(a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this,c="glTF morph target accessor has ",b=null,a=d.a
if(!(a2>=0&&a2<a.length))return A.a(a,a2)
s=a[a2]
a=s.b
r=d.b
if(a!==r)throw A.d(A.M(c+a+" elements; the primitive has "+r+" vertices",b,b))
q=A.bc(s,d.c,d.d)
p=s.c.d
if(p<3)throw A.d(A.M(c+p+" components; expected 3",b,b))
a=d.e
o=a1*a*3
n=d.f===B.F
for(r=q.length,m=d.r,l=m.length,k=a0.$flags|0,j=0;j<a;++j){if(!(j<l))return A.a(m,j)
i=m[j]*p
h=o+j*3
if(!(i<r))return A.a(q,i)
g=q[i]
k&2&&A.b(a0)
f=a0.length
if(!(h<f))return A.a(a0,h)
a0[h]=g
g=h+1
e=i+1
if(!(e<r))return A.a(q,e)
e=q[e]
if(!(g<f))return A.a(a0,g)
a0[g]=e
h+=2
g=i+2
if(n){if(!(g<r))return A.a(q,g)
g=-q[g]}else{if(!(g<r))return A.a(q,g)
g=q[g]}if(!(h<f))return A.a(a0,h)
a0[h]=g}},
$S:30}
A.kY.prototype={}
A.d5.prototype={}
A.d1.prototype={}
A.d7.prototype={}
A.d4.prototype={}
A.d3.prototype={}
A.kZ.prototype={}
A.e7.prototype={}
A.bq.prototype={
a4(){return"GltfComponentType."+this.b}}
A.kV.prototype={
$1(a){return t.gS.a(a).c===this.a},
$S:31}
A.kW.prototype={
$0(){return A.D(A.M("Unknown glTF componentType: "+this.a,null,null))},
$S:18}
A.be.prototype={
a4(){return"GltfAccessorType."+this.b}}
A.kT.prototype={
$1(a){return t.lz.a(a).c===this.a},
$S:33}
A.kU.prototype={
$0(){return A.D(A.M("Unknown glTF accessor type: "+this.a,null,null))},
$S:18}
A.c2.prototype={}
A.kS.prototype={}
A.bp.prototype={}
A.l7.prototype={}
A.d_.prototype={}
A.d2.prototype={}
A.l_.prototype={}
A.l0.prototype={}
A.l1.prototype={}
A.l2.prototype={}
A.l3.prototype={}
A.l4.prototype={}
A.l5.prototype={}
A.l6.prototype={}
A.l8.prototype={}
A.fq.prototype={}
A.l9.prototype={}
A.d9.prototype={}
A.d0.prototype={}
A.d6.prototype={}
A.d8.prototype={}
A.cZ.prototype={}
A.e4.prototype={}
A.e5.prototype={}
A.e6.prototype={
D(a){return this.a}}
A.nU.prototype={
$2(a,b){var s,r,q,p=this,o=a==null?null:a.a
if(o==null||o<0||o>=p.a.length)return
s=p.b
if(o>>>0!==o||o>=s.length)return A.a(s,o)
if(s[o]){r=p.a
if(o>>>0!==o||o>=r.length)return A.a(r,o)
r=B.cP.i(0,r[o])
r.toString
q=B.cP.i(0,b)
q.toString
q=r>=q
r=q}else r=!1
if(r)return
B.b.h(s,o,!0)
B.b.h(p.a,o,b)},
$S:34}
A.hj.prototype={}
A.eM.prototype={
bH(a){var s,r,q,p,o,n=this
for(s=n.a,r=s.length;q=n.d,q<a;){p=n.b
if(p<r){n.b=p+1
o=s[p]}else o=0
n.c=(n.c|B.a.L(o,q))>>>0
n.d=q+8}return(n.c&B.a.L(1,a)-1)>>>0},
h7(a){this.c=B.a.Z(this.c,a)
this.d-=a},
c9(a){var s=this.bH(a)
this.h7(a)
return s},
hG(a){var s,r,q,p,o=this,n=B.a.N(1,a),m=n-1
for(s=a+1,r=0,q=0;;){p=o.bH(s)
o.c=B.a.Z(o.c,s)
o.d-=s
r=(r|B.a.N((p&m)>>>0,q))>>>0
q+=a
if((p&n)>>>0===0)break
if(q>=24)throw A.d(B.e4)}return r},
bL(a){var s,r=a.a,q=this.bH(a.b)
if(!(q<r.length))return A.a(r,q)
s=r[q]
if(s<0)throw A.d(B.eu)
this.h7(B.a.k(s,16))
return s&65535},
c_(){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=g.c9(14)
if(f===0)return new A.hC(new Int32Array(1),0)
if(f>16384)throw A.d(B.eZ)
s=new Uint8Array(21)
r=g.c9(5)
if(r<1||r>21)throw A.d(B.dQ)
for(q=0;q<r;++q){if(!(q<21))return A.a(B.cz,q)
p=B.cz[q]
o=g.bH(3)
g.c=g.c>>>3
g.d-=3
if(!(p<21))return A.a(s,p)
s[p]=o}n=A.qN(s)
m=new Uint8Array(f)
for(l=0;l<f;){k=g.bL(n)
if(k<=16){j=l+1
if(!(l>=0&&l<f))return A.a(m,l)
m[l]=k
l=j}else if(k===17){o=g.bH(3)
g.c=g.c>>>3
g.d-=3
l+=o+3}else if(k===18){o=g.bH(7)
g.c=g.c>>>7
g.d-=7
l+=o+11}else{if(l===0)throw A.d(B.e1)
if(k===19){o=g.bH(2)
g.c=g.c>>>2
g.d-=2
i=o+3}else{o=g.bH(7)
g.c=g.c>>>7
g.d-=7
i=o+7}p=l-1
if(!(p>=0))return A.a(m,p)
h=m[p]
if(h===0)throw A.d(B.dY)
do{if(l>=f)throw A.d(B.e0)
j=l+1
if(!(l>=0))return A.a(m,l)
m[l]=h
if(--i,i>0){l=j
continue}else break}while(!0)
l=j}}if(l!==f)throw A.d(B.eA)
return A.qN(m)}}
A.hC.prototype={}
A.iq.prototype={}
A.kK.prototype={
iy(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this,c=a.length
if(c<20+20*b)throw A.d(B.e6)
s=A.a7(a,0,null)
r=s.getUint16(0,!0)
q=s.getUint16(2,!0)
p=s.getUint32(4,!0)
o=s.getUint32(8,!0)
n=s.getUint32(12,!0)
if(r===0||q===0||p===0||o===0||n===0)throw A.d(B.ep)
for(m=d.a,l=20,k=0;k<b;++k){s.getUint32(l,!0)
B.b.t(m,new A.iq(s.getUint32(l+4,!0),s.getUint32(l+8,!0),s.getUint32(l+12,!0),s.getUint32(l+16,!0)))
l+=20}m=l+p
j=m+o
i=j+n
if(i>c)throw A.d(B.em)
h=A.a4(a,l,m)
g=A.a4(a,m,j)
f=A.a4(a,j,i)
d.jD(r,h)
d.jN(q,g)
e=new A.eM(f)
c=e.c_()
d.f!==$&&A.bO()
d.f=c
m=e.c_()
d.r!==$&&A.bO()
d.r=m
j=e.c_()
d.w!==$&&A.bO()
d.w=j
i=e.c_()
d.x!==$&&A.bO()
d.x=i
if(c.b===0||m.b===0||j.b===0||i.b===0)A.D(B.dV)
c=e.c9(13)
d.y!==$&&A.bO()
d.y=c
if(c===0)A.D(B.eC)},
jD(a,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=new A.eM(a0),e=f.c_(),d=f.c_(),c=f.c_(),b=f.c_()
if(e.b===0||d.b===0||c.b===0||b.b===0)throw A.d(B.eU)
s=f.c9(1)!==0
g.c!==$&&A.bO()
g.c=a
r=a*4
q=new Uint8Array(r)
g.b!==$&&A.bO()
g.b=q
p=A.i([16,16,16],t.t)
for(o=0,n=0;n<a;++n){o=f.bL(b)+o&7
m=n*4
l=m+3
if(!(l<r))return A.a(q,l)
q[l]=o
k=0
for(;;){if(!(k<(s?1:3)))break
l=p[k]
if(l<=9)j=f.bL(e)
else j=l<=21?f.bL(d):f.bL(c)
i=p[k]+j&31
l=m+k
if(!(l<r))return A.a(q,l)
q[l]=i
B.b.h(p,k,i);++k}if(s){l=m+1
if(!(m<r))return A.a(q,m)
h=q[m]
if(!(l<r))return A.a(q,l)
q[l]=h
h=m+2
m=q[m]
if(!(h<r))return A.a(q,h)
q[h]=m}}},
jN(a,b){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=new A.eM(b)
h.e!==$&&A.bO()
h.e=a
s=a*4
r=new Uint8Array(s)
h.d!==$&&A.bO()
h.d=r
if(g.c9(1)===1)throw A.d(B.f_)
if(g.c9(1)===1)throw A.d(B.ex)
if(g.c9(1)===1){for(q=0;q<s;++q){p=g.bH(8)
g.c=g.c>>>8
g.d-=8
if(!(q<s))return A.a(r,q)
r[q]=p}return}o=g.c_()
if(a>1&&o.b===0)throw A.d(B.eP)
n=A.i([0,0,0,0],t.t)
for(q=0;q<a;++q)for(m=q*4,l=q===0,k=0;k<4;++k){if(l){p=g.bH(8)
g.c=g.c>>>8
g.d-=8
j=p}else j=(g.bL(o)^n[k])>>>0
B.b.h(n,k,j)
i=m+k
if(!(i<s))return A.a(r,i)
r[i]=j}},
lA(a,b,c,d){var s,r,q,p,o=this.a
if(b>=o.length)throw A.d(B.ei)
s=o[b]
r=new Uint8Array(c*d*4)
o=new A.kL(a)
q=s.e
p=q>0
if(p)this.fD(o.$2(s.d,q),r,c,d,B.df)
o=o.$2(s.b,s.c)
this.fD(o,r,c,d,p?B.pm:B.pl)
return r},
fD(b7,b8,b9,c0,c1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=this,b2=B.a.k(b9+3,2),b3=B.a.k(c0+3,2),b4=b2*b3,b5=new A.eM(b7),b6=b1.y
b6===$&&A.c()
s=new Int32Array(b6)
r=b6>>>1
q=b1.e
q===$&&A.c()
p=q+b6
o=new Uint8Array(b2)
n=[o,new Uint8Array(b2)]
o=new Uint16Array(b2)
m=[o,new Uint16Array(b2)]
l=new Int32Array(16)
for(k=r,j=0,i=0,h=0,g=0,f=0,e=0;e<b3;++e){d=e&1
for(o=d===0,c=d^1,b=e===0,a=0;a<b2;++a,f=a2){if((a&1)===0)if(o){if(g>0){--g
i=h}else{a0=b1.f
a0===$&&A.c()
i=b5.bL(a0)
if(i===256){g=b5.hG(4)+3-1
i=h}else h=i}if(!(c<2))return A.a(n,c)
a0=n[c]
a0.$flags&2&&A.b(a0)
if(!(a<a0.length))return A.a(a0,a)
a0[a]=i>>>4}else{a0=n[d]
if(!(a<a0.length))return A.a(a0,a)
i=a0[a]}a1=i&3
i=i>>>2
if(a1===0){if(a===0)throw A.d(B.e9)
a2=f}else if(a1===1){if(b)throw A.d(B.dW)
if(!(c<2))return A.a(m,c)
a0=m[c]
if(!(a<a0.length))return A.a(a0,a)
a2=a0[a]}else if(a1===2){if(a===0||b)throw A.d(B.eB)
if(!(c<2))return A.a(m,c)
a0=m[c]
a3=a-1
if(!(a3>=0&&a3<a0.length))return A.a(a0,a3)
a2=a0[a3]}else{a0=b1.r
a0===$&&A.c()
a2=b5.bL(a0)+f
a0=b1.c
a0===$&&A.c()
if(a2>=a0)a2-=a0}a0=m[d]
a0.$flags&2&&A.b(a0)
if(!(a<a0.length))return A.a(a0,a)
a0[a]=a2
if(j>0){--j
a4=q}else{a0=b1.w
a0===$&&A.c()
a4=b5.bL(a0)
if(a4===p){a0=b1.x
a0===$&&A.c()
a5=b5.bL(a0)
j=a5===63?b5.hG(7)+3:a5+3
if(j>b4)throw A.d(B.f2);--j
a4=q}}if(a4>=q){a6=a4-q
if(a6>=b6)throw A.d(B.eg)
if(!(a6>=0))return A.a(s,a6)
a7=s[a6]
if(a6!==0){a8=B.a.k(a6,1)
if(!(a8<b6))return A.a(s,a8)
a9=s[a8]
s[a8]=a7
s[a6]=a9}}else{b0=k+1
if(!(k>=0&&k<b6))return A.a(s,k)
s[k]=a4
k=b0===b6?r:b0
a7=a4}a0=b1.c
a0===$&&A.c()
if(a2>=a0||a7>=q)throw A.d(B.e_)
b1.lh(b8,b9,c0,a,e,a2,a7,c1,l)}}},
lh(a4,a5,a6,a7,a8,a9,b0,b1,b2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=this.b
a3===$&&A.c()
s=a9*4
r=s+3
q=a3.length
if(!(r>=0&&r<q))return A.a(a3,r)
r=a3[r]
if(!(r<8))return A.a(B.cA,r)
p=B.cA[r]
if(b1===B.df){++s
if(!(s>=0&&s<q))return A.a(a3,s)
o=a3[s]
n=(o<<3|o>>>2)>>>0
for(a3=b2.$flags|0,m=0;m<4;++m){s=n+p[m]
if(s<0)s=0
else if(s>255)s=255
a3&2&&A.b(b2)
if(!(m<16))return A.a(b2,m)
b2[m]=s}}else for(r=b2.$flags|0,l=0;l<3;++l){k=s+l
if(!(k>=0&&k<q))return A.a(a3,k)
j=a3[k]
i=(j<<3|j>>>2)>>>0
for(m=0;m<4;++m){k=m*4+l
h=i+p[m]
if(h<0)h=0
else if(h>255)h=255
r&2&&A.b(b2)
if(!(k<16))return A.a(b2,k)
b2[k]=h}}a3=a7*4
g=a5-a3
g=g<4?g:4
s=a8*4
f=a6-s
f=f<4?f:4
for(r=b1.a,q=a4.$flags|0,k=this.d,h=b0*4,e=0;e<f;++e){k===$&&A.c()
d=h+e
if(!(d>=0&&d<k.length))return A.a(k,d)
c=k[d]
b=((s+e)*a5+a3)*4
for(a=0;a<g;++a){m=B.a.Z(c,a*2)&3
switch(r){case 2:d=b+3
a0=b2[m]
q&2&&A.b(a4)
if(!(d>=0&&d<a4.length))return A.a(a4,d)
a4[d]=a0
break
case 1:d=m*4
if(!(d<16))return A.a(b2,d)
a0=b2[d]
q&2&&A.b(a4)
a1=a4.length
if(!(b>=0&&b<a1))return A.a(a4,b)
a4[b]=a0
a0=b+1
a2=d+1
if(!(a2<16))return A.a(b2,a2)
a2=b2[a2]
if(!(a0<a1))return A.a(a4,a0)
a4[a0]=a2
a2=b+2
d+=2
if(!(d<16))return A.a(b2,d)
d=b2[d]
if(!(a2<a1))return A.a(a4,a2)
a4[a2]=d
break
case 0:d=m*4
if(!(d<16))return A.a(b2,d)
a0=b2[d]
q&2&&A.b(a4)
a1=a4.length
if(!(b>=0&&b<a1))return A.a(a4,b)
a4[b]=a0
a0=b+1
a2=d+1
if(!(a2<16))return A.a(b2,a2)
a2=b2[a2]
if(!(a0<a1))return A.a(a4,a0)
a4[a0]=a2
a2=b+2
d+=2
if(!(d<16))return A.a(b2,d)
d=b2[d]
if(!(a2<a1))return A.a(a4,a2)
a4[a2]=d
d=b+3
if(!(d<a1))return A.a(a4,d)
a4[d]=255
break}b+=4}}}}
A.kL.prototype={
$2(a,b){var s=a+b,r=this.a
if(s>r.length)throw A.d(B.eh)
return A.a4(r,a,s)},
$S:35}
A.hP.prototype={
a4(){return"_SliceTarget."+this.b}}
A.mv.prototype={}
A.nr.prototype={
$0(){var s,r,q,p,o,n=this.a
if(!(n<21))return A.a(B.a_,n)
s=B.a_[n]
r=s[0]
q=B.a.N(1+2*s[1]+4*s[2],r)
p=new Uint8Array(q)
for(o=0;o<q;++o){s=A.xF((o&B.a.N(1,r)-1)>>>0,B.a.Z(o,r),n)
if(!(o<q))return A.a(p,o)
p[o]=s}return p},
$S:36}
A.j4.prototype={}
A.lq.prototype={
ghL(){var s,r,q,p=this.a
A:{s=!1
if(163===p){s=this.c
s=s.length>=2&&s[1].a===15
break A}if(166===p){r=this.c
q=r.length
if(q!==0){if(0>=q)return A.a(r,0)
s=r[0].a
s=s===3||s===5}break A}break A}return s}}
A.dj.prototype={
a4(){return"Ktx2Supercompression."+this.b}}
A.fI.prototype={}
A.lr.prototype={}
A.j5.prototype={
D(a){return"Ktx2FormatException: "+this.a},
$io:1}
A.cf.prototype={
a4(){return"TextureContent."+this.b}}
A.cw.prototype={}
A.nZ.prototype={
$0(){var s,r,q,p,o,n,m
for(s=this.b,r=this.a,q=s.length,p=0,o=0;;){n=r.a++
if(!(n<q))return A.a(s,n)
m=s[n]
o=(o|B.a.N(m&127,p))>>>0
if(m<128)return o
p+=7}},
$S:16}
A.nn.prototype={
$0(){var s,r,q=A.S(53,0,!1,t.p)
for(s=1,r=0;r<53;++r){B.b.h(q,r,s)
s+=s}return q},
$S:12}
A.mz.prototype={
e3(a,b,c){var s=this.b,r=s+c,q=this.a
if(r>q.length)throw A.d(B.aU)
B.d.a1(q,s,r,a,b)
this.b+=c}}
A.k2.prototype={
ar(a){var s=this.d6(a)
this.d+=a
return s},
d6(a){var s,r,q,p,o,n,m,l=this,k=l.b+B.a.k(l.d,3)
for(s=l.c,r=l.a,q=r.length,p=0,o=5;o>=0;--o){n=k+o
if(n<s){if(!(n<q))return A.a(r,n)
m=r[n]}else m=0
p=p*256+m}s=$.dW()
r=J.P(s)
return B.a.E(B.a.T(p,r.i(s,l.d&7)),r.i(s,a))}}
A.mr.prototype={
ar(a){var s,r,q,p,o,n,m,l,k,j=this,i=j.c-=a
if(a===0)return 0
if(i<0){s=a+i
if(s<=0)return 0
i=0}else s=a
r=j.b+B.a.k(i,3)
for(q=j.a,p=q.length,o=0,n=5;n>=0;--n){m=r+n
l=m<p?q[m]:0
o=o*256+l}q=$.dW()
p=J.P(q)
k=B.a.E(B.a.T(o,p.i(q,i&7)),p.i(q,s))
return i===j.c?k:k*p.i(q,a-s)}}
A.k3.prototype={}
A.mB.prototype={}
A.kE.prototype={
a4(){return"Channel."+this.b}}
A.a_.prototype={
C(){var s=this.b
return++this.a<s.gn(s)},
gJ(){return this.b.i(0,this.a)},
$iK:1}
A.bB.prototype={
a4(){return"ChannelOrder."+this.b}}
A.f2.prototype={
O(){return new A.f2(new Uint16Array(A.A(this.a)))},
gP(){return B.E},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=A.a2(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){return this.gq()},
gq(){var s,r=this.a
if(!B.r.gR(r)){if(0>=r.length)return A.a(r,0)
r=r[0]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
gB(){var s,r=this.a
if(r.length>1){r=r[1]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
gA(){var s,r=this.a
if(r.length>2){r=r[2]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
gv(){var s,r=this.a
if(r.length>3){r=r[3]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.r.gR(q)){r=A.a2(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=A.a2(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=A.a2(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=A.a2(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f3.prototype={
O(){return new A.f3(new Float32Array(A.A(this.a)))},
gP(){return B.H},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s=this.a,r=s.length
if(b<r){s.$flags&2&&A.b(s)
if(!(b>=0))return A.a(s,b)
s[b]=c}},
gY(){var s=this.a
if(!B.u.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.u.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:1},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.u.gR(q)){q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f4.prototype={
O(){return new A.f4(new Float64Array(A.A(this.a)))},
gP(){return B.P},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s=this.a,r=s.length
if(b<r){s.$flags&2&&A.b(s)
if(!(b>=0))return A.a(s,b)
s[b]=c}},
gY(){var s=this.a
if(!B.a2.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.a2.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:1},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.a2.gR(q)){q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f5.prototype={
O(){return new A.f5(new Int16Array(A.A(this.a)))},
gP(){return B.R},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.ac.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.ac.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:0},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.ac.gR(q)){r=B.c.j(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f6.prototype={
O(){return new A.f6(new Int32Array(A.A(this.a)))},
gP(){return B.S},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.m.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.m.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:0},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.m.gR(q)){A.t(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f7.prototype={
O(){return new A.f7(new Int8Array(A.A(this.a)))},
gP(){return B.Q},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.ad.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.ad.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:0},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.ad.gR(q)){r=B.c.j(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.f8.prototype={
O(){var s=this.b
s===$&&A.c()
return new A.f8(this.a,s)},
gP(){return B.y},
gU(){return null},
cq(a){var s
if(a<this.a){s=this.b
s===$&&A.c()
s=B.a.X(s,7-a)&1}else s=0
return s},
cK(a,b){var s
if(a>=this.a)return
a=7-a
s=this.b
s===$&&A.c()
this.b=b!==0?(s|B.a.L(1,a))>>>0:(s&~(B.a.L(1,a)&255))>>>0},
i(a,b){return this.cq(b)},
h(a,b,c){return this.cK(b,c)},
gY(){return this.cq(0)},
gq(){return this.cq(0)},
gB(){return this.cq(1)},
gA(){return this.cq(2)},
gv(){return this.cq(3)},
gaq(){return A.aj(this)},
ak(a){this.an(a.gq(),a.gB(),a.gA(),a.gv())},
an(a,b,c,d){var s=this
s.cK(0,a)
s.cK(1,b)
s.cK(2,c)
s.cK(3,d)},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1,
gn(a){return this.a}}
A.f9.prototype={
O(){return new A.f9(new Uint16Array(A.A(this.a)))},
gP(){return B.o},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.r.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.r.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:0},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.r.gR(q)){r=B.c.j(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.fa.prototype={
O(){var s=this.b
s===$&&A.c()
return new A.fa(this.a,s)},
gP(){return B.B},
gU(){return null},
cr(a){var s
if(a<this.a){s=this.b
s===$&&A.c()
s=B.a.X(s,6-(a<<1>>>0))&3}else s=0
return s},
cL(a,b){var s,r,q
if(a>=this.a)return
if(!(a>=0&&a<4))return A.a(B.c3,a)
s=B.c3[a]
r=B.c.j(b)
q=this.b
q===$&&A.c()
this.b=(q&s|B.a.L(r&3,6-(a<<1>>>0)))>>>0},
i(a,b){return this.cr(b)},
h(a,b,c){return this.cL(b,c)},
gY(){return this.cr(0)},
gq(){return this.cr(0)},
gB(){return this.cr(1)},
gA(){return this.cr(2)},
gv(){return this.cr(3)},
gaq(){return A.aj(this)},
ak(a){this.an(a.gq(),a.gB(),a.gA(),a.gv())},
an(a,b,c,d){var s=this
s.cL(0,a)
s.cL(1,b)
s.cL(2,c)
s.cL(3,d)},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1,
gn(a){return this.a}}
A.fb.prototype={
O(){return new A.fb(new Uint32Array(A.A(this.a)))},
gP(){return B.I},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.l.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.l.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:0},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.l.gR(q)){r=B.c.j(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.fc.prototype={
O(){return new A.fc(this.a,new Uint8Array(A.A(this.b)))},
gP(){return B.C},
gU(){return null},
cu(a){var s,r
if(a<0||a>=this.a)s=0
else{s=this.b
r=s.length
if(a<2){if(0>=r)return A.a(s,0)
s=B.a.X(s[0],4-(a<<2>>>0))&15}else{if(1>=r)return A.a(s,1)
s=B.a.X(s[1],4-((a&1)<<2))&15}}return s},
cT(a,b){var s,r,q,p
if(a>=this.a)return
s=B.a.M(B.c.j(b),0,15)
if(a>1){a&=1
r=1}else r=0
if(a===0){q=this.b
if(!(r<q.length))return A.a(q,r)
p=q[r]
q.$flags&2&&A.b(q)
q[r]=(p&15|s<<4)>>>0}else if(a===1){q=this.b
if(!(r<q.length))return A.a(q,r)
p=q[r]
q.$flags&2&&A.b(q)
q[r]=(p&240|s)>>>0}},
i(a,b){return this.cu(b)},
h(a,b,c){return this.cT(b,c)},
gY(){return this.cu(0)},
gq(){return this.cu(0)},
gB(){return this.cu(1)},
gA(){return this.cu(2)},
gv(){return this.cu(3)},
gaq(){return A.aj(this)},
ak(a){this.an(a.gq(),a.gB(),a.gA(),a.gv())},
an(a,b,c,d){var s=this
s.cT(0,a)
s.cT(1,b)
s.cT(2,c)
s.cT(3,d)},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1,
gn(a){return this.a}}
A.c0.prototype={
ix(a,b,c,d){var s,r=this.a
r.$flags&2&&A.b(r)
s=r.length
if(0>=s)return A.a(r,0)
r[0]=a
if(1>=s)return A.a(r,1)
r[1]=b
if(2>=s)return A.a(r,2)
r[2]=c
if(3>=s)return A.a(r,3)
r[3]=d},
O(){return new A.c0(new Uint8Array(A.A(this.a)))},
gP(){return B.f},
gn(a){return this.a.length},
gU(){return null},
i(a,b){var s=this.a,r=s.length
if(b<r){if(!(b>=0))return A.a(s,b)
s=s[b]}else s=0
return s},
h(a,b,c){var s,r=this.a,q=r.length
if(b<q){s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(b>=0))return A.a(r,b)
r[b]=s}},
gY(){var s=this.a
if(!B.d.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gq(){var s=this.a
if(!B.d.gR(s)){if(0>=s.length)return A.a(s,0)
s=s[0]}else s=0
return s},
gB(){var s=this.a
return s.length>1?s[1]:0},
gA(){var s=this.a
return s.length>2?s[2]:0},
gv(){var s=this.a
return s.length>3?s[3]:255},
gaq(){return A.aj(this)},
ak(a){var s,r=a.gq(),q=this.a
if(!B.d.gR(q)){r=B.c.j(r)
q.$flags&2&&A.b(q)
if(0>=q.length)return A.a(q,0)
q[0]=r}r=a.gB()
s=q.length
if(s>1){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[1]=r}r=a.gA()
if(s>2){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[2]=r}r=a.gv()
if(s>3){r=B.c.j(r)
q.$flags&2&&A.b(q)
q[3]=r}},
gG(a){return new A.a_(this)},
S(a,b){var s,r
if(b==null)return!1
s=!1
if(t.G.b(b))if(b.gn(b)===this.a.length){s=b.gI(b)
r=A.v(this,A.l(this).l("f.E"))
s=s===A.n(r)}return s},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iL:1}
A.ib.prototype={}
A.cT.prototype={}
A.aW.prototype={
a4(){return"Format."+this.b}}
A.i4.prototype={
a4(){return"BlendMode."+this.b}}
A.cn.prototype={
dk(a){var s=$.pt()
if(!s.W(a))return"<unknown>"
return s.i(0,a).a},
D(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this
for(s=e.a,r=new A.a3(s,s.r,s.e,A.l(s).l("a3<1>")),q=t.p,p=t.r,o=t.N,n=t.P,m="";r.C();){l=r.d
m+=l+"\n"
k=s.i(0,l)
for(l=k.a,l=new A.a3(l,l.r,l.e,A.l(l).l("a3<1>"));l.C();){j=l.d
i=k.i(0,j)
m=i==null?m+("\t"+e.dk(j)+"\n"):m+("\t"+e.dk(j)+": "+i.D(0)+"\n")}for(l=k.b.a,j=new A.a3(l,l.r,l.e,A.l(l).l("a3<1>"));j.C();){h=j.d
m+=h+"\n"
if(!l.W(h))l.h(0,h,new A.bS(A.C(q,p),new A.c5(A.C(o,n))))
g=l.i(0,h)
for(h=g.a,h=new A.a3(h,h.r,h.e,A.l(h).l("a3<1>"));h.C();){f=h.d
i=g.i(0,f)
m=i==null?m+("\t"+e.dk(f)+"\n"):m+("\t"+e.dk(f)+": "+i.D(0)+"\n")}}}return m.charCodeAt(0)==0?m:m},
ar(c6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3=this,c4="Length must be a non-negative integer: ",c5=c6.e
c6.e=!0
s=c6.d
a2=c6.p()
if(a2===18761){c6.e=!1
if(c6.p()!==42){c6.e=c5
return!1}}else if(a2===19789){c6.e=!0
if(c6.p()!==42){c6.e=c5
return!1}}else return!1
r=c6.m()
q=0
a3=c3.a
a4=t.n0
a5=c6.c
a6=t.p
a7=t.r
a8=t.N
a9=t.P
for(;;){b0=r
if(typeof b0!=="number")return b0.ij()
if(!(b0>0))break
try{b0=s
b1=r
if(typeof b0!=="number")return b0.aj()
if(typeof b1!=="number")return A.kk(b1)
b1=b0+b1
c6.d=b1
if(a5-b1<2)break
p=new A.bS(A.C(a6,a7),new A.c5(A.C(a8,a9)))
o=c6.p()
b0=o
if(typeof b0!=="number")return b0.aw()
if(b0*12>a5-c6.d)break
n=o
b0=n
if(b0<0)A.D(A.aV(c4+A.y(b0)))
m=A.i(new Array(b0),a4)
l=0
for(;;){b0=l
b1=n
if(typeof b0!=="number")return b0.ik()
if(typeof b1!=="number")return A.kk(b1)
if(!(b0<b1))break
J.J(m,l,c3.h3(c6,s))
b0=l
if(typeof b0!=="number")return b0.aj()
l=b0+1}k=m
for(b0=k,b1=b0.length,b2=0;b2<b0.length;b0.length===b1||(0,A.I)(b0),++b2){j=b0[b2]
if(j.b!=null){b3=j.a
b4=j.b
b4.toString
J.J(p,b3,b4)}}a3.h(0,"ifd"+A.y(q),p)
b0=q
if(typeof b0!=="number")return b0.aj()
q=b0+1
i=c6.m()
if(J.aT(i,r))break
else r=i}catch(b5){break}}for(b0=new A.c8(a3,a3.r,a3.e,A.l(a3).l("c8<2>"));b0.C();){h=b0.d
for(b1=B.cR.gaZ(),b1=b1.gG(b1);b1.C();){g=b1.gJ()
b3=A.t(g)
if(h.a.W(b3))try{f=J.e(h,g).j(0)
b3=s
b4=f
if(typeof b3!=="number")return b3.aj()
if(typeof b4!=="number")return A.kk(b4)
c6.d=b3+b4
e=new A.bS(A.C(a6,a7),new A.c5(A.C(a8,a9)))
d=c6.p()
c=d
b4=c
if(b4<0)A.D(A.aV(c4+A.y(b4)))
b=A.i(new Array(b4),a4)
a=0
for(;;){b3=a
b4=c
if(typeof b3!=="number")return b3.ik()
if(typeof b4!=="number")return A.kk(b4)
if(!(b3<b4))break
J.J(b,a,c3.h3(c6,s))
b3=a
if(typeof b3!=="number")return b3.aj()
a=b3+1}a0=b
for(b3=a0,b4=b3.length,b2=0;b2<b3.length;b3.length===b4||(0,A.I)(b3),++b2){a1=b3[b2]
if(a1.b!=null){b6=a1.a
b7=a1.b
b7.toString
J.J(e,b6,b7)}}b3=h.b
b4=B.cR.i(0,g)
b4.toString
b3.a.h(0,b4,a9.a(e))}catch(b5){continue}}}c3.b=null
b8=a3.i(0,"ifd1")
if(b8!=null){a3=b8.a
a3=a3.W(513)&&a3.W(514)}else a3=!1
if(a3){b9=b8.i(0,513).j(0)
c0=b8.i(0,514).j(0)
a3=s
if(typeof a3!=="number")return a3.aj()
c1=a3+b9
if(c0>0){a3=s
if(typeof a3!=="number")return A.kk(a3)
a3=c1>=a3&&c1+c0<=a5}else a3=!1
if(a3){c2=c6.d
c6.d=c1
c3.b=c6.ai(c0).a2()
c6.d=c2}}c6.e=c5
return!1},
h3(a,b){var s,r,q,p,o,n,m,l=a.p(),k=a.p(),j=a.m(),i=new A.k1(l,null)
if(k>=14)return i
s=B.cq[k]
r=j*B.au[k]
q=a.d
if((r>4?a.d=a.m()+b:q)+r>a.c)return i
p=a.ai(r)
switch(s.a){case 0:break
case 6:i.b=new A.cr(new Int8Array(A.A(J.kr(B.d.gu(p.a2()),0,j))))
break
case 1:i.b=new A.c4(new Uint8Array(A.A(p.ai(j).a2())))
break
case 7:i.b=new A.ec(new Uint8Array(A.A(p.ai(j).a2())))
break
case 2:i.b=new A.db(j===0?"":p.am(j-1))
break
case 3:i.b=A.q_(p,j)
break
case 4:i.b=A.pV(p,j)
break
case 5:i.b=A.pW(p,j)
break
case 10:i.b=A.pY(p,j)
break
case 8:i.b=A.pZ(p,j)
break
case 9:i.b=A.pX(p,j)
break
case 11:i.b=A.q0(p,j)
break
case 12:i.b=A.pU(p,j)
break
case 13:if(j===1){o=new A.ea(0)
n=p.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=n
n=$.ao()
if(0>=n.length)return A.a(n,0)
o.a=n[0]
i.b=o}break}a.d=q+4
return i}}
A.k1.prototype={}
A.ir.prototype={}
A.c5.prototype={
iE(a){a.a.b7(0,new A.ld(this))},
i(a,b){var s=this.a
if(!s.W(b))s.h(0,b,new A.bS(A.C(t.p,t.r),new A.c5(A.C(t.N,t.P))))
s=s.i(0,b)
s.toString
return s}}
A.ld.prototype={
$2(a,b){var s
A.aQ(a)
s=A.pT(t.P.a(b))
this.a.a.h(0,a,s)
return s},
$S:19}
A.bS.prototype={
lr(a){a.a.b7(0,new A.le(this))
a.b.a.b7(0,new A.lf(this))},
i(a,b){var s=this.a.i(0,b)
return s},
h(a,b,c){this.a.h(0,b,c)},
geY(){var s=this.a.i(0,274)
return s==null?null:s.j(0)},
seY(a){this.a.mg(0,274)}}
A.le.prototype={
$2(a,b){var s
A.t(a)
s=t.r.a(b).O()
this.a.a.h(0,a,s)
return s},
$S:38}
A.lf.prototype={
$2(a,b){var s
A.aQ(a)
s=A.pT(t.P.a(b))
this.a.b.a.h(0,a,s)
return s},
$S:19}
A.aF.prototype={
a4(){return"IfdValueType."+this.b}}
A.al.prototype={
a9(a,b){A.t(b)
return 0},
j(a){return this.a9(0,0)},
bu(){return new Uint8Array(0)},
D(a){return""},
S(a,b){var s=this
if(b==null)return!1
return b instanceof A.al&&s.gaO()===b.gaO()&&s.gn(s)===b.gn(b)&&s.gI(s)===b.gI(b)},
gI(a){return 0}}
A.c4.prototype={
O(){return new A.c4(new Uint8Array(A.A(this.a)))},
gaO(){return B.bL},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.c4){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return this.a},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.db.prototype={
O(){return new A.db(this.a)},
gaO(){return B.k},
gn(a){return this.a.length+1},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.db){s=this.a
r=b.a
s=s.length+1===r.length+1&&B.n.gI(s)===B.n.gI(r)}else s=!1
return s},
gI(a){return B.n.gI(this.a)},
bu(){return new Uint8Array(A.A(new A.bC(this.a)))},
D(a){return this.a}}
A.dg.prototype={
iJ(a,b){var s,r,q,p
for(s=this.a,r=s.$flags|0,q=0;q<b;++q){p=a.p()
r&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p}},
O(){return new A.dg(new Uint16Array(A.A(this.a)))},
gaO(){return B.j},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.dg){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return J.ak(B.r.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.cq.prototype={
iG(a,b){var s,r,q,p
for(s=this.a,r=s.$flags|0,q=0;q<b;++q){p=a.m()
r&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p}},
O(){return new A.cq(new Uint32Array(A.A(this.a)))},
gaO(){return B.q},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.cq){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return J.ak(B.l.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.dc.prototype={
O(){return new A.dc(A.oq(this.a,!0,t.k))},
gaO(){return B.w},
gn(a){return this.a.length},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b].j(0)},
j(a){return this.a9(0,0)},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.dc){s=this.a
r=s.length
q=b.a
s=r===q.length&&A.n(s)===A.n(q)}else s=!1
return s},
gI(a){return A.n(this.a)},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=s[0].D(0)}else s=A.y(s)
return s}}
A.cr.prototype={
O(){return new A.cr(new Int8Array(A.A(this.a)))},
gaO(){return B.bQ},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.cr){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return J.ak(B.ad.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.df.prototype={
iI(a,b){var s,r,q,p,o
for(s=this.a,r=s.$flags|0,q=0;q<b;++q){p=a.p()
o=$.aR()
o.$flags&2&&A.b(o)
o[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
p=p[0]
r&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p}},
O(){return new A.df(new Int16Array(A.A(this.a)))},
gaO(){return B.bR},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.df){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return J.ak(B.ac.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.dd.prototype={
iH(a,b){var s,r,q,p,o
for(s=this.a,r=s.$flags|0,q=0;q<b;++q){p=a.m()
o=$.W()
o.$flags&2&&A.b(o)
o[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
p=p[0]
r&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p}},
O(){return new A.dd(new Int32Array(A.A(this.a)))},
gaO(){return B.bS},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.dd){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b]},
j(a){return this.a9(0,0)},
bu(){return J.ak(B.m.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=""+s[0]}else s=A.y(s)
return s}}
A.de.prototype={
O(){return new A.de(A.oq(this.a,!0,t.k))},
gaO(){return B.bM},
gn(a){return this.a.length},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.de){s=this.a
r=s.length
q=b.a
s=r===q.length&&A.n(s)===A.n(q)}else s=!1
return s},
gI(a){return A.n(this.a)},
a9(a,b){var s
A.t(b)
s=this.a
if(!(b>=0&&b<s.length))return A.a(s,b)
return s[b].j(0)},
j(a){return this.a9(0,0)},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=s[0].D(0)}else s=A.y(s)
return s}}
A.eb.prototype={
iK(a,b){var s,r,q,p,o
for(s=this.a,r=s.$flags|0,q=0;q<b;++q){p=a.m()
o=$.W()
o.$flags&2&&A.b(o)
o[0]=p
p=$.cN()
if(0>=p.length)return A.a(p,0)
p=p[0]
r&2&&A.b(s)
if(!(q<s.length))return A.a(s,q)
s[q]=p}},
O(){return new A.eb(new Float32Array(A.A(this.a)))},
gaO(){return B.bN},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.eb){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
bu(){return J.ak(B.u.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=A.y(s[0])}else s=A.y(s)
return s}}
A.e9.prototype={
iF(a,b){var s,r
for(s=this.a,r=0;r<b;++r)B.a2.h(s,r,a.e0())},
O(){return new A.e9(new Float64Array(A.A(this.a)))},
gaO(){return B.bO},
gn(a){return this.a.length},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.e9){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
bu(){return J.ak(B.a2.gu(this.a))},
D(a){var s=this.a,r=s.length
if(r===1){if(0>=r)return A.a(s,0)
s=A.y(s[0])}else s=A.y(s)
return s}}
A.ec.prototype={
O(){return new A.ec(new Uint8Array(A.A(this.a)))},
gaO(){return B.U},
gn(a){return this.a.length},
bu(){return this.a},
S(a,b){var s,r
if(b==null)return!1
if(b instanceof A.ec){s=this.a
r=b.a
s=s.length===r.length&&A.n(s)===A.n(r)}else s=!1
return s},
gI(a){return A.n(this.a)},
D(a){return"<data>"}}
A.ea.prototype={
O(){return A.tS(this.a)},
gaO(){return B.bP},
gn(a){return 1},
S(a,b){var s
if(b==null)return!1
s=!1
if(b instanceof A.ea)s=this.a===b.a
return s},
gI(a){return this.a},
a9(a,b){if(A.t(b)!==0)throw A.d(A.oM("Ifd tags must have exactly one entry (the offset)"))
return this.a},
j(a){return this.a9(0,0)},
bu(){var s=this.a
return new Uint8Array(A.A(A.i([B.a.k(s,24),B.a.k(s,16),B.a.k(s,8),s],t.t)))},
D(a){return"Ifd@"+this.a}}
A.aE.prototype={
a4(){return"BmpCompression."+this.b}}
A.kB.prototype={}
A.bZ.prototype={
fe(a,b){var s,r,q,p,o,n,m,l=this,k=l.d,j=k<=40
if(j){s=l.r
s=s===B.aM||s===B.aN}else s=!0
if(s){s=l.as=a.m()
r=A.nA(s)
l.CW=r
q=B.a.X(s,r)
s=q>0
l.cx=s?255/q:0
r=l.at=a.m()
p=A.nA(r)
l.cy=p
o=B.a.X(r,p)
l.db=s?255/o:0
r=l.ax=a.m()
p=A.nA(r)
l.dx=p
n=B.a.X(r,p)
l.dy=s?255/n:0
if(!j||l.r===B.aN){j=l.ay=a.m()
s=A.nA(j)
l.fr=s
m=B.a.X(j,s)
l.fx=m>0?255/m:0}else if(l.f===16){l.ay=4278190080
l.fr=24
l.fx=1}else{l.ay=4278190080
l.fr=24
l.fx=1}}else if(l.f===16){l.as=31744
l.CW=10
l.cx=8.225806451612904
l.at=992
l.cy=5
l.db=8.225806451612904
l.ax=31
l.dx=0
l.dy=8.225806451612904
l.fx=l.fr=l.ay=0}else{l.as=16711680
l.CW=16
l.cx=1
l.at=65280
l.cy=8
l.db=1
l.ax=255
l.dx=0
l.dy=1
l.ay=4278190080
l.fr=24
l.fx=1}j=a.d
a.d=j+(k-(j-l.fy))
if(l.f<=8)l.m9(a)},
gd1(){var s=this.d
if(s!==40)if(s===124){s=this.ay
s===$&&A.c()
s=s===0}else s=!1
else s=!0
return s},
ga8(){return Math.abs(this.c)},
m9(a){var s,r,q,p,o,n=this,m=n.z
if(m===0)m=B.a.N(1,n.f)
n.ch=new A.bG(new Uint8Array(m*3),m,3)
for(s=0;s<m;++s){r=J.e(a.a,a.d++)
q=J.e(a.a,a.d++)
p=J.e(a.a,a.d++)
o=J.e(a.a,a.d++)
n.ch.dl(s,p,q,r,o)}},
lC(a,b){var s,r,q,p,o,n,m,l,k,j=this
t.jO.a(b)
if(j.ch!=null){s=j.f
if(s===1){r=a.K()
for(q=7;q>=0;--q)b.$4(B.a.aP(r,q)&1,0,0,0)
return}else if(s===2){r=a.K()
for(q=6;q>=0;q-=2)b.$4(B.a.aP(r,q)&2,0,0,0)}else if(s===4){r=a.K()
b.$4(B.a.k(r,4)&15,0,0,0)
b.$4(r&15,0,0,0)
return}else if(s===8){b.$4(a.K(),0,0,0)
return}}s=j.r
if(s===B.aM&&j.f===32){p=a.m()
s=j.as
s===$&&A.c()
o=j.CW
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.cx
s===$&&A.c()
n=B.c.j(o*s)
s=j.at
s===$&&A.c()
o=j.cy
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.db
s===$&&A.c()
m=B.c.j(o*s)
s=j.ax
s===$&&A.c()
o=j.dx
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.dy
s===$&&A.c()
l=B.c.j(o*s)
if(j.gd1())k=255
else{s=j.ay
s===$&&A.c()
o=j.fr
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.fx
s===$&&A.c()
k=B.c.j(o*s)}return b.$4(n,m,l,k)}else{o=j.f
if(o===32&&s===B.bp){l=a.K()
m=a.K()
n=a.K()
k=a.K()
return b.$4(n,m,l,j.gd1()?255:k)}else if(o===24){l=a.K()
m=a.K()
return b.$4(a.K(),m,l,255)}else if(o===16){p=a.p()
s=j.as
s===$&&A.c()
o=j.CW
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.cx
s===$&&A.c()
n=B.c.j(o*s)
s=j.at
s===$&&A.c()
o=j.cy
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.db
s===$&&A.c()
m=B.c.j(o*s)
s=j.ax
s===$&&A.c()
o=j.dx
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.dy
s===$&&A.c()
l=B.c.j(o*s)
if(j.gd1())k=255
else{s=j.ay
s===$&&A.c()
o=j.fr
o===$&&A.c()
o=B.a.X((p&s)>>>0,o)
s=j.fx
s===$&&A.c()
k=B.c.j(o*s)}return b.$4(n,m,l,k)}else throw A.d(A.r("Unsupported bitsPerPixel ("+o+") or compression ("+s.D(0)+")."))}},
$iV:1}
A.i5.prototype={
bA(a){var s,r
if(!A.pD(A.B(a,!1,null,0))||a.length<18)return!1
s=A.B(a,!1,null,0)
s.d+=14
r=s.m()
return r>=12&&r<=124},
b3(a){var s
if(!this.bA(a))return null
s=A.B(a,!1,null,0)
this.a=s
return this.b=A.tl(s,null)},
ap(a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=this,a=null,a0=b.b
if(a0==null)return new A.c6(a,a,a,a,0,B.i,0,0)
s=b.a
s===$&&A.c()
r=a0.a.b
r===$&&A.c()
s.d=r
q=a0.f
r=a0.b
p=B.a.F(r*q+31,32)*4
s=b.c
if(s)o=4
else if(q===1||q===4||q===8)o=1
else{n=q===32?4:3
o=n}if(s)m=B.f
else if(q===1)m=B.y
else{if(q===2)n=B.B
else if(q===4)n=B.C
else n=B.f
m=n}l=s?a:a0.ch
k=A.a8(a,a,m,0,B.i,a0.ga8(),a,0,o,l,B.f,r,!1)
for(j=k.ga8()-1,s=a0.c,r=1/s<0,n=s<0,s=s===0;j>=0;--j){i={}
if(!(s?r:n))h=j
else{g=k.a
g=g==null?a:g.b
h=(g==null?0:g)-1-j}g=b.a
f=g.az(p)
g.d=g.d+(f.c-f.d)
g=k.a
e=g==null
d=e?a:g.a
if(d==null)d=0
i.a=0
c=e?a:g.ag(0,h,a)
if(c==null)c=new A.ap()
while(i.a<d)a0.lC(f,new A.kA(i,b,d,a0,c))}return k},
b6(a,b){if(this.b3(a)==null)return null
return this.ap(0)}}
A.kA.prototype={
$4(a,b,c,d){var s,r,q=this,p=q.a
if(p.a<q.c){s=q.b.c&&q.d.ch!=null
r=q.e
if(s){s=q.d
r.an(s.ch.b2(a),s.ch.b1(a),s.ch.b0(a),s.ch.ba(a))}else r.an(a,b,c,d)
r.C();++p.a}},
$S:40}
A.kH.prototype={}
A.V.prototype={}
A.kF.prototype={}
A.is.prototype={}
A.fA.prototype={
d5(){return this.w},
bv(a,b,c,d,e){throw A.d(A.r("B44 compression not yet supported."))},
cI(a,b,c){return this.bv(a,b,c,null,null)},
D(a){return A.y(this.r)+" "+this.x}}
A.e3.prototype={
a4(){return"ExrChannelType."+this.b}}
A.cW.prototype={
a4(){return"ExrChannelName."+this.b}}
A.it.prototype={
iz(a){var s=this,r=a.da()
s.a=r
if(r.length===0)return
r=a.m()
if(!(r<3))return A.a(B.cf,r)
s.c=B.cf[r]
a.K()
a.d+=3
s.f=a.m()
s.r=a.m()
r=s.a
if(r==="R"){s.w=!0
s.b=B.dE}else if(r==="G"){s.w=!0
s.b=B.dF}else if(r==="B"){s.w=!0
s.b=B.dG}else if(r==="A"){s.w=!0
s.b=B.dH}else{s.w=!1
s.b=B.dI}switch(s.c.a){case 0:s.d=4
break
case 1:s.d=2
break
case 2:s.d=4
break}}}
A.bD.prototype={
a4(){return"ExrCompressorType."+this.b}}
A.c1.prototype={
bv(a,b,c,d,e){throw A.d(A.r("Unsupported compression type"))},
cI(a,b,c){return this.bv(a,b,c,null,null)}}
A.iK.prototype={}
A.iu.prototype={
shW(a){this.c=t.T.a(a)}}
A.iv.prototype={
iA(a){var s,r,q,p,o=this,n=A.B(a,!1,null,0)
if(n.m()!==20000630)throw A.d(A.r("File is not an OpenEXR image file."))
s=o.d=n.K()
if(s!==2)throw A.d(A.r("Cannot read version "+s+" image files."))
s=o.e=n.bs()
if((s&4294967289)>>>0!==0)throw A.d(A.r("The file format version number's flag field contains unrecognized flags."))
if((s&16)===0){r=o.c
q=A.q2(r.length,(s&2)!==0,n)
if(q.w>0)B.b.t(r,q)}else for(s=o.c;;){q=A.q2(s.length,(o.e&2)!==0,n)
if(q.w<=0)break
B.b.t(s,q)}s=o.c
r=s.length
if(r===0)throw A.d(A.r("Error reading image header"))
for(p=0;p<s.length;s.length===r||(0,A.I)(s),++p)s[p].m8(n)
o.kY(n)},
kY(a){var s,r,q,p,o=this
for(s=o.c,r=s.length,q=0;q<s.length;s.length===r||(0,A.I)(s),++q){p=s[q]
o.a=Math.max(o.a,p.w)
o.b=Math.max(o.b,p.x)
if(p.db)o.l6(p,a)
else o.l5(p,a)}},
l6(b6,b7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=null,b5=this.e
b5===$&&A.c()
s=(b5&16)!==0
b5=b6.b
b5.toString
r=b6.CW
q=b6.ay
p=A.u(b7,b4,0)
o=b6.c
n=b6.a
m=0
l=0
for(;;){k=b6.k1
k.toString
if(!(m<k))break
j=0
for(;;){k=b6.id
k.toString
if(!(j<k))break
k=l!==0
i=0
h=0
for(;;){g=b6.go
if(!(m<g.length))return A.a(g,m)
if(!(i<g[m]))break
f=0
for(;;){g=b6.fy
if(!(j<g.length))return A.a(g,j)
if(!(f<g[j]))break
if(k)break
if(!(l>=0&&l<q.length))return A.a(q,l)
g=q[l]
if(!(h>=0&&h<g.length))return A.a(g,h)
p.d=g[h]
if(s)if(p.m()!==n)throw A.d(A.r("Invalid Image Data"))
e=p.m()
d=p.m()
p.m()
p.m()
c=p.az(p.m())
p.d=p.d+(c.c-c.d)
g=b6.dy
g.toString
b=d*g
a=b6.dx
a.toString
g=r.bv(c,e*a,b,a,g)
a=g.length
a=Math.min(a,a)
a0=new A.ay(g,0,a,0,!1)
a1=r.a
a2=r.b
a3=o.length
a4=0
a5=0
for(;;){if(!(a5<a2&&b<this.b))break
for(a6=0;a6<a3;++a6){if(a4>=a)break
if(!(a6<o.length))return A.a(o,a6)
a7=o[a6]
g=b6.dx
g.toString
a8=e*g
for(a9=0;a9<a1;++a9,++a8){g=a7.c
g===$&&A.c()
switch(g.a){case 1:g=a0.p()
b0=$.a1
b0=b0!=null?b0:A.ab()
if(!(g<b0.length))return A.a(b0,g)
b1=b0[g]
break
case 2:b1=a0.p()
break
case 0:b1=a0.m()
break
default:b1=b4}g=a7.d
g===$&&A.c()
a4+=g
g=a7.w
g===$&&A.c()
if(g){g=b5.a
b2=g==null?b4:g.ag(a8,b,b4)
if(b2==null)b2=new A.ap()
g=a7.b
g===$&&A.c()
b2.h(0,g.a,b1)}else{g=a7.a
g===$&&A.c()
b0=b5.b
b3=b0!=null?b0.i(0,g):b4
if(b3!=null)b3.a5(a8,b,b1,0,0)}}}++a5;++b}++f;++h}++i}++j;++l}++m}},
l5(a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6=null,a7=this.e
a7===$&&A.c()
s=(a7&16)!==0
a7=a8.b
a7.toString
r=a8.CW
q=a8.ay
if(0>=q.length)return A.a(q,0)
p=q[0]
o=a8.cx
n=A.u(a9,a6,0)
for(q=p.length,m=a8.c,l=r!=null,k=0,j=0;j<q;++j){n.d=p[j]
if(s)if(n.m()!==3.141592653589793)throw A.d(A.r("Invalid Image Data"))
i=n.m()
h=$.W()
h.$flags&2&&A.b(h)
h[0]=i
i=$.ao()
if(0>=i.length)return A.a(i,0)
h[0]=n.m()
g=n.az(i[0])
n.d=n.d+(g.c-g.d)
if(l){i=r.cI(g,0,k)
h=i.length
f=new A.ay(i,0,Math.min(h,h),0,!1)}else f=g
e=f.c-f.d
d=m.length
c=0
for(;;){if(!(c<o&&k<this.b))break
i=a8.cy
if(!(k>=0&&k<i.length))return A.a(i,k)
b=i[k]
if(b>=e)break
for(a=0;a<d;++a){if(b>=e)break
if(!(a<m.length))return A.a(m,a)
a0=m[a]
a1=a8.w
for(a2=0;a2<a1;++a2){i=a0.c
i===$&&A.c()
switch(i.a){case 1:i=f.p()
h=$.a1
h=h!=null?h:A.ab()
if(!(i<h.length))return A.a(h,i)
a3=h[i]
break
case 2:a3=f.p()
break
case 0:a3=f.m()
break
default:a3=a6}i=a0.d
i===$&&A.c()
b+=i
i=a0.w
i===$&&A.c()
if(i){i=a7.a
a4=i==null?a6:i.ag(a2,k,a6)
if(a4==null)a4=new A.ap()
i=a0.b
i===$&&A.c()
a4.h(0,i.a,a3)}else{i=a0.a
i===$&&A.c()
h=a7.b
a5=h!=null?h.i(0,i):a6
if(a5!=null)a5.a5(a2,k,a3,0,0)}}}++c;++k}}},
$iV:1}
A.fk.prototype={
iB(a6,a7,a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3=this,a4=null,a5=A.C(t.N,t.w)
for(s=a3.e,r=t.t,q=t.L,p=a3.c,o=B.E;;){n=a8.da()
if(n.length===0)break
a8.da()
m=a8.az(a8.m())
a8.d=a8.d+(m.c-m.d)
s.h(0,n,new A.is())
switch(n){case"channels":for(;;){l=new A.it()
l.iz(m)
k=l.a
k===$&&A.c()
if(k.length===0)break
j=l.w
j===$&&A.c()
if(j){++a3.d
k=l.c
k===$&&A.c()
if(k===B.aR)o=B.E
else o=k===B.aS?B.H:B.I}else{j=l.c
j===$&&A.c()
if(j===B.aR){j=a3.w
i=a3.x
a5.h(0,k,new A.ed(new Uint16Array(j*i),j,i,1))}else if(j===B.aS){j=a3.w
i=a3.x
a5.h(0,k,new A.ee(new Float32Array(j*i),j,i,1))}else if(j===B.bx){j=a3.w
i=a3.x
a5.h(0,k,new A.ei(new Uint32Array(j*i),j,i,1))}}B.b.t(p,l)}break
case"chromaticities":k=new Float32Array(8)
a3.at=k
j=m.m()
i=$.W()
i.$flags&2&&A.b(i)
i[0]=j
j=$.cN()
if(0>=j.length)return A.a(j,0)
k[0]=j[0]
k=a3.at
i[0]=m.m()
h=j[0]
k.$flags&2&&A.b(k)
k[1]=h
h=a3.at
i[0]=m.m()
k=j[0]
h.$flags&2&&A.b(h)
h[2]=k
k=a3.at
i[0]=m.m()
h=j[0]
k.$flags&2&&A.b(k)
k[3]=h
h=a3.at
i[0]=m.m()
k=j[0]
h.$flags&2&&A.b(h)
h[4]=k
k=a3.at
i[0]=m.m()
h=j[0]
k.$flags&2&&A.b(k)
k[5]=h
h=a3.at
i[0]=m.m()
k=j[0]
h.$flags&2&&A.b(h)
h[6]=k
k=a3.at
i[0]=m.m()
j=j[0]
k.$flags&2&&A.b(k)
k[7]=j
break
case"compression":k=J.e(m.a,m.d++)
if(!(k>=0&&k<8))return A.a(B.cr,k)
a3.ax=B.cr[k]
break
case"dataWindow":k=m.m()
j=$.W()
j.$flags&2&&A.b(j)
j[0]=k
k=$.ao()
if(0>=k.length)return A.a(k,0)
i=k[0]
j[0]=m.m()
h=k[0]
j[0]=m.m()
g=k[0]
j[0]=m.m()
k=q.a(A.i([i,h,g,k[0]],r))
a3.r=k
a3.w=k[2]-k[0]+1
a3.x=k[3]-k[1]+1
break
case"displayWindow":k=m.m()
j=$.W()
j.$flags&2&&A.b(j)
j[0]=k
k=$.ao()
if(0>=k.length)return A.a(k,0)
j[0]=m.m()
j[0]=m.m()
j[0]=m.m()
break
case"lineOrder":break
case"pixelAspectRatio":k=m.m()
j=$.W()
j.$flags&2&&A.b(j)
j[0]=k
k=$.cN()
if(0>=k.length)return A.a(k,0)
break
case"screenWindowCenter":k=m.m()
j=$.W()
j.$flags&2&&A.b(j)
j[0]=k
k=$.cN()
if(0>=k.length)return A.a(k,0)
j[0]=m.m()
break
case"screenWindowWidth":k=m.m()
j=$.W()
j.$flags&2&&A.b(j)
j[0]=k
k=$.cN()
if(0>=k.length)return A.a(k,0)
break
case"tiles":a3.dx=m.m()
a3.dy=m.m()
f=J.e(m.a,m.d++)
a3.fr=f&15
a3.fx=B.a.k(f,4)&15
break
case"type":e=m.da()
if(e!=="deepscanline")if(e!=="deeptile")throw A.d(A.r("EXR Invalid type: "+e))
break
default:break}}s=a3.w
a3.b=A.a8(a4,a4,o,0,B.i,a3.x,a4,0,a3.d,a4,B.f,s,!1)
for(s=new A.a3(a5,a5.r,a5.e,a5.$ti.l("a3<1>"));s.C();){r=s.d
q=a3.b
q.toString
k=a5.i(0,r)
k.toString
q.ip(r,k)}if(a3.db){s={}
r=a3.r
r===$&&A.c()
a3.id=a3.jb(r[0],r[2],r[1],r[3])
r=a3.r
a3.k1=a3.jc(r[0],r[2],r[1],r[3])
if(a3.fr!==2)a3.k1=1
r=a3.id
r.toString
q=a3.r
a3.fy=a3.fn(r,q[0],q[2],a3.dx,a3.fx)
q=a3.k1
q.toString
r=a3.r
a3.go=a3.fn(q,r[1],r[3],a3.dy,a3.fx)
r=a3.ja()
a3.k2=r
q=a3.dx
q.toString
q=r*q
a3.k3=q
a3.CW=A.pK(a3.ax,a3,q,a3.dy)
s.a=s.b=0
q=a3.id
q.toString
r=a3.k1
r.toString
a3.ay=A.qb(q*r,new A.kO(s,a3),t.mC)}else{s=a3.x
r=a3.ch=new Uint32Array(s+1)
for(q=p.length,k=a3.r,j=a3.w,d=0;d<q;++d){c=p[d]
i=c.d
i===$&&A.c()
h=c.f
h===$&&A.c()
b=B.a.T(i*j,h)
for(i=c.r,a=0;a<s;++a){k===$&&A.c()
h=k[1]
i===$&&A.c()
if(B.a.E(a+h,i)===0)r[a]=r[a]+b}}for(a0=0,a=0;a<s;++a)a0=Math.max(a0,r[a])
s=A.pK(a3.ax,a3,a0,a4)
a3.CW=s
s=a3.cx=s.d5()
r=a3.ch
q=r.length
p=new Uint32Array(q)
a3.cy=p
for(--q,a1=0,a2=0;a2<=q;++a2){if(B.a.E(a2,s)===0)a1=0
p[a2]=a1
a1+=r[a2]}s=B.a.T(a3.x+s,s)
a3.ay=A.i([new Uint32Array(s-1)],t.mD)}},
jb(a,b,c,d){var s,r,q,p,o=this
switch(o.fr){case 0:s=1
break
case 1:r=Math.max(b-a+1,d-c+1)
q=o.fx
A.t(r)
s=(q===0?o.dD(r):o.dt(r))+1
break
case 2:p=b-a+1
s=(o.fx===0?o.dD(p):o.dt(p))+1
break
default:throw A.d(A.r("Unknown LevelMode format."))}return s},
jc(a,b,c,d){var s,r,q,p,o=this
switch(o.fr){case 0:s=1
break
case 1:r=Math.max(b-a+1,d-c+1)
q=o.fx
A.t(r)
s=(q===0?o.dD(r):o.dt(r))+1
break
case 2:p=d-c+1
s=(o.fx===0?o.dD(p):o.dt(p))+1
break
default:throw A.d(A.r("Unknown LevelMode format."))}return s},
dD(a){var s
for(s=0;a>1;){++s
a=B.a.k(a,1)}return s},
dt(a){var s,r
for(s=0,r=0;a>1;){if((a&1)!==0)r=1;++s
a=B.a.k(a,1)}return s+r},
ja(){var s,r,q,p,o
for(s=this.c,r=s.length,q=0,p=0;p<r;++p){o=s[p].d
o===$&&A.c()
q+=o}return q},
fn(a,b,c,d,e){var s,r,q,p,o,n,m=J.aN(a,t.p)
for(s=e===1,r=c-b+1,q=0;q<a;++q){p=B.a.N(1,q)
o=B.a.T(r,p)
if(s&&o*p<r)++o
n=Math.max(o,1)
d.toString
m[q]=B.a.T(n+d-1,d)}return m}}
A.kO.prototype={
$1(a){var s,r,q,p,o=this.b,n=o.fy,m=this.a,l=m.b
if(!(l<n.length))return A.a(n,l)
n=n[l]
s=o.go
r=m.a
if(!(r<s.length))return A.a(s,r)
s=s[r]
q=new Uint32Array(n*s)
p=l+1
m.b=p
if(p===o.id){m.b=0
m.a=r+1}return q},
$S:41}
A.iL.prototype={
m8(a){var s,r,q,p,o,n=this
if(n.db)for(s=0;s<n.ay.length;++s){r=0
for(;;){q=n.ay
if(!(s<q.length))return A.a(q,s)
q=q[s]
if(!(r<q.length))break
p=a.f_()
q.$flags&2&&A.b(q)
q[r]=p;++r}}else{q=n.ay
if(0>=q.length)return A.a(q,0)
o=q[0].length
for(s=0;s<o;++s){q=n.ay
if(0>=q.length)return A.a(q,0)
q=q[0]
p=a.f_()
q.$flags&2&&A.b(q)
if(!(s<q.length))return A.a(q,s)
q[s]=p}}}}
A.iM.prototype={
iO(a,b,c){var s,r,q,p=this,o=a.c.length,n=J.aN(o,t.nA)
for(s=0;s<o;++s)n[s]=new A.hJ()
p.y=t.a3.a(n)
r=p.w
r.toString
q=B.a.F(r*p.x,2)
p.z=new Uint16Array(q)},
d5(){return this.x},
bv(a6,a7,a8,a9,b0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5=this
if(a9==null)a9=a5.c.w
if(b0==null)b0=a5.c.cx
s=a7+a9-1
r=a8+b0-1
q=a5.c
p=q.w
if(s>p)s=p-1
p=q.x
if(r>p)r=p-1
a5.a=s-a7+1
a5.b=r-a8+1
o=q.c
n=o.length
for(m=0,l=0;l<n;++l){k=o[l]
q=a5.y
q===$&&A.c()
if(!(l<q.length))return A.a(q,l)
j=q[l]
j.b=j.a=m
q=k.f
q===$&&A.c()
i=B.a.T(a7,q)
h=B.a.T(s,q)
q=i*q<a7?0:1
q=h-i+q
j.c=q
p=k.r
p===$&&A.c()
i=B.a.T(a8,p)
h=B.a.T(r,p)
g=i*p<a8?0:1
g=h-i+g
j.d=g
j.e=p
p=k.d
p===$&&A.c()
p=p/2|0
j.f=p
m+=q*g*p}f=a6.p()
e=a6.p()
if(e>=8192)throw A.d(A.r("Error in header for PIZ-compressed data (invalid bitmap size)."))
d=new Uint8Array(8192)
if(f<=e){c=a6.ai(e-f+1)
b=c.c-c.d
for(a=f,l=0;l<b;++l,a=a0){a0=a+1
q=J.e(c.a,c.d+l)
if(!(a<8192))return A.a(d,a)
d[a]=q}}a1=new Uint16Array(65536)
a2=a5.lc(d,a1)
A.tA(a6,a6.m(),a5.z,m)
for(l=0;l<n;++l){q=a5.y
q===$&&A.c()
if(!(l<q.length))return A.a(q,l)
j=q[l]
a=0
for(;;){q=j.f
q===$&&A.c()
if(!(a<q))break
p=a5.z
p.toString
g=j.a
g===$&&A.c()
a3=j.c
a3===$&&A.c()
a4=j.d
a4===$&&A.c()
A.tD(p,g+a,a3,q,a4,a3*q,a2);++a}}q=a5.z
q.toString
a5.j0(a1,q,m)
q=a5.r
if(q==null){q=a5.w
q.toString
q=a5.r=A.lI(q*a5.x+73728)}q.a=0
for(;a8<=r;++a8)for(l=0;l<n;++l){q=a5.y
q===$&&A.c()
if(!(l<q.length))return A.a(q,l)
j=q[l]
q=j.e
q===$&&A.c()
if(B.a.E(a8,q)!==0)continue
q=j.c
q===$&&A.c()
p=j.f
p===$&&A.c()
a7=q*p
for(;a7>0;--a7){q=a5.r
q.toString
p=a5.z
p.toString
g=j.b
g===$&&A.c()
j.b=g+1
if(!(g>=0&&g<p.length))return A.a(p,g)
q.ib(p[g])}}q=a5.r
return J.U(B.d.gu(q.c),0,q.a)},
cI(a,b,c){return this.bv(a,b,c,null,null)},
j0(a,b,c){var s,r,q,p=t.L
p.a(a)
p.a(b)
for(p=b.length,s=b.$flags|0,r=0;r<c;++r){if(!(r<p))return A.a(b,r)
q=b[r]
if(!(q>=0&&q<65536))return A.a(a,q)
q=a[q]
s&2&&A.b(b)
b[r]=q}},
lc(a,b){var s,r,q,p,o,n
for(s=b.$flags|0,r=0,q=0;q<65536;++q){if(q!==0){p=q>>>3
if(!(p<8192))return A.a(a,p)
p=(a[p]&1<<(q&7))>>>0!==0}else p=!0
if(p){o=r+1
s&2&&A.b(b)
if(!(r<65536))return A.a(b,r)
b[r]=q
r=o}}for(o=r;o<65536;o=n){n=o+1
s&2&&A.b(b)
if(!(o<65536))return A.a(b,o)
b[o]=0}return r-1}}
A.hJ.prototype={}
A.iN.prototype={
d5(){return this.x},
bv(a4,a5,a6,a7,a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=this,a2=B.O.bz(a4.a2()),a3=a1.y
if(a3==null){a3=a1.w
a3.toString
a3=a1.y=A.lI(a1.x*a3)}a3.a=0
s=A.i([0,0,0,0],t.t)
r=new Uint32Array(1)
q=J.U(B.l.gu(r),0,null)
if(a7==null)a7=a1.c.w
if(a8==null)a8=a1.c.cx
p=a5+a7-1
o=a6+a8-1
a3=a1.c
n=a3.w
if(p>n)p=n-1
n=a3.x
if(o>n)o=n-1
a1.a=p-a5+1
a1.b=o-a6+1
a3=a3.c
m=a3.length
for(n=q.length,l=a2.length,k=a6,j=0;k<=o;++k)for(i=0;i<m;++i){if(!(i<a3.length))return A.a(a3,i)
h=a3[i]
g=h.r
g===$&&A.c()
if(B.a.E(a6,g)!==0)continue
g=h.f
g===$&&A.c()
f=B.a.T(a5,g)
e=B.a.T(p,g)
g=f*g<a5?0:1
d=e-f+g
if(0>=1)return A.a(r,0)
r[0]=0
g=h.c
g===$&&A.c()
switch(g.a){case 0:B.b.h(s,0,j)
B.b.h(s,1,s[0]+d)
B.b.h(s,2,s[1]+d)
j=s[2]+d
for(c=0;c<d;++c){g=s[0]
B.b.h(s,0,g+1)
if(!(g>=0&&g<l))return A.a(a2,g)
g=a2[g]
b=s[1]
B.b.h(s,1,b+1)
if(!(b>=0&&b<l))return A.a(a2,b)
b=a2[b]
a=s[2]
B.b.h(s,2,a+1)
if(!(a>=0&&a<l))return A.a(a2,a)
a=a2[a]
r[0]=r[0]+((g<<24|b<<16|a<<8)>>>0)
for(a0=0;a0<4;++a0){g=a1.y
g.toString
if(!(a0<n))return A.a(q,a0)
g.af(q[a0])}}break
case 1:B.b.h(s,0,j)
B.b.h(s,1,s[0]+d)
j=s[1]+d
for(c=0;c<d;++c){g=s[0]
B.b.h(s,0,g+1)
if(!(g>=0&&g<l))return A.a(a2,g)
g=a2[g]
b=s[1]
B.b.h(s,1,b+1)
if(!(b>=0&&b<l))return A.a(a2,b)
b=a2[b]
r[0]=r[0]+((g<<8|b)>>>0)
for(a0=0;a0<2;++a0){g=a1.y
g.toString
if(!(a0<n))return A.a(q,a0)
g.af(q[a0])}}break
case 2:B.b.h(s,0,j)
B.b.h(s,1,s[0]+d)
B.b.h(s,2,s[1]+d)
j=s[2]+d
for(c=0;c<d;++c){g=s[0]
B.b.h(s,0,g+1)
if(!(g>=0&&g<l))return A.a(a2,g)
g=a2[g]
b=s[1]
B.b.h(s,1,b+1)
if(!(b>=0&&b<l))return A.a(a2,b)
b=a2[b]
a=s[2]
B.b.h(s,2,a+1)
if(!(a>=0&&a<l))return A.a(a2,a)
a=a2[a]
r[0]=r[0]+((g<<24|b<<16|a<<8)>>>0)
for(a0=0;a0<4;++a0){g=a1.y
g.toString
if(!(a0<n))return A.a(q,a0)
g.af(q[a0])}}break}}a3=a1.y
return J.U(B.d.gu(a3.c),0,a3.a)},
cI(a,b,c){return this.bv(a,b,c,null,null)}}
A.iO.prototype={
d5(){return 1},
bv(a0,a1,a2,a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=this,b=a0.c,a=A.lI((b-a0.d)*2)
if(a3==null)a3=c.c.w
if(a4==null)a4=c.c.cx
s=a1+a3-1
r=a2+a4-1
q=c.c
p=q.w
if(s>p)s=p-1
q=q.x
if(r>q)r=q-1
c.a=s-a1+1
c.b=r-a2+1
while(q=a0.d,q<b){p=a0.a
a0.d=q+1
q=J.e(p,q)
p=$.aS()
p.$flags&2&&A.b(p)
p[0]=q
q=$.b3()
if(0>=q.length)return A.a(q,0)
o=q[0]
if(o<0){n=-o
for(;m=n-1,n>0;n=m)a.af(J.e(a0.a,a0.d++))}else for(n=o;m=n-1,n>=0;n=m)a.af(J.e(a0.a,a0.d++))}l=J.U(B.d.gu(a.c),0,a.a)
k=l.length
for(b=l.$flags|0,j=1;j<k;++j){q=l[j-1]
p=l[j]
b&2&&A.b(l)
l[j]=q+p-128}b=c.r
if(b==null||b.length!==k)b=c.r=new Uint8Array(k)
q=B.a.F(k+1,2)
for(i=0,h=0;;q=d,i=f){if(h<k){g=h+1
f=i+1
if(!(i<k))return A.a(l,i)
p=l[i]
b.$flags&2&&A.b(b)
e=b.length
if(!(h<e))return A.a(b,h)
b[h]=p}else break
if(g<k){h=g+1
d=q+1
if(!(q<k))return A.a(l,q)
q=l[q]
if(!(g<e))return A.a(b,g)
b[g]=q}else break}return b},
cI(a,b,c){return this.bv(a,b,c,null,null)},
D(a){return A.y(this.w)}}
A.fB.prototype={
d5(){return this.x},
bv(a,b,c,d,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=B.O.bz(a.a2())
if(d==null)d=f.c.w
if(a0==null)a0=f.c.cx
s=b+d-1
r=c+a0-1
q=f.c
p=q.w
if(s>p)s=p-1
q=q.x
if(r>q)r=q-1
f.a=s-b+1
f.b=r-c+1
o=e.length
for(q=e.$flags|0,n=1;n<o;++n){p=e[n-1]
m=e[n]
q&2&&A.b(e)
e[n]=p+m-128}q=f.y
if(q==null||q.length!==o)q=f.y=new Uint8Array(o)
p=B.a.F(o+1,2)
for(l=0,k=0;;p=g,l=i){if(k<o){j=k+1
i=l+1
if(!(l<o))return A.a(e,l)
m=e[l]
q.$flags&2&&A.b(q)
h=q.length
if(!(k<h))return A.a(q,k)
q[k]=m}else break
if(j<o){k=j+1
g=p+1
if(!(p<o))return A.a(e,p)
p=e[p]
if(!(j<h))return A.a(q,j)
q[j]=p}else break}return q},
cI(a,b,c){return this.bv(a,b,c,null,null)},
D(a){return A.y(this.w)}}
A.kN.prototype={
ap(a){var s=this.a
if(s==null)return null
s=s.c
if(!(a<s.length))return A.a(s,a)
return s[a].b},
b6(a,b){var s=new A.iv(A.i([],t.lv))
s.iA(a)
this.a=s
return this.ap(0)}}
A.fn.prototype={
lP(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this
if(d===0&&e.c!=null){s=e.c
s.toString
return s}for(s=e.b,r=e.d,q=-1,p=-1,o=0;o<s;++o){n=r.b2(o)
m=r.b1(o)
l=r.b0(o)
k=r.ba(o)
if(n===a&&m===b&&l===c&&k===d)return o
j=a-n
i=b-m
h=c-l
g=d-k
f=j*j+i*i+h*h+g*g
if(p===-1){p=o
q=f}else if(f<q){p=o
q=f}}return p},
f1(){var s,r,q,p,o,n,m,l=this
if(l.c==null)return l.d
s=l.d
r=s.a
q=new A.bG(new Uint8Array(r*4),r,4)
for(p=0;p<r;++p){o=s.b2(p)
n=s.b1(p)
m=s.b0(p)
q.dl(p,o,n,m,p===l.c?0:255)}return q}}
A.fo.prototype={
iC(a){var s,r,q,p,o,n,m=this
m.a=a.p()
m.b=a.p()
m.c=a.p()
m.d=a.p()
s=a.K()
m.e=(s&64)!==0
if((s&128)!==0){m.f=A.pP(B.a.N(1,(s&7)+1))
for(r=0;q=m.f,r<q.b;++r){p=J.e(a.a,a.d++)
o=J.e(a.a,a.d++)
n=J.e(a.a,a.d++)
q.d.bj(r,p,o,n)}}m.y=a.d-a.b}}
A.iP.prototype={}
A.fp.prototype={$iV:1}
A.kQ.prototype={
b3(a){var s,r,q,p,o,n,m,l,k,j,i=this
i.f=A.B(a,!1,null,0)
i.a=new A.fp(A.i([],t.lM))
if(!i.fL())return null
try{while(p=i.f,o=p.d,o<p.c){n=p.a
p.d=o+1
s=J.e(n,o)
switch(s){case 44:r=i.hd()
if(r==null){p=i.a
return p}p=r
p.r=i.e
p.w=i.c
if(i.b!==0){if(r.f==null&&i.a.e!=null){p=i.a.e
o=p.a
n=p.b
m=p.c
p=p.d
r.f=new A.fn(o,n,m,new A.bG(new Uint8Array(A.A(p.c)),p.a,p.b))}if(r.f!=null)r.f.c=i.d}B.b.t(i.a.r,r)
break
case 33:p=i.f
q=J.e(p.a,p.d++)
if(J.aT(q,255)){p=i.f
if(p.am(J.e(p.a,p.d++))==="NETSCAPE2.0"){l=J.e(p.a,p.d++)
k=J.e(p.a,p.d++)
if(l===3&&k===1)i.r=p.p()}else i.dM()}else if(J.aT(q,249)){p=i.f
p.toString
i.kT(p)}else i.dM()
break
case 59:p=i.a
return p
default:break}}}catch(j){}return i.a},
kT(a){var s,r,q,p=this
a.K()
s=a.K()
p.e=a.p()
p.d=a.K()
a.K()
p.c=B.a.k(s,2)&7
p.b=s&1
r=a.dn(1,0)
if(J.e(r.a,r.d)===44){++a.d
q=p.hd()
if(q==null)return
q.r=p.e
q.w=p.c
r=p.b!==0
q.x=r?p.d:-1
if(r){r=q.f
if(r==null&&p.a.e!=null){r=p.a.e
r.toString
r=q.f=A.tI(r)}if(r!=null)r.c=p.d}B.b.t(p.a.r,q)}},
ap(a){var s,r,q,p=this,o=p.f
if(o==null||p.a==null)return null
s=p.a.r
r=s.length
if(a>=r)return null
q=s[a]
s=q.y
s===$&&A.c()
o.d=s
return p.jE(q)},
b6(a7,a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5=this,a6=null
if(a5.b3(a7)==null)return a6
s=a5.a.r.length
if(s===1)return a5.ap(0)
for(s=t.p,r=a6,q=r,p=0;o=a5.a.r,p<o.length;++p){a8=o[p]
n=a5.ap(p)
if(n==null)return a6
n.y=a8.r*10
if(q==null||r==null){n.r=a5.r
r=n
q=r
continue}o=n.a
m=o==null
l=m?a6:o.a
if(l==null)l=0
k=r.a
j=k==null
i=j?a6:k.a
h=!1
if(l===(i==null?0:i)){o=m?a6:o.b
if(o==null)o=0
m=j?a6:k.b
if(o===(m==null?0:m)){o=a8.a
o===$&&A.c()
if(o===0){o=a8.b
o===$&&A.c()
o=o===0&&a8.w===2}else o=h}else o=h}else o=h
if(o){q.bJ(n)
r=n
continue}g=a8.f
if(!(g!=null)){o=a5.a.e
o.toString
g=o}o=j?a6:k.a
if(o==null)o=0
m=j?a6:k.b
if(m==null)m=0
f=A.a8(a6,a6,B.f,0,B.i,m,a6,0,1,g.f1(),B.f,o,!1)
o=a8.w
if(o===2){o=f.a
e=o==null?a6:J.ak(o.gu(o))
if(e==null){o=f.a
o=o==null?a6:o.gu(o)
if(o==null)o=B.d.gu(new Uint8Array(0))
e=J.ak(o)}o=a8.x
m=e.length-1
if(o!==-1)B.d.a_(e,0,m,o)
else{o=a5.a.c.a
if(!B.d.gR(o)){if(0>=o.length)return A.a(o,0)
o=o[0]}else o=0
B.d.a_(e,0,m,o)}}else if(o!==3)if(a8.f!=null){o=r.a
d=o==null?a6:o.gU()
c=A.C(s,s)
for(o=d.a,b=0;b<o;++b)c.h(0,b,g.lP(d.b2(b),d.b1(b),d.b0(b),d.ba(b)))
o=f.a
a=o==null?a6:J.ak(o.gu(o))
if(a==null){o=f.a
o=o==null?a6:o.gu(o)
if(o==null)o=B.d.gu(new Uint8Array(0))
a=J.ak(o)}o=r.a
a0=o==null?a6:J.ak(o.gu(o))
if(a0==null){o=r.a
o=o==null?a6:o.gu(o)
if(o==null)o=B.d.gu(new Uint8Array(0))
a0=J.ak(o)}for(a1=a.length,o=a0.length,m=a.$flags|0,a2=0;a2<a1;++a2){if(!(a2<o))return A.a(a0,a2)
a3=c.i(0,a0[a2])
if(a3!=null&&a3!==-1){m&2&&A.b(a)
a[a2]=a3}}}f.y=n.y
for(o=n.a,o=o.gG(o);o.C();){a4=o.gJ()
if(a4.gv()!==0){m=a4.gb8()
l=a8.a
l===$&&A.c()
k=a4.gb_()
j=a8.b
j===$&&A.c()
f.e6(m+l,k+j,a4)}}q.bJ(f)
r=f}return q},
hd(){var s,r=this.f
if(r.d>=r.c)return null
s=new A.iP()
s.iC(r);++this.f.d
this.dM()
return s},
jE(a){var s,r,q,p,o,n,m,l,k,j,i=this,h=null
if(i.w==null){i.w=new Uint8Array(256)
i.x=new Uint8Array(4095)
i.y=new Uint8Array(4096)
i.z=new Uint32Array(4096)}s=i.Q=i.f.K()
r=B.a.L(1,s)
i.dy=r;++r
i.dx=r
i.db=r+1;++s
i.cy=s
i.cx=B.a.L(1,s)
i.ay=0
i.CW=4098
i.at=i.ax=0
s=i.w
s.toString
s.$flags&2&&A.b(s)
s[0]=0
s=i.z
s.toString
B.l.a_(s,0,4096,4098)
s=a.c
s===$&&A.c()
r=a.d
r===$&&A.c()
q=a.a
q===$&&A.c()
p=i.a
if(q+s<=p.a){q=a.b
q===$&&A.c()
q=q+r>p.b}else q=!0
if(q)return h
o=a.f
if(!(o!=null)){q=p.e
q.toString
o=q}i.as=s*r
n=A.a8(h,h,B.f,0,B.i,r,h,0,1,o.f1(),B.f,s,!1)
m=new Uint8Array(s)
s=a.e
s===$&&A.c()
if(s){s=a.b
s===$&&A.c()
for(r=s+r,l=0,k=0;l<4;++l)for(j=s+B.fw[l];j<r;j+=B.iu[l],++k){if(!i.fM(m))return n
i.hj(n,j,o,m)}}else for(j=0;j<r;++j){if(!i.fM(m))return n
i.hj(n,j,o,m)}return n},
hj(a,b,c,d){var s,r,q,p=d.length
for(s=0;s<p;++s){r=d[s]
q=a.a
if(q!=null)q.a5(s,b,r,0,0)}},
fL(){var s,r,q,p,o,n=this,m=n.f.am(6)
if(m!=="GIF87a"&&m!=="GIF89a")return!1
s=n.a
s.toString
s.a=n.f.p()
s=n.a
s.toString
s.b=n.f.p()
r=n.f.K()
s=n.a
s.toString
s.c=new A.c0(new Uint8Array(A.A(A.i([n.f.K()],t.t))));++n.f.d
if((r&128)!==0){s=n.a
s.toString
s.e=A.pP(B.a.N(1,(r&7)+1))
for(q=0;q<n.a.e.b;++q){s=n.f
p=J.e(s.a,s.d++)
s=n.f
o=J.e(s.a,s.d++)
s=n.f
r=J.e(s.a,s.d++)
n.a.e.d.bj(q,p,o,r)}}n.a.toString
return!0},
fM(a){var s=this,r=s.as
r.toString
s.as=r-a.length
if(!s.jT(a))return!1
if(s.as===0)s.dM()
return!0},
dM(){var s,r,q,p=this.f
if(p.d>=p.c)return!0
s=p.K()
for(;;){if(s!==0){p=this.f
p=p.d<p.c}else p=!1
if(!p)break
p=this.f
r=p.d+=s
if(r>=p.c)return!0
q=p.a
p.d=r+1
s=J.e(q,r)}return!0},
jT(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=g.ay
if(f>4095)return!1
s=a.length
r=0
if(f!==0){q=a.$flags|0
for(;;){if(!(f!==0&&r<s))break
p=r+1
o=g.x
o===$&&A.c()
f=g.ay=f-1
if(!(f>=0))return A.a(o,f)
o=o[f]
q&2&&A.b(a)
if(!(r<s))return A.a(a,r)
a[r]=o
r=p}}for(f=a.$flags|0;r<s;){n=g.ch=g.jS()
if(n==null)return!1
q=g.dx
if(n===q)return!1
o=g.dy
if(n===o){for(o=g.z,m=0;m<=4095;++m){o.toString
o.$flags&2&&A.b(o)
o[m]=4098}g.db=q+1
q=g.Q+1
g.cy=q
g.cx=B.a.L(1,q)
g.CW=4098}else{if(n<o){p=r+1
f&2&&A.b(a)
if(!(r>=0))return A.a(a,r)
a[r]=n
r=p}else{q=g.z
q.toString
if(n>>>0!==n||n>=4096)return A.a(q,n)
if(q[n]===4098){l=g.db-2
if(n===l){n=g.CW
k=g.y
k===$&&A.c()
j=g.x
j===$&&A.c()
i=g.ay++
o=g.eu(q,n,o)
j.$flags&2&&A.b(j)
if(!(i>=0&&i<4095))return A.a(j,i)
j[i]=o
k.$flags&2&&A.b(k)
if(!(l>=0&&l<4096))return A.a(k,l)
k[l]=o}else return!1}m=0
for(;;){h=m+1
if(!(m<=4095&&n>g.dy&&n<=4095))break
q=g.x
q===$&&A.c()
o=g.ay++
l=g.y
l===$&&A.c()
if(!(n>=0&&n<4096))return A.a(l,n)
l=l[n]
q.$flags&2&&A.b(q)
if(!(o>=0&&o<4095))return A.a(q,o)
q[o]=l
n=g.z[n]
m=h}if(h>=4095||n>4095)return!1
q=g.x
q===$&&A.c()
o=g.ay
l=g.ay=o+1
q.$flags&2&&A.b(q)
if(!(o>=0&&o<4095))return A.a(q,o)
q[o]=n
o=l
for(;;){if(!(o!==0&&r<s))break
p=r+1
o=g.ay=o-1
if(!(o>=0&&o<4095))return A.a(q,o)
l=q[o]
f&2&&A.b(a)
if(!(r>=0&&r<s))return A.a(a,r)
a[r]=l
r=p}}q=g.CW
if(q!==4098){o=g.z
o.toString
l=g.db-2
if(!(l>=0&&l<4096))return A.a(o,l)
l=o[l]===4098
o=l}else o=!1
if(o){o=g.z
o.toString
l=g.db-2
o.$flags&2&&A.b(o)
if(!(l>=0&&l<4096))return A.a(o,l)
o[l]=q
k=g.ch
j=g.y
i=g.dy
if(k===l){j===$&&A.c()
q=g.eu(o,q,i)
j.$flags&2&&A.b(j)
j[l]=q}else{j===$&&A.c()
k.toString
q=g.eu(o,k,i)
j.$flags&2&&A.b(j)
j[l]=q}}q=g.ch
q.toString
g.CW=q}}return!0},
jS(){var s,r,q,p,o=this
if(o.cy>12)return null
while(s=o.ax,r=o.cy,s<r){s=o.j5()
s.toString
r=o.at
q=o.ax
o.at=(r|B.a.L(s,q))>>>0
o.ax=q+8}q=o.at
if(!(r>=0&&r<13))return A.a(B.c7,r)
p=B.c7[r]
o.at=B.a.Z(q,r)
o.ax=s-r
s=o.db
if(s<4097){++s
o.db=s
s=s>o.cx&&r<12}else s=!1
if(s){o.cx=o.cx<<1>>>0
o.cy=r+1}return q&p},
eu(a,b,c){var s,r,q=0
for(;;){if(b>c){s=q+1
r=q<=4095
q=s}else r=!1
if(!r)break
if(b>4095)return 4098
a.toString
if(!(b>=0))return A.a(a,b)
b=a[b]}return b},
j5(){var s,r,q=this,p=q.w,o=p[0],n=p.$flags|0
if(o===0){o=q.f.K()
n&2&&A.b(p)
p[0]=o
p=q.w
o=p[0]
if(o===0)return null
B.d.ao(p,1,1+o,q.f.ai(o).a2())
p=q.w
s=p[1]
p.$flags&2&&A.b(p)
p[1]=2
p[0]=p[0]-1}else{r=p[1]
n&2&&A.b(p)
p[1]=r+1
if(!(r<256))return A.a(p,r)
s=p[r]
p[0]=o-1}return s}}
A.e8.prototype={
a4(){return"IcoType."+this.b}}
A.iD.prototype={$iV:1}
A.iE.prototype={}
A.iC.prototype={
ga8(){return B.a.F(A.bZ.prototype.ga8.call(this),2)},
gd1(){return!(this.d===40&&this.f===32)&&A.bZ.prototype.gd1.call(this)}}
A.lb.prototype={
b6(a,b){var s,r,q,p=this,o=A.B(a,!1,null,0)
p.a=o
s=p.b=A.pS(o)
if(s==null)return null
o=s.e.length
if(o===1)return p.ap(0)
for(r=null,q=0;q<p.b.e.length;++q){b=p.ap(q)
if(b==null)continue
if(r==null){b.w=B.i
r=b}else r.bJ(b)}return r},
ap(b0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8=null,a9=this.a
if(a9!=null){s=this.b
s=s==null||b0>=s.d}else s=!0
if(s)return a8
s=this.b.e
if(!(b0<s.length))return A.a(s,b0)
r=s[b0]
s=a9.a
a9=a9.b+r.e
q=r.d
p=J.o9(s,a9,a9+q)
o=new A.jq(A.q3())
t.D.a(p)
if(o.bA(p))return o.be(p)
n=A.lI(14)
n.ib(19778)
n.c8(q)
n.c8(0)
n.c8(0)
a9=A.B(p,!1,a8,0)
s=A.pC(A.B(J.U(B.d.gu(n.c),0,n.a),!1,a8,0))
q=a9.d
m=a9.m()
l=a9.m()
k=$.W()
k.$flags&2&&A.b(k)
k[0]=l
l=$.ao()
if(0>=l.length)return A.a(l,0)
j=l[0]
k[0]=a9.m()
l=l[0]
i=a9.p()
h=a9.p()
g=a9.m()
if(g>=14)A.D(A.r("Unsupported BMP compression type: "+g))
if(!(g<14))return A.a(B.aE,g)
g=B.aE[g]
a9.m()
k[0]=a9.m()
k[0]=a9.m()
k=a9.m()
a9.m()
f=new A.iC(s,j,l,m,i,h,g,k,q)
f.fe(a9,s)
if(m!==40&&i!==1)return a8
e=k===0&&h<=8?40+4*B.a.N(1,h):40+4*k
s.b=e
n.a-=4
n.c8(e)
d=A.B(p,!1,a8,0)
c=new A.kH(!0)
c.a=d
c.b=f
b=c.ap(0)
if(h>=32)return b
a=32-B.a.E(j,32)
a0=B.a.F(a===32?j:j+a,8)
for(a9=l<0,s=l===0,l=1/l<0,a1=0;a1<B.a.F(A.bZ.prototype.ga8.call(f),2);++a1){if(!(s?l:a9))a2=a1
else{q=b.a
q=q==null?a8:q.b
a2=(q==null?0:q)-1-a1}a3=d.az(a0)
d.d=d.d+(a3.c-a3.d)
q=b.a
a4=q==null?a8:q.ag(0,a2,a8)
if(a4==null)a4=new A.ap()
for(a5=0;a5<j;){a6=J.e(a3.a,a3.d++)
a7=7
for(;;){if(!(a7>-1&&a5<j))break
if((a6&B.a.L(1,a7))>>>0!==0)a4.sv(0)
a4.C();++a5;--a7}}}return b}}
A.ic.prototype={}
A.cp.prototype={}
A.da.prototype={}
A.fu.prototype={}
A.nL.prototype={
$5(a,b,c,d,e){return this.a.a5(this.b-a,b,c,d,e)},
$S:3}
A.nM.prototype={
$5(a,b,c,d,e){return this.a.a5(this.b-a,this.c-b,c,d,e)},
$S:3}
A.nN.prototype={
$5(a,b,c,d,e){return this.a.a5(a,this.b-b,c,d,e)},
$S:3}
A.nO.prototype={
$5(a,b,c,d,e){return this.a.a5(b,a,c,d,e)},
$S:3}
A.nP.prototype={
$5(a,b,c,d,e){return this.a.a5(this.b-b,a,c,d,e)},
$S:3}
A.nQ.prototype={
$5(a,b,c,d,e){return this.a.a5(this.b-b,this.c-a,c,d,e)},
$S:3}
A.nR.prototype={
$5(a,b,c,d,e){return this.a.a5(b,this.b-a,c,d,e)},
$S:3}
A.ll.prototype={}
A.cs.prototype={}
A.lm.prototype={
mq(a){var s,r,q,p,o,n=this,m=A.B(t.L.a(a),!0,null,0)
n.a=m
s=m.dn(2,0)
if(J.e(s.a,s.d)!==255||J.e(s.a,s.d+1)!==216)return!1
if(n.cc()!==216)return!1
r=n.cc()
q=!1
p=!1
for(;;){if(r!==217){m=n.a
m=m.d<m.c}else m=!1
if(!m)break
o=n.a.p()
if(o<2)break
m=n.a
m.d=m.d+(o-2)
switch(r){case 192:case 193:case 194:q=!0
break
case 218:p=!0
break}r=n.cc()}return q&&p},
ar(a){var s,r,q,p,o,n,m,l,k,j,i,h=this
h.a=A.B(t.L.a(a),!0,null,0)
h.kM()
if(h.y.length!==1)throw A.d(A.r("Only single frame JPEGs supported"))
s=h.d
for(r=s.z,q=s.y,p=h.as,o=0;o<r.length;++o){n=q.i(0,r[o])
m=n.a
l=s.f
k=n.b
j=s.r
i=h.j7(s,n)
if(m===l)m=0
else m=m===1&&l===4?2:1
if(k===j)l=0
else l=k===1&&j===4?2:1
B.b.t(p,new A.ic(i,m,l))}},
kM(){var s,r,q,p,o,n=this
if(n.cc()!==216)throw A.d(A.r("Start Of Image marker not found."))
s=n.cc()
for(;;){if(s!==217){r=n.a
r===$&&A.c()
r=r.d<r.c}else r=!1
if(!r)break
A:{if(s>=208&&s<=215||s===1){s=n.cc()
break A}r=n.a
r===$&&A.c()
q=r.p()
if(q<2)A.D(A.r("Invalid Block"))
r=n.a
p=r.az(q-2)
r.d=r.d+(p.c-p.d)
switch(s){case 224:case 225:case 226:case 227:case 228:case 229:case 230:case 231:case 232:case 233:case 234:case 235:case 236:case 237:case 238:case 239:case 254:n.kN(s,p)
break
case 219:n.kQ(p)
break
case 192:case 193:case 194:n.kS(s,p)
break
case 195:case 197:case 198:case 199:case 200:case 201:case 202:case 203:case 205:case 206:case 207:throw A.d(A.r("Unhandled frame type "+B.a.c1(s,16)))
case 196:n.kP(p)
break
case 221:n.e=p.p()
break
case 218:n.l4(p)
break
case 255:r=n.a
if(J.e(r.a,r.d)!==255)--n.a.d
break
default:r=n.a
o=!1
if(J.e(r.a,r.d+-3)===255){r=n.a
if(J.e(r.a,r.d+-2)>=192){r=n.a
r=J.e(r.a,r.d+-2)<=254}else r=o}else r=o
if(r){n.a.d-=3
break}if(s!==0)throw A.d(A.r("Unknown JPEG marker "+B.a.c1(s,16)))
break}s=n.cc()}}},
cc(){var s,r=this,q=r.a
q===$&&A.c()
if(q.d>=q.c)return 0
do{do{s=r.a.K()
if(s!==255){q=r.a
q=q.d<q.c}else q=!1}while(q)
q=r.a
if(q.d>=q.c)return s
do{s=r.a.K()
if(s===255){q=r.a
q=q.d<q.c}else q=!1}while(q)
if(s===0){q=r.a
q=q.d<q.c}else q=!1}while(q)
return s},
kX(a){var s
for(s=0;s<12;++s)if(J.e(a.a,a.d++)!==B.nt[s])return
this.r=new A.c3("ICC_PROFILE",B.ao,a.a2())},
kR(a){if(a.m()!==1165519206)return
if(a.p()!==0)return
this.w.ar(a)},
kN(a,b){var s,r,q,p,o,n=this,m=b
if(a===224){s=m
r=!1
if(J.e(s.a,s.d)===74){s=m
if(J.e(s.a,s.d+1)===70){s=m
if(J.e(s.a,s.d+2)===73){s=m
if(J.e(s.a,s.d+3)===70){s=m
s=J.e(s.a,s.d+4)===0}else s=r}else s=r}else s=r}else s=r
if(s){s=new A.ln()
r=m
J.e(r.a,r.d+5)
r=m
J.e(r.a,r.d+6)
r=m
J.e(r.a,r.d+7)
r=m
J.e(r.a,r.d+8)
r=m
J.e(r.a,r.d+9)
r=m
J.e(r.a,r.d+10)
r=m
J.e(r.a,r.d+11)
r=m
r=J.e(r.a,r.d+12)
s.f=r
q=m
q=J.e(q.a,q.d+13)
s.r=q
n.b=s
m.dn(14+3*r*q,14)}}else if(a===225)n.kR(m)
else if(a===226)n.kX(m)
else if(a===238){s=m
r=!1
if(J.e(s.a,s.d)===65){s=m
if(J.e(s.a,s.d+1)===100){s=m
if(J.e(s.a,s.d+2)===111){s=m
if(J.e(s.a,s.d+3)===98){s=m
if(J.e(s.a,s.d+4)===101){s=m
s=J.e(s.a,s.d+5)===0}else s=r}else s=r}else s=r}else s=r}else s=r
if(s){p=new A.ll()
s=m
J.e(s.a,s.d+6)
s=m
J.e(s.a,s.d+7)
s=m
J.e(s.a,s.d+8)
s=m
J.e(s.a,s.d+9)
s=m
J.e(s.a,s.d+10)
s=m
p.d=J.e(s.a,s.d+11)
n.c=p}}else if(a===254)try{m.mc()}catch(o){}},
kQ(a){var s,r,q,p,o,n,m,l,k
for(s=a.c,r=this.x;q=a.d,p=q<s,p;){p=a.a
a.d=q+1
o=J.e(p,q)
n=B.a.k(o,4)
o&=15
if(o>=4)throw A.d(A.r("Invalid number of quantization tables"))
if(r[o]==null)B.b.h(r,o,new Int16Array(64))
m=r[o]
for(q=n!==0,l=0;l<64;++l){k=q?a.p():J.e(a.a,a.d++)
m.toString
p=$.kl()
if(!(l<p.length))return A.a(p,l)
p=p[l]
m.$flags&2&&A.b(m)
if(!(p<64))return A.a(m,p)
m[p]=k}}if(p)throw A.d(A.r("Bad length for DQT block"))},
kS(a,b){var s,r,q,p,o,n,m,l,k,j,i=this
if(i.d!=null)throw A.d(A.r("Duplicate JPG frame data found."))
s=A.C(t.p,t.fg)
r=A.i([],t.t)
q=new A.j_(s,r)
q.b=a===194
q.c=b.K()
q.d=b.p()
q.e=b.p()
p=b.K()
for(o=i.x,n=0;n<p;++n){m=J.e(b.a,b.d++)
l=J.e(b.a,b.d++)
k=B.a.k(l,4)
j=J.e(b.a,b.d++)
B.b.t(r,m)
s.h(0,m,new A.cs(k&15,l&15,o,j))}q.m6()
i.d=q
B.b.t(i.y,q)},
kP(a){var s,r,q,p,o,n,m,l,k,j,i,h
for(s=a.c,r=this.Q,q=this.z;p=a.d,p<s;){o=a.a
a.d=p+1
n=J.e(o,p)
m=new Uint8Array(16)
for(l=0,k=0;k<16;++k){p=J.e(a.a,a.d++)
if(!(k<16))return A.a(m,k)
m[k]=p
l+=m[k]}j=a.az(l)
a.d=a.d+(j.c-j.d)
i=j.a2()
if((n&16)!==0){n-=16
h=q}else h=r
if(h.length<=n)B.b.sn(h,n+1)
B.b.h(h,n,this.kr(m,i))}},
l4(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=this,b=a.K()
if(b<1||b>4)throw A.d(A.r("Invalid SOS block"))
s=c.d
s.toString
r=A.i([],t.ns)
for(q=c.z,p=c.Q,o=s.y,n=t.hQ,m=0;m<b;++m){l=J.e(a.a,a.d++)
k=J.e(a.a,a.d++)
if(!o.W(l))throw A.d(A.r("Invalid Component in SOS block"))
j=o.i(0,l)
j.toString
i=B.a.k(k,4)&15
h=k&15
g=p.length
if(i<g){if(!(i<g))return A.a(p,i)
g=p[i]
g.toString
j.w=n.a(g)}g=q.length
if(h<g){if(!(h<g))return A.a(q,h)
g=q[h]
g.toString
j.x=n.a(g)}B.b.t(r,j)}f=a.K()
e=a.K()
d=a.K()
q=B.a.k(d,4)
p=c.a
p===$&&A.c()
q=new A.j0(p,s,r,c.e,f,e,q&15,d&15)
p=s.w
p===$&&A.c()
q.f=p
q.r=s.b
q.bW()},
kr(a,b){var s,r,q,p,o,n,m,l,k=A.i([],t.kv),j=16
for(;;){if(!(j>0&&a[j-1]===0))break;--j}s=t.er
B.b.t(k,new A.eP(A.S(2,null,!1,s)))
if(0>=k.length)return A.a(k,0)
r=k[0]
for(q=b.length,p=0,o=0;o<j;){for(n=0;n<a[o];++n){if(0>=k.length)return A.a(k,-1)
r=k.pop()
m=r.b
if(!(p>=0&&p<q))return A.a(b,p)
B.b.h(r.a,m,new A.fu(b[p]))
while(m=r.b,m>0){if(0>=k.length)return A.a(k,-1)
r=k.pop()}r.b=m+1
B.b.t(k,r)
for(;k.length<=o;r=l){m=A.S(2,null,!1,s)
l=new A.eP(m)
B.b.t(k,l)
B.b.h(r.a,r.b,new A.da(m))}++p}++o
if(o<j){m=A.S(2,null,!1,s)
l=new A.eP(m)
B.b.t(k,l)
B.b.h(r.a,r.b,new A.da(m))
r=l}}if(0>=k.length)return A.a(k,0)
return k[0].a},
j7(a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=a1.e
a===$&&A.c()
s=a1.f
s===$&&A.c()
r=a<<3>>>0
q=new Int32Array(64)
p=new Uint8Array(64)
o=s*8
n=A.S(o,null,!1,t.nh)
for(m=a1.c,l=a1.d,k=0,j=0;j<s;++j){i=j<<3>>>0
for(h=0;h<8;++h,k=g){g=k+1
B.b.h(n,k,new Uint8Array(r))}for(f=0;f<a;++f){if(!(l>=0&&l<4))return A.a(m,l)
e=m[l]
e.toString
d=a1.r
d===$&&A.c()
if(!(j<d.length))return A.a(d,j)
d=d[j]
if(!(f<d.length))return A.a(d,f)
A.yL(e,d[f],p,q)
c=f<<3>>>0
for(e=c+8,b=0;b<8;++b){d=i+b
if(!(d<o))return A.a(n,d)
d=n[d]
if(d!=null)B.d.a1(d,c,e,p,b<<3>>>0)}}}return n}}
A.eP.prototype={}
A.j_.prototype={
m6(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this
for(s=a.y,r=A.l(s).l("a3<1>"),q=new A.a3(s,s.r,s.e,r);q.C();){p=s.i(0,q.d)
a.f=Math.max(a.f,p.a)
a.r=Math.max(a.r,p.b)}q=a.e
q.toString
a.w=B.c.aU(q/8/a.f)
q=a.d
q.toString
a.x=B.c.aU(q/8/a.r)
for(r=new A.a3(s,s.r,s.e,r),q=t.dT,o=t.e,n=t.kn;r.C();){m=s.i(0,r.d)
m.toString
l=a.e
l.toString
k=m.a
j=B.c.aU(B.c.aU(l/8)*k/a.f)
l=a.d
l.toString
i=m.b
h=B.c.aU(B.c.aU(l/8)*i/a.r)
g=a.w*k
f=a.x*i
e=J.aN(f,n)
for(d=0;d<f;++d){c=J.aN(g,o)
for(b=0;b<g;++b)c[b]=new Int32Array(64)
e[d]=c}m.e=j
m.f=h
m.r=q.a(e)}}}
A.ln.prototype={}
A.j0.prototype={
bW(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=this,a=b.y,a0=a.length,a1=b.r
a1.toString
if(a1)if(b.Q===0)s=b.at===0?b.gjz():b.gjB()
else s=b.at===0?b.gjn():b.gjp()
else s=b.gju()
a1=a0===1
if(a1){if(0>=a0)return A.a(a,0)
r=a[0]
q=r.e
q===$&&A.c()
r=r.f
r===$&&A.c()
p=q*r}else{r=b.f
r===$&&A.c()
q=b.b.x
q===$&&A.c()
p=r*q}r=b.z
if(r==null||r===0)b.z=p
for(r=b.a,q=t.mX,o=0;o<p;){for(n=0;n<a0;++n){if(!(n<a.length))return A.a(a,n)
a[n].y=0}b.CW=0
if(a1){if(0>=a.length)return A.a(a,0)
m=a[0]
l=0
for(;;){k=b.z
k.toString
if(!(l<k))break
q.a(s)
k=m.e
k===$&&A.c()
j=B.a.T(o,k)
i=B.a.E(o,k)
k=m.r
k===$&&A.c()
if(!(j>=0&&j<k.length))return A.a(k,j)
k=k[j]
if(!(i>=0&&i<k.length))return A.a(k,i)
s.$2(m,k[i]);++o;++l}}else{l=0
for(;;){k=b.z
k.toString
if(!(l<k))break
for(n=0;n<a0;++n){if(!(n<a.length))return A.a(a,n)
m=a[n]
h=m.a
g=m.b
for(f=0;f<g;++f)for(e=0;e<h;++e)b.jG(m,s,o,f,e)}++o;++l}}b.ch=0
if(o>=p)break
d=J.e(r.a,r.d)
c=J.e(r.a,r.d+1)
if(d===255)if(c>=208&&c<=215)r.d+=2
else break}},
ce(){var s,r=this,q=r.ch
if(q>0){--q
r.ch=q
return B.a.aP(r.ay,q)&1}q=r.a
if(q.d>=q.c)return null
s=q.K()
r.ay=s
if(s===255)if(q.K()!==0)return null
r.ch=7
return B.a.k(r.ay,7)&1},
cQ(a){var s,r,q=new A.da(t.hQ.a(a))
while(s=this.ce(),s!=null){if(q instanceof A.da){r=q.a
if(s>>>0!==s||s>=2)return A.a(r,s)
q=r[s]}if(q instanceof A.fu)return q.a}return null},
eD(a){var s,r
for(s=0;a>0;){r=this.ce()
if(r==null)return null
s=(s<<1|r)>>>0;--a}return s},
cS(a){var s
if(a==null)return 0
if(a===1)return this.ce()===1?1:-1
s=this.eD(a)
if(s==null)return 0
if(s>=B.a.L(1,a-1))return s
return s+B.a.N(-1,a)+1},
jv(a,b){var s,r,q,p,o,n,m,l,k=this
t.L.a(b)
s=a.w
s===$&&A.c()
r=k.cQ(s)
q=r===0?0:k.cS(r)
s=a.y
s===$&&A.c()
s+=q
a.y=s
b.$flags&2&&A.b(b)
b[0]=s
for(p=1;p<64;){s=a.x
s===$&&A.c()
o=k.cQ(s)
if(o==null)break
n=o&15
m=o>>>4
if(n===0){if(m<15)break
p+=16
continue}p+=m
n=k.cS(n)
s=$.kl()
if(!(p>=0&&p<s.length))return A.a(s,p)
l=s[p]
b.$flags&2&&A.b(b)
if(!(l<64))return A.a(b,l)
b[l]=n;++p}},
jA(a,b){var s,r,q
t.L.a(b)
s=a.w
s===$&&A.c()
r=this.cQ(s)
q=r===0?0:B.a.N(this.cS(r),this.ax)
s=a.y
s===$&&A.c()
s+=q
a.y=s
b.$flags&2&&A.b(b)
b[0]=s},
jC(a,b){var s,r
t.L.a(b)
s=b[0]
r=this.ce()
r.toString
r=B.a.N(r,this.ax)
b.$flags&2&&A.b(b)
b[0]=(s|r)>>>0},
jo(a,b){var s,r,q,p,o,n,m,l,k=this
t.L.a(b)
s=k.CW
if(s>0){k.CW=s-1
return}r=k.Q
q=k.as
for(s=k.ax;r<=q;){p=a.x
p===$&&A.c()
p=k.cQ(p)
p.toString
o=p&15
n=p>>>4
if(o===0){if(n<15){s=k.eD(n)
s.toString
k.CW=s+B.a.N(1,n)-1
break}r+=16
continue}r+=n
p=$.kl()
if(!(r>=0&&r<p.length))return A.a(p,r)
m=p[r]
p=k.cS(o)
l=B.a.N(1,s)
b.$flags&2&&A.b(b)
if(!(m<64))return A.a(b,m)
b[m]=p*l;++r}},
jq(a,b){var s,r,q,p,o,n,m,l,k,j=this
t.L.a(b)
s=j.Q
r=j.as
A:for(q=j.ax,p=0;s<=r;){o=$.kl()
if(!(s>=0&&s<o.length))return A.a(o,s)
n=o[s]
o=j.cx
switch(o){case 0:o=a.x
o===$&&A.c()
m=j.cQ(o)
if(m==null)throw A.d(A.r("Invalid progressive encoding"))
l=m&15
p=m>>>4
if(l===0)if(p<15){o=j.eD(p)
o.toString
j.CW=o+B.a.N(1,p)
j.cx=4}else{j.cx=1
p=16}else{if(l!==1)throw A.d(A.r("invalid ACn encoding"))
j.cy=j.cS(l)
j.cx=p!==0?2:3}continue A
case 1:case 2:if(!(n<64))return A.a(b,n)
k=b[n]
if(k!==0){o=j.ce()
o.toString
o=B.a.N(o,q)
b.$flags&2&&A.b(b)
if(!(n<64))return A.a(b,n)
b[n]=k+o}else{--p
if(p===0)j.cx=o===2?3:0}break
case 3:if(!(n<64))return A.a(b,n)
o=b[n]
if(o!==0){k=j.ce()
k.toString
k=B.a.N(k,q)
b.$flags&2&&A.b(b)
if(!(n<64))return A.a(b,n)
b[n]=o+k}else{o=j.cy
o===$&&A.c()
o=B.a.N(o,q)
b.$flags&2&&A.b(b)
if(!(n<64))return A.a(b,n)
b[n]=o
j.cx=0}break
case 4:if(!(n<64))return A.a(b,n)
o=b[n]
if(o!==0){k=j.ce()
k.toString
k=B.a.N(k,q)
b.$flags&2&&A.b(b)
if(!(n<64))return A.a(b,n)
b[n]=o+k}break}++s}if(j.cx===4)if(--j.CW===0)j.cx=0},
jG(a,b,c,d,e){var s,r,q,p,o
t.mX.a(b)
s=this.f
s===$&&A.c()
r=B.a.T(c,s)*a.b+d
q=B.a.E(c,s)*a.a+e
s=a.r
s===$&&A.c()
p=s.length
if(r>=p)return
if(!(r>=0))return A.a(s,r)
s=s[r]
o=s.length
if(q>=o)return
if(!(q>=0))return A.a(s,q)
b.$2(a,s[q])}}
A.iZ.prototype={
bA(a){var s=a.length,r=!0
if(s>=2){if(0>=s)return A.a(a,0)
if(a[0]===255){if(1>=s)return A.a(a,1)
s=a[1]!==216}else s=r}else s=r
if(s)return!1
return A.q7().mq(a)},
b6(a,b){var s=A.q7()
s.ar(a)
if(s.y.length!==1)throw A.d(A.r("only single frame JPEGs supported"))
return A.ya(s)},
be(a){return this.b6(a,null)}}
A.ew.prototype={
a4(){return"PngDisposeMode."+this.b}}
A.ha.prototype={
a4(){return"PngBlendMode."+this.b}}
A.hb.prototype={}
A.iQ.prototype={}
A.cA.prototype={
a4(){return"PngFilterType."+this.b}}
A.jr.prototype={
sU(a){this.w=t.gy.a(a)},
smn(a){this.x=t.T.a(a)},
$iV:1}
A.iR.prototype={}
A.jq.prototype={
bA(a){var s,r=A.B(a,!0,null,0).ai(8)
for(s=0;s<8;++s)if(J.e(r.a,r.d+s)!==B.cD[s])return!1
return!0},
b3(b7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=this,b5=null,b6=A.B(b7,!0,b5,0)
b4.d=b6
s=b6.ai(8)
for(r=0;r<8;++r)if(J.e(s.a,s.d+r)!==B.cD[r])return b5
for(b6=b4.a,q=b6.cy,p=t.t,o=b6.db,n=t.L,m=b6.ax;;){l=b4.d
k=l.d-l.b
j=l.m()
i=b4.d.am(4)
switch(i){case"tEXt":l=b4.d
h=l.az(j)
l.d=l.d+(h.c-h.d)
g=h.a2()
f=g.length
for(r=0;r<f;++r)if(g[r]===0){l=r+1
m.h(0,B.bt.be(new Uint8Array(g.subarray(0,A.bj(0,r,f)))),B.bt.be(new Uint8Array(g.subarray(l,A.bj(l,b5,f)))))
break}b4.d.d+=4
break
case"pHYs":l=b4.d
h=l.az(j)
l.d=l.d+(h.c-h.d)
e=A.u(h,b5,0)
e.m()
e.m()
J.e(e.a,e.d++)
b4.d.d+=4
break
case"IHDR":l=b4.d
h=l.az(j)
l.d=l.d+(h.c-h.d)
d=A.u(h,b5,0)
c=d.a2()
b6.a=d.m()
b6.b=d.m()
b6.c=J.e(d.a,d.d++)
b6.d=J.e(d.a,d.d++)
J.e(d.a,d.d++)
b6.f=J.e(d.a,d.d++)
b6.r=J.e(d.a,d.d++)
l=b6.d
if(!(l===0||l===2||l===3||l===4||l===6))return b5
if(b6.f!==0)return b5
switch(l){case 0:if(!B.b.a7(A.i([1,2,4,8,16],p),b6.c))return b5
break
case 2:if(!B.b.a7(A.i([8,16],p),b6.c))return b5
break
case 3:if(!B.b.a7(A.i([1,2,4,8],p),b6.c))return b5
break
case 4:if(!B.b.a7(A.i([8,16],p),b6.c))return b5
break
case 6:if(!B.b.a7(A.i([8,16],p),b6.c))return b5
break}if(b4.d.m()!==A.cM(n.a(c),A.cM(new A.bC(i),0)))throw A.d(A.r("Invalid "+i+" checksum"))
break
case"PLTE":l=b4.d
h=l.az(j)
l.d=l.d+(h.c-h.d)
b6.sU(h.a2())
if(b4.d.m()!==A.cM(n.a(n.a(b6.w)),A.cM(new A.bC(i),0)))throw A.d(A.r("Invalid "+i+" checksum"))
break
case"tRNS":l=b4.d
h=l.az(j)
l.d=l.d+(h.c-h.d)
b6.smn(h.a2())
b=b4.d.m()
l=b6.x
l.toString
if(b!==A.cM(n.a(l),A.cM(new A.bC(i),0)))throw A.d(A.r("Invalid "+i+" checksum"))
break
case"IEND":b4.d.d+=4
break
case"gAMA":if(j!==4)throw A.d(A.r("Invalid gAMA chunk"))
b4.d.m()
b4.d.d+=4
break
case"IDAT":B.b.t(o,k)
l=b4.d
l.d=(l.d+=j)+4
break
case"acTL":b6.CW=b4.d.m()
b4.d.m()
b4.d.d+=4
break
case"fcTL":b4.d.m()
a=b4.d.m()
a0=b4.d.m()
a1=b4.d.m()
a2=b4.d.m()
a3=b4.d.p()
a4=b4.d.p()
l=b4.d
a5=J.e(l.a,l.d++)
l=b4.d
a6=J.e(l.a,l.d++)
if(!(a5>=0&&a5<3))return A.a(B.bZ,a5)
l=B.bZ[a5]
if(!(a6>=0&&a6<2))return A.a(B.cl,a6)
a7=B.cl[a6]
B.b.t(q,new A.iQ(A.i([],p),a,a0,a1,a2,a3,a4,l,a7))
b4.d.d+=4
break
case"fdAT":b4.d.m()
B.b.t(B.b.gd3(q).y,k)
l=b4.d
l.d=(l.d+=j-4)+4
break
case"bKGD":l=b6.d
if(l===3){l=b4.d
a8=J.e(l.a,l.d++);--j
a9=a8*3
l=b6.w
a7=l.length
if(!(a9>=0&&a9<a7))return A.a(l,a9)
b0=l[a9]
b1=a9+1
if(!(b1<a7))return A.a(l,b1)
b2=l[b1]
b1=a9+2
if(!(b1<a7))return A.a(l,b1)
b3=l[b1]
l=b6.x
if(l!=null){l=B.d.a7(l,a8)?0:255
a7=new Uint8Array(4)
a7[0]=b0
a7[1]=b2
a7[2]=b3
a7[3]=l
b6.z=new A.cT(a7)}else{l=new Uint8Array(3)
l[0]=b0
l[1]=b2
l[2]=b3
b6.z=new A.ib(l)}}else if(l===0||l===4){b4.d.p()
j-=2}else if(l===2||l===6){l=b4.d
l.p()
l.p()
l.p()
j-=24}if(j>0)b4.d.d+=j
b4.d.d+=4
break
case"iCCP":b6.Q=b4.d.da()
l=b4.d
J.e(l.a,l.d++)
l=b6.Q
a7=b4.d
h=a7.az(j-(l.length+2))
a7.d=a7.d+(h.c-h.d)
b6.at=h.a2()
b4.d.d+=4
break
case"cICP":l=b4.d
a7=l.d
if(j===4){b1=l.a
l.d=a7+1
J.e(b1,a7)
a7=b4.d
J.e(a7.a,a7.d++)
a7=b4.d
J.e(a7.a,a7.d++)
a7=b4.d
J.e(a7.a,a7.d++)}else l.d=a7+j
b4.d.d+=4
break
default:l=b4.d
l.d=(l.d+=j)+4
break}if(i==="IEND")break
l=b4.d
if(l.d>=l.c)return b5}return b6},
ap(c3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=this,b6=null,b7=null,b8=b5.a,b9=b8.a,c0=b8.b,c1=b8.cy,c2=c1.length
if(c2===0||c3===0){r=A.i([],t.a)
c1=b8.db
q=c1.length
for(c2=t.L,p=0,o=0;o<q;++o){n=b5.d
n===$&&A.c()
if(!(o<c1.length))return A.a(c1,o)
n.d=c1[o]
m=n.m()
l=b5.d.am(4)
n=b5.d
k=n.az(m)
n.d=n.d+(k.c-k.d)
j=k.a2()
p+=j.length
B.b.t(r,j)
if(b5.d.m()!==A.cM(c2.a(j),A.cM(new A.bC(l),0)))throw A.d(A.r("Invalid "+l+" checksum"))}b7=new Uint8Array(p)
for(c1=r.length,i=0,h=0;h<r.length;r.length===c1||(0,A.I)(r),++h){j=r[h]
J.pA(b7,i,j)
i+=j.length}}else{if(c3>=c2)throw A.d(A.r("Invalid Frame Number: "+c3))
if(!(c3<c2))return A.a(c1,c3)
g=c1[c3]
b9=g.b
c0=g.c
r=A.i([],t.a)
for(c1=g.y,p=0,o=0;o<c1.length;++o){c2=b5.d
c2===$&&A.c()
c2.d=c1[o]
m=c2.m()
c2=b5.d
c2.am(4)
c2.d+=4
c2=b5.d
k=c2.az(m-4)
c2.d=c2.d+(k.c-k.d)
j=k.a2()
p+=j.length
B.b.t(r,j)}b7=new Uint8Array(p)
for(c1=r.length,i=0,h=0;h<r.length;r.length===c1||(0,A.I)(r),++h){j=r[h]
J.pA(b7,i,j)
i+=j.length}}c1=b8.d
f=1
if(!(c1===3))if(!(c1===0)){if(c1===4)c1=2
else c1=c1===6?4:3
f=c1}s=null
try{s=B.O.bz(b7)}catch(e){return b6}d=A.B(s,!0,b6,0)
b5.c=b5.b=0
c=b6
if(b8.d===3){c1=b8.w
if(c1!=null){c2=c1.length
b=c2/3|0
a=b8.x
n=a!=null
a0=n?a.length:0
a1=n?4:3
c=new A.bG(new Uint8Array(b*a1),b,a1)
for(n=a1===4,o=0,a2=0;o<b;++o,a2+=3){if(n&&o<a0){if(!(o<a.length))return A.a(a,o)
a3=a[o]}else a3=255
if(!(a2<c2))return A.a(c1,a2)
a4=c1[a2]
a5=a2+1
if(!(a5<c2))return A.a(c1,a5)
a5=c1[a5]
a6=a2+2
if(!(a6<c2))return A.a(c1,a6)
c.dl(o,a4,a5,c1[a6],a3)}}}if(b8.d===0&&b8.x!=null&&c==null&&b8.c<=8){a=b8.x
a7=a.length
c1=b8.c
b=B.a.L(1,c1)
c2=b*4
n=new Uint8Array(c2)
c=new A.bG(n,b,4)
if(c1===1)a8=255
else if(c1===2)a8=85
else{c1=c1===4?17:1
a8=c1}for(o=0;o<b;++o){a9=o*a8
c.dl(o,a9,a9,a9,255)}for(o=0;o<a7;o+=2){c1=a[o]
a4=o+1
if(!(a4<a7))return A.a(a,a4)
b0=(c1&255)<<8|a[a4]&255
if(b0<b){c1=b0*4+3
if(!(c1<c2))return A.a(n,c1)
n[c1]=0}}}c1=b8.c
if(c1===1)b1=B.y
else if(c1===2)b1=B.B
else{if(c1===4)c2=B.C
else c2=c1===16?B.o:B.f
b1=c2}c2=b8.d
if(c2===0&&b8.x!=null&&c1>8)f=4
b2=A.a8(b6,b6,b1,0,B.i,c0,b6,0,c2===2&&b8.x!=null?4:f,c,B.f,b9,!1)
b3=b8.a
b4=b8.b
b8.a=b9
b8.b=c0
b5.e=0
if(b8.r!==0){c1=c0+7>>>3
b5.cd(d,b2,0,0,8,8,b9+7>>>3,c1)
c2=b9+3
b5.cd(d,b2,4,0,8,8,c2>>>3,c1)
c1=c0+3
b5.cd(d,b2,0,4,4,8,c2>>>2,c1>>>3)
c2=b9+1
b5.cd(d,b2,2,0,4,4,c2>>>2,c1>>>2)
c1=c0+1
b5.cd(d,b2,0,2,2,4,c2>>>1,c1>>>2)
b5.cd(d,b2,1,0,2,2,b9>>>1,c1>>>1)
b5.cd(d,b2,0,1,1,2,b9,c0>>>1)}else b5.kG(d,b2)
b8.a=b3
b8.b=b4
c1=b8.at
if(c1!=null)b2.c=new A.c3(b8.Q,B.fc,c1)
b8=b8.ax
if(b8.a!==0)b2.lk(b8)
return b2},
b6(a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=this,a=null
if(b.b3(t.D.a(a0))==null)return a
s=b.a
r=s.cy
q=r.length
if(q===0){s=b.ap(0)
s.toString
return s}for(q=t.Q,p=a,o=p,n=0;n<s.CW;++n){if(!(n<r.length))return A.a(r,n)
a1=r[n]
m=b.ap(n)
if(m==null)continue
if(o==null||p==null){o=m.hy(m.gck())
l=a1.f
o.y=B.c.j((l===0||a1.r===0?0:l/a1.r)*1000)
p=o
continue}l=n-1
if(!(l>=0&&l<r.length))return A.a(r,l)
k=r[l]
j=m.a
i=j==null
h=i?a:j.a
if(h==null)h=0
g=p.a
f=g==null
e=f?a:g.a
if(h===(e==null?0:e)){j=i?a:j.b
if(j==null)j=0
i=f?a:g.b
j=j===(i==null?0:i)&&a1.d===0&&a1.e===0&&a1.x===B.cW}else j=!1
if(j){l=a1.f
m.y=B.c.j((l===0||a1.r===0?0:l/a1.r)*1000)
o.bJ(m)
p=m
continue}d=o.x
if(d===$)d=o.x=A.i([],q)
if(!(l<d.length))return A.a(d,l)
p=A.iF(d[l],!1,!1)
c=k.w
if(c===B.cY){l=k.d
j=k.e
i=s.z
if(i==null){i=new Uint8Array(4)
h=new A.cT(i)
i[0]=0
i[1]=0
i[2]=0
i[3]=0
i=h}A.rv(p,!1,i,l,l+k.b-1,j,j+k.c-1)}else if(c===B.cZ&&n>1){l=n-2
d=o.x
if(d===$)d=o.x=A.i([],q)
if(!(l>=0&&l<d.length))return A.a(d,l)
j=k.d
i=k.e
h=k.b
g=k.c
p=A.pc(p,d[l],B.aL,g,h,j,i,g,h,j,i)}l=a1.f
p.y=B.c.j((l===0||a1.r===0?0:l/a1.r)*1000)
l=a1.x===B.cX?B.aL:B.aj
p=A.pc(p,m,l,a,a,a1.d,a1.e,a,a,a,a)
o.bJ(p)}return o},
be(a){return this.b6(a,null)},
cd(a4,a5,a6,a7,a8,a9,b0,b1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=this,a2=a1.a,a3=a2.d
if(a3===4)s=2
else if(a3===2)s=3
else{a3=a3===6?4:1
s=a3}r=s*a2.c
q=B.a.k(r+7,3)
p=B.a.k(r*b0+7,3)
o=A.i([null,null],t.e5)
n=A.i([0,0,0,0],t.t)
for(a2=a8>1,m=a8-a6,l=a7,k=0,j=0;k<b1;++k,l+=a9,++a1.e){a3=J.e(a4.a,a4.d++)
if(!(a3>=0&&a3<5))return A.a(B.aC,a3)
i=B.aC[a3]
h=a4.az(p)
a4.d=a4.d+(h.c-h.d)
B.b.h(o,j,h.a2())
if(!(j>=0&&j<2))return A.a(o,j)
g=o[j]
j=1-j
f=o[j]
g.toString
a1.hh(i,q,g,f)
a1.c=a1.b=0
a3=g.length
e=new A.ay(g,0,Math.min(a3,a3),0,!0)
for(a3=m<=1,d=a6,c=0;c<b0;++c,d+=a8){a1.h6(e,n)
b=a5.a
b=b==null?null:b.ag(d,l,null)
a1.eF(b==null?new A.ap():b,n)
if(!a3||a2)for(a=0;a<a8;++a)for(b=l+a,a0=0;a0<m;++a0)a1.eF(a5.ii(d+a0,b),n)}}},
kG(a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=this,a=b.a,a0=a.d
if(a0===4)s=2
else if(a0===2)s=3
else{a0=a0===6?4:1
s=a0}r=s*a.c
q=a.a
p=a.b
o=B.a.k(q*r+7,3)
n=B.a.k(r+7,3)
m=A.S(o,0,!1,t.p)
l=A.i([m,m],t.S)
k=A.i([0,0,0,0],t.t)
a=a2.a
j=a.gG(a)
j.C()
for(i=0,h=0;i<p;++i,h=e){a=J.e(a1.a,a1.d++)
if(!(a>=0&&a<5))return A.a(B.aC,a)
g=B.aC[a]
f=a1.az(o)
a1.d=a1.d+(f.c-f.d)
B.b.h(l,h,f.a2())
if(!(h>=0&&h<2))return A.a(l,h)
e=1-h
b.hh(g,n,l[h],l[e])
b.c=b.b=0
a=l[h]
a0=a.length
d=new A.ay(a,0,Math.min(a0,a0),0,!0)
for(c=0;c<q;++c){b.h6(d,k)
b.eF(j.gJ(),k)
j.C()}}},
hh(a,b,c,d){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e
t.L.a(c)
t.T.a(d)
s=c.length
switch(a.a){case 0:break
case 1:for(r=J.aM(c),q=b;q<s;++q){p=c.length
if(!(q<p))return A.a(c,q)
o=c[q]
n=q-b
if(!(n>=0&&n<p))return A.a(c,n)
r.h(c,q,o+c[n]&255)}break
case 2:for(r=J.aM(c),p=d!=null,q=0;q<s;++q){if(p){if(!(q<d.length))return A.a(d,q)
m=d[q]}else m=0
if(!(q<c.length))return A.a(c,q)
r.h(c,q,c[q]+m&255)}break
case 3:for(r=J.aM(c),p=d!=null,q=0;q<s;++q){if(q<b)l=0
else{o=q-b
if(!(o>=0&&o<c.length))return A.a(c,o)
l=c[o]}if(p){if(!(q<d.length))return A.a(d,q)
m=d[q]}else m=0
if(!(q<c.length))return A.a(c,q)
r.h(c,q,c[q]+B.a.k(l+m,1)&255)}break
case 4:for(r=J.aM(c),p=d==null,o=!p,q=0;q<s;++q){n=q<b
if(n)l=0
else{k=q-b
if(!(k>=0&&k<c.length))return A.a(c,k)
l=c[k]}if(o){if(!(q<d.length))return A.a(d,q)
m=d[q]}else m=0
if(n||p)j=0
else{n=q-b
if(!(n>=0&&n<d.length))return A.a(d,n)
j=d[n]}i=l+m-j
h=Math.abs(i-l)
g=Math.abs(i-m)
f=Math.abs(i-j)
if(h<=g&&h<=f)e=l
else e=g<=f?m:j
if(!(q<c.length))return A.a(c,q)
r.h(c,q,c[q]+e&255)}break}},
by(a,b){var s,r,q,p,o,n=this
if(b===0)return 0
if(b===8)return a.K()
if(b===16)return a.p()
for(s=a.c;r=n.c,r<b;){r=a.d
if(r>=s)throw A.d(A.r("Invalid PNG data."))
q=a.a
a.d=r+1
p=J.e(q,r)
r=n.c
n.b=B.a.L(p,r)
n.c=r+8}if(b===1)o=1
else if(b===2)o=3
else{if(b===4)s=15
else s=0
o=s}s=r-b
r=B.a.X(n.b,s)
n.c=s
return r&o},
h6(a,b){var s,r,q=this
t.L.a(b)
s=q.a
r=s.d
switch(r){case 0:B.b.h(b,0,q.by(a,s.c))
return
case 2:B.b.h(b,0,q.by(a,s.c))
B.b.h(b,1,q.by(a,s.c))
B.b.h(b,2,q.by(a,s.c))
return
case 3:B.b.h(b,0,q.by(a,s.c))
return
case 4:B.b.h(b,0,q.by(a,s.c))
B.b.h(b,1,q.by(a,s.c))
return
case 6:B.b.h(b,0,q.by(a,s.c))
B.b.h(b,1,q.by(a,s.c))
B.b.h(b,2,q.by(a,s.c))
B.b.h(b,3,q.by(a,s.c))
return}throw A.d(A.r("Invalid color type: "+r+"."))},
eF(a,b){var s,r,q,p,o,n,m,l,k,j
t.L.a(b)
s=this.a
r=s.d
switch(r){case 0:r=s.x
if(r!=null&&s.c>8){s=r.length
if(0>=s)return A.a(r,0)
q=r[0]
if(1>=s)return A.a(r,1)
r=r[1]
p=b[0]
a.an(p,p,p,p!==((q&255)<<24|r&255)>>>0?a.gH():0)
return}a.aC(b[0],0,0)
return
case 2:o=b[0]
p=b[1]
n=b[2]
s=s.x
if(s!=null){r=s.length
if(0>=r)return A.a(s,0)
q=s[0]
if(1>=r)return A.a(s,1)
m=s[1]
if(2>=r)return A.a(s,2)
l=s[2]
if(3>=r)return A.a(s,3)
k=s[3]
if(4>=r)return A.a(s,4)
j=s[4]
if(5>=r)return A.a(s,5)
s=s[5]
if(o!==((q&255)<<8|m&255)||p!==((l&255)<<8|k&255)||n!==((j&255)<<8|s&255)){a.an(o,p,n,a.gH())
return}}a.aC(o,p,n)
return
case 3:a.sY(b[0])
return
case 4:a.aC(b[0],b[1],0)
return
case 6:a.an(b[0],b[1],b[2],b[3])
return}throw A.d(A.r("Invalid color type: "+r+"."))}}
A.cB.prototype={
a4(){return"PnmFormat."+this.b}}
A.cC.prototype={}
A.lM.prototype={
bA(a){var s
this.b=A.B(a,!1,null,0)
s=this.dF()
if(s==="P1"||s==="P2"||s==="P5"||s==="P3"||s==="P6")return!0
return!1},
b6(a,b){if(this.b3(a)==null)return null
return this.ap(0)},
b3(a){var s,r,q=this
q.b=A.B(a,!1,null,0)
s=q.dF()
if(s==="P1"){r=q.a=new A.cC(B.ae)
r.e=B.d_}else if(s==="P2"){r=q.a=new A.cC(B.ae)
r.e=B.d0}else if(s==="P5"){r=q.a=new A.cC(B.ae)
r.e=B.be}else if(s==="P3"){r=q.a=new A.cC(B.ae)
r.e=B.d1}else if(s==="P6"){r=q.a=new A.cC(B.ae)
r.e=B.bf}else return q.b=null
r.a=q.cR()
r=q.a
r.toString
r.b=q.cR()
r=q.a
if(r.a===0||r.b===0)return q.a=q.b=null
return r},
ap(a){var s,r,q,p,o,n=this,m=null,l=n.a
if(l==null)return m
s=l.e
if(s===B.d_){s=l.a
r=A.a8(m,m,B.y,0,B.i,l.b,m,0,1,m,B.f,s,!1)
for(l=r.a,l=l.gG(l);l.C();){q=l.gJ()
if(n.dF()==="1")q.aC(1,1,1)
else q.aC(0,0,0)}return r}else if(s===B.d0||s===B.be){p=n.cR()
if(p===0)return m
l=n.a
s=l.a
l=l.b
r=A.a8(m,m,n.hK(p),0,B.i,l,m,0,1,m,B.f,s,!1)
for(l=r.a,l=l.gG(l);l.C();){q=l.gJ()
o=n.dL(n.a.e,p)
q.aC(o,o,o)}return r}else if(s===B.d1||s===B.bf){p=n.cR()
if(p===0)return m
l=n.a
s=l.a
l=l.b
r=A.a8(m,m,n.hK(p),0,B.i,l,m,0,3,m,B.f,s,!1)
for(l=r.a,l=l.gG(l);l.C();)l.gJ().aC(n.dL(n.a.e,p),n.dL(n.a.e,p),n.dL(n.a.e,p))
return r}return m},
hK(a){if(a>255)return B.o
if(a>15)return B.f
if(a>3)return B.C
if(a>1)return B.B
return B.y},
dL(a,b){if(a===B.be||a===B.bf)return this.b.K()
return this.cR()},
cR(){var s,r,q=this.dF()
if(J.bn(q)===0)return 0
try{s=A.yk(q)
return s}catch(r){return 0}},
dF(){var s,r,q,p,o=this.b
if(o==null)return""
s=this.c
if(s.length!==0)return B.b.hZ(s,0)
r=B.n.i4(o.mb())
if(r.length===0)return""
while(B.n.f9(r,"#"))r=B.n.i4(this.b.hY(70))
o=t.cF
q=A.v(new A.hx(A.i(r.split(" "),t.s),t.dB.a(new A.lN()),o),o.l("f.E"))
for(o=q.length,p=0;p<o;++p)if(B.n.f9(q[p],"#")){B.b.sn(q,p)
break}B.b.eI(s,q)
if(s.length===0)return""
return B.b.hZ(s,0)}}
A.lN.prototype={
$1(a){return A.aQ(a)!==""},
$S:44}
A.jt.prototype={
slR(a){t.T.a(a)},
sir(a){t.T.a(a)},
smd(a){t.T.a(a)},
sme(a){t.T.a(a)}}
A.ju.prototype={
sbV(a){t.T.a(a)},
sbZ(a){t.T.a(a)}}
A.bT.prototype={}
A.jx.prototype={
sbV(a){t.T.a(a)},
sbZ(a){t.T.a(a)}}
A.jy.prototype={
sbV(a){t.T.a(a)},
sbZ(a){t.T.a(a)}}
A.jB.prototype={
sbV(a){t.T.a(a)},
sbZ(a){t.T.a(a)}}
A.jC.prototype={
sbV(a){t.T.a(a)},
sbZ(a){t.T.a(a)}}
A.hd.prototype={}
A.jA.prototype={}
A.lP.prototype={
iP(a){var s,r,q,p,o=this
a.p()
a.p()
a.p()
a.p()
s=B.a.F(a.c-a.d,8)
if(s>0){o.e=new Uint16Array(s)
o.f=new Uint16Array(s)
o.r=new Uint16Array(s)
o.w=new Uint16Array(s)
for(r=0;r<s;++r){q=o.e
p=a.p()
q.$flags&2&&A.b(q)
if(!(r<q.length))return A.a(q,r)
q[r]=p
p=o.f
q=a.p()
p.$flags&2&&A.b(p)
if(!(r<p.length))return A.a(p,r)
p[r]=q
q=o.r
p=a.p()
q.$flags&2&&A.b(q)
if(!(r<q.length))return A.a(q,r)
q[r]=p
p=o.w
q=a.p()
p.$flags&2&&A.b(p)
if(!(r<p.length))return A.a(p,r)
p[r]=q}}}}
A.dE.prototype={
hX(a,b,c,d,e,f,g){if(a.c-a.d<2)return
if(e==null)e=a.p()
switch(e){case 0:d.toString
this.l3(a,b,c,d)
break
case 1:if(f==null)f=this.l0(a,c)
d.toString
this.l2(a,b,c,d,f,g)
break
default:throw A.d(A.r("Unsupported compression: "+e))}},
ma(a,b,c,d){return this.hX(a,b,c,d,null,null,0)},
l0(a,b){var s,r,q=new Uint16Array(b)
for(s=0;s<b;++s){r=a.p()
if(!(s<b))return A.a(q,s)
q[s]=r}return q},
l3(a,b,c,d){var s,r=b*c
if(d===16)r*=2
if(r>a.c-a.d){s=new Uint8Array(r)
this.c=s
B.d.a_(s,0,r,255)
return}this.c=a.ai(r).a2()},
l2(a,b,c,d,e,f){var s,r,q,p,o,n,m,l=b*c
if(d===16)l*=2
s=new Uint8Array(l)
this.c=s
r=f*c
q=e.length
if(r>=q){B.d.a_(s,0,l,255)
return}for(p=0,o=0;o<c;++o,r=n){n=r+1
if(!(r>=0&&r<q))return A.a(e,r)
m=a.az(e[r])
a.d=a.d+(m.c-m.d)
s=this.c
s.toString
this.jL(m,s,p)
p+=b}},
jL(a,b,c){var s,r,q,p,o,n,m,l
for(s=a.c,r=b.length;q=a.d,q<s;){p=a.a
a.d=q+1
q=J.e(p,q)
p=$.aS()
p.$flags&2&&A.b(p)
p[0]=q
q=$.b3()
if(0>=q.length)return A.a(q,0)
o=q[0]
if(o<0){o=1-o
q=a.d
if(q>=s)break
p=a.a
a.d=q+1
n=J.e(p,q)
if(c+o>r)o=r-c
for(q=b.$flags|0,m=0;m<o;++m,c=l){l=c+1
q&2&&A.b(b)
if(!(c>=0&&c<r))return A.a(b,c)
b[c]=n}}else{++o
if(c+o>r)o=r-c
o=Math.min(o,s-a.d)
for(m=0;m<o;++m,c=l){l=c+1
q=J.e(a.a,a.d++)
b.$flags&2&&A.b(b)
if(!(c>=0&&c<r))return A.a(b,c)
b[c]=q}}}}}
A.bJ.prototype={
a4(){return"PsdColorMode."+this.b}}
A.jv.prototype={
iQ(a){var s,r,q=this
q.as=A.B(a,!0,null,0)
q.kJ()
if(q.c!==943870035)return
s=q.as.m()
q.as.ai(s)
s=q.as.m()
q.at=q.as.ai(s)
s=q.as.m()
q.ax=q.as.ai(s)
r=q.as
q.ay=r.ai(r.c-r.d)},
bW(){var s,r=this
if(r.c===943870035){s=r.as
s===$&&A.c()
s=s==null}else s=!0
if(s)return!1
r.kZ()
r.l_()
r.l1()
r.ay=r.ax=r.at=r.as=null
return!0},
hE(){if(!this.bW())return null
return this.mh()},
mh(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=this,a1=null,a2=a0.y
if(a2!=null)return a2
a2=a0.a
a2=A.a8(a1,a1,B.f,0,B.i,a0.b,a1,0,4,a1,B.f,a2,!1)
a0.y=a2
a2.cD(0)
for(a2=a0.w,s=0;s<a2.length;++s){r=a2[s]
q=r.y
q===$&&A.c()
if((q&2)!==0)continue
q=r.w
q===$&&A.c()
p=q/255
o=r.r
n=r.cx
q=r.a
q.toString
m=q
l=0
for(;;){q=r.f
q===$&&A.c()
if(!(l<q))break
q=r.a
q.toString
k=q+l
j=r.b
q=m>=0
i=0
for(;;){h=r.e
h===$&&A.c()
if(!(i<h))break
h=n.a
g=h==null?a1:h.ag(i,l,a1)
if(g==null)g=new A.ap()
f=B.c.j(g.gq())
e=B.c.j(g.gB())
d=B.c.j(g.gA())
c=B.c.j(g.gv())
j.toString
if(j>=0&&j<a0.a&&q&&m<a0.b){h=r.b
h.toString
b=a0.y.a
a=b==null?a1:b.ag(h+i,k,a1)
if(a==null)a=new A.ap()
a0.j4(B.c.j(a.gq()),B.c.j(a.gB()),B.c.j(a.gA()),B.c.j(a.gv()),f,e,d,c,o,p,a)}++i;++j}++l;++m}}a2=a0.y
a2.toString
return a2},
j4(a,b,c,d,e,f,g,h,i,j,k){var s,r,q,p,o,n=h/255*j
switch(i){case 1885434739:s=d
r=c
q=b
p=a
break
case 1852797549:s=h
r=g
q=f
p=e
break
case 1684632435:s=h
r=g
q=f
p=e
break
case 1684107883:p=Math.min(a,e)
q=Math.min(b,f)
r=Math.min(c,g)
s=h
break
case 1836411936:p=B.a.k(a*e,8)
q=B.a.k(b*f,8)
r=B.a.k(c*g,8)
s=h
break
case 1768188278:p=A.lR(a,e)
q=A.lR(b,f)
r=A.lR(c,g)
s=h
break
case 1818391150:p=A.lT(a,e)
q=A.lT(b,f)
r=A.lT(c,g)
s=h
break
case 1684751212:s=h
r=g
q=f
p=e
break
case 1818850405:p=Math.max(a,e)
q=Math.max(b,f)
r=Math.max(c,g)
s=h
break
case 1935897198:p=A.oI(a,e)
q=A.oI(b,f)
r=A.oI(c,g)
s=h
break
case 1684633120:p=A.lS(a,e)
q=A.lS(b,f)
r=A.lS(c,g)
s=h
break
case 1818518631:p=e+a>255?255:a+e
q=f+b>255?255:b+f
r=g+c>255?255:c+g
s=h
break
case 1818706796:s=h
r=g
q=f
p=e
break
case 1870030194:p=A.oG(a,e,d,h)
q=A.oG(b,f,d,h)
r=A.oG(c,g,d,h)
s=h
break
case 1934387572:p=A.oJ(a,e)
q=A.oJ(b,f)
r=A.oJ(c,g)
s=h
break
case 1749838196:p=A.oE(a,e)
q=A.oE(b,f)
r=A.oE(c,g)
s=h
break
case 1984719220:p=A.oK(a,e)
q=A.oK(b,f)
r=A.oK(c,g)
s=h
break
case 1816947060:p=A.oF(a,e)
q=A.oF(b,f)
r=A.oF(c,g)
s=h
break
case 1884055924:p=A.oH(a,e)
q=A.oH(b,f)
r=A.oH(c,g)
s=h
break
case 1749903736:p=e<255-a?0:255
q=f<255-b?0:255
r=g<255-c?0:255
s=h
break
case 1684629094:p=Math.abs(e-a)
q=Math.abs(f-b)
r=Math.abs(g-c)
s=h
break
case 1936553316:p=A.oD(a,e)
q=A.oD(b,f)
r=A.oD(c,g)
s=h
break
case 1718842722:s=h
r=g
q=f
p=e
break
case 1717856630:s=h
r=g
q=f
p=e
break
case 1752524064:s=h
r=g
q=f
p=e
break
case 1935766560:s=h
r=g
q=f
p=e
break
case 1668246642:s=h
r=g
q=f
p=e
break
case 1819634976:s=h
r=g
q=f
p=e
break
default:s=h
r=g
q=f
p=e}o=1-n
k.sq(B.c.j(a*o+p*n))
k.sB(B.c.j(b*o+q*n))
k.sA(B.c.j(c*o+r*n))
k.sv(B.c.j(d*o+s*n))},
kJ(){var s,r,q=this,p=q.as
p===$&&A.c()
q.c=p.m()
p=q.as.p()
q.d=p
if(p!==1){q.c=0
return}s=q.as.ai(6)
for(r=0;r<6;++r)if(J.e(s.a,s.d+r)!==0){q.c=0
return}q.e=q.as.p()
q.b=q.as.m()
q.a=q.as.m()
q.f=q.as.p()
p=q.as.p()
if(!(p<8))return A.a(B.cO,p)
q.r=B.cO[p]},
kZ(){var s,r,q,p,o,n=this,m=n.at
m.d=m.b
for(m=n.z;s=n.at,s.d<s.c;){r=s.m()
q=n.at.p()
s=n.at
p=J.e(s.a,s.d++)
n.at.am(p)
if((p&1)===0)++n.at.d
p=n.at.m()
s=n.at
o=s.az(p)
s.d=s.d+(o.c-o.d)
if((p&1)===1)++n.at.d
if(r===943868237)m.h(0,q,new A.jw(q))}},
l_(){var s,r,q,p,o,n,m,l,k,j,i=this,h=i.ax
h.d=h.b
s=h.m()
if((s&1)!==0)++s
r=i.ax.ai(s)
h=i.w
B.b.cD(h)
if(s>0){q=r.p()
p=$.aR()
p.$flags&2&&A.b(p)
p[0]=q
q=$.b2()
if(0>=q.length)return A.a(q,0)
o=q[0]
if(o<0)o=-o
for(q=t.N,p=t.mi,n=t.k9,m=t.na,l=0;l<o;++l){k=new A.jz(A.C(q,p),A.i([],n),A.i([],m))
k.iR(r)
B.b.t(h,k)}}for(l=0;l<h.length;++l)h[l].m7(r,i)
s=i.ax.m()
j=i.ax.ai(s)
if(s>0){j.p()
j.p()
j.p()
j.p()
j.p()
j.p()
j.K()}},
l1(){var s,r,q,p,o,n,m=this,l=m.ay
l.d=l.b
s=l.p()
if(s===1){l=m.b
r=m.e
r===$&&A.c()
q=l*r
p=new Uint16Array(q)
for(o=0;o<q;++o)p[o]=m.ay.p()}else p=null
m.x=t.cf.a(A.i([],t.mS))
o=0
for(;;){l=m.e
l===$&&A.c()
if(!(o<l))break
l=m.x
r=m.ay
r.toString
n=o===3?-1:o
n=new A.dE(n)
n.hX(r,m.a,m.b,m.f,s,p,o)
B.b.t(l,n);++o}m.y=A.qr(m.r,m.f,m.a,m.b,m.x)},
$iV:1}
A.jw.prototype={}
A.jz.prototype={
iR(a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=this,a2=a4.m(),a3=$.W()
a3.$flags&2&&A.b(a3)
a3[0]=a2
a2=$.ao()
if(0>=a2.length)return A.a(a2,0)
a1.a=a2[0]
a3[0]=a4.m()
a1.b=a2[0]
a3[0]=a4.m()
a1.c=a2[0]
a3[0]=a4.m()
a2=a2[0]
a1.d=a2
a3=a1.b
a3.toString
a1.e=a2-a3
a3=a1.c
a2=a1.a
a2.toString
a1.f=a3-a2
a1.as=t.cf.a(A.i([],t.mS))
s=a4.p()
for(r=0;r<s;++r){a2=a4.p()
a3=$.aR()
a3.$flags&2&&A.b(a3)
a3[0]=a2
a2=$.b2()
if(0>=a2.length)return A.a(a2,0)
q=a2[0]
a4.m()
B.b.t(a1.as,new A.dE(q))}p=a4.m()
if(p!==943868237)throw A.d(A.r("Invalid PSD layer signature: "+B.a.c1(p,16)))
a1.r=a4.m()
a1.w=a4.K()
a4.K()
a1.y=a4.K()
if(a4.K()!==0)throw A.d(A.r("Invalid PSD layer data"))
o=a4.m()
n=a4.ai(o)
if(o>0){o=n.m()
if(o>0){m=n.ai(o)
a2=m.d
m.m()
m.m()
m.m()
m.m()
m.K()
m.K()
if(m.c-a2===20)m.d+=2
else{m.K()
m.K()
m.m()
m.m()
m.m()
m.m()}}o=n.m()
if(o>0)new A.lP().iP(n.ai(o))
o=n.K()
n.am(o)
l=4-B.a.E(o,4)-1
if(l>0)n.d+=l
for(a2=n.c,a3=a1.ay,k=a1.cy,j=t.t,i=t.dM;n.d<a2;){p=n.m()
if(p!==943868237)throw A.d(A.r("PSD invalid signature for layer additional data: "+B.a.c1(p,16)))
h=n.am(4)
o=n.m()
g=n.az(o)
f=n.d+(g.c-g.d)
n.d=f
if((o&1)===1)n.d=f+1
a3.h(0,h,A.uq(h,g))
if(h==="lrFX"){e=A.u(i.a(a3.i(0,"lrFX")).b,null,0)
e.p()
d=e.p()
for(c=0;c<d;++c){e.am(4)
b=e.am(4)
a=e.m()
if(b==="dsdw"){a0=new A.ju()
B.b.t(k,a0)
a0.a=e.m()
e.m()
e.m()
e.m()
e.m()
a0.sbV(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
e.am(8)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
a0.sbZ(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}else if(b==="isdw"){a0=new A.jy()
B.b.t(k,a0)
a0.a=e.m()
e.m()
e.m()
e.m()
e.m()
a0.sbV(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
e.am(8)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
a0.sbZ(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}else if(b==="oglw"){a0=new A.jB()
B.b.t(k,a0)
a0.a=e.m()
e.m()
e.m()
a0.sbV(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
e.am(8)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
if(a0.a===2)a0.sbZ(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}else if(b==="iglw"){a0=new A.jx()
B.b.t(k,a0)
a0.a=e.m()
e.m()
e.m()
a0.sbV(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
e.am(8)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
if(a0.a===2){J.e(e.a,e.d++)
a0.sbZ(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}}else if(b==="bevl"){a0=new A.jt()
B.b.t(k,a0)
a0.a=e.m()
e.m()
e.m()
e.m()
e.am(8)
e.am(8)
a0.slR(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
a0.sir(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
J.e(e.a,e.d++)
if(a0.a===2){a0.smd(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
a0.sme(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}}else if(b==="sofi"){a0=new A.jC()
B.b.t(k,a0)
a0.a=e.m()
e.am(4)
a0.sbV(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))
J.e(e.a,e.d++)
J.e(e.a,e.d++)
a0.sbZ(A.i([e.p(),e.p(),e.p(),e.p(),e.p()],j))}else e.d+=a}}}}},
m7(a,b){var s,r,q,p,o,n=this,m=0
for(;;){s=n.as
s===$&&A.c()
if(!(m<s.length))break
s=s[m]
r=n.e
r===$&&A.c()
q=n.f
q===$&&A.c()
s.ma(a,r,q,b.f);++m}r=b.r
q=b.f
p=n.e
p===$&&A.c()
o=n.f
o===$&&A.c()
n.cx=A.qr(r,q,p,o,s)}}
A.ex.prototype={}
A.lQ.prototype={
b6(a,b){var s,r,q,p=null,o=A.qq(a)
this.a=o
s=1
if(s===1){o=o.hE()
return o}for(r=p,q=0;q<s;++q){o=this.a
b=o==null?p:o.hE()
if(b==null)continue
if(r==null){b.w=B.bD
r=b}else r.bJ(b)}return r}}
A.jD.prototype={}
A.ez.prototype={}
A.aY.prototype={
aj(a,b){var s=this
return new A.aY(s.a+b.a,s.b+b.b,s.c+b.c,s.d+b.d)}}
A.ey.prototype={$iV:1,
ga8(){return this.b}}
A.dF.prototype={$iV:1,
ga8(){return this.f}}
A.he.prototype={$iV:1,
ga8(){return this.b}}
A.bs.prototype={
scX(a){var s=this.a,r=this.b+1
s.$flags&2&&A.b(s)
if(!(r<s.length))return A.a(s,r)
s[r]=a},
df(){var s,r=this.e,q=this.d
if(r){s=q>>>9
if(!(s<32))return A.a(B.t,s)
return new A.ez(B.t[s],B.t[q>>>4&31],B.A[q&15])}else return new A.ez(B.A[q>>>7&15],B.A[q>>>3&15],B.aF[q&7])},
dh(){var s,r=this.e,q=this.d
if(r){s=q>>>9
if(!(s<32))return A.a(B.t,s)
return new A.aY(B.t[s],B.t[q>>>4&31],B.A[q&15],255)}else return new A.aY(B.A[q>>>7&15],B.A[q>>>3&15],B.aF[q&7],B.aF[q>>>11&7])},
dg(){var s,r=this.r,q=this.f
if(r){s=q>>>10
if(!(s<32))return A.a(B.t,s)
return new A.ez(B.t[s],B.t[q>>>5&31],B.t[q&31])}else return new A.ez(B.A[q>>>8&15],B.A[q>>>4&15],B.A[q&15])},
di(){var s,r=this.r,q=this.f
if(r){s=q>>>10
if(!(s<32))return A.a(B.t,s)
return new A.aY(B.t[s],B.t[q>>>5&31],B.t[q&31],255)}else return new A.aY(B.A[q>>>8&15],B.A[q>>>4&15],B.A[q&15],B.aF[q>>>12&7])},
cN(){var s=this,r=s.c?1:0,q=s.d,p=s.e?1:0,o=s.f,n=s.r?1:0
return(r|(q&16383)<<1|p<<15|(o&32767)<<16|n<<31)>>>0},
bI(){var s,r=this,q=r.a,p=r.b+1
if(!(p<q.length))return A.a(q,p)
s=q[p]
r.c=(s&1)===1
r.scX(r.cN())
r.d=s>>>1&16383
r.scX(r.cN())
r.e=(s>>>15&1)===1
r.scX(r.cN())
r.f=s>>>16&32767
r.scX(r.cN())
r.r=(s>>>31&1)===1
r.scX(r.cN())}}
A.lV.prototype={
b3(a){var s,r=this,q=a.length,p=q-(q>>>1&1431655765)>>>0
p=(p&858993459)+(p>>>2&858993459)
if((p+(p>>>4)>>>0&252645135)*16843009>>>0>>>24===1){s=r.js(a)
if(s!=null){r.a=a
return r.b=s}}s=r.jK(a)
if(s!=null){r.a=a
return r.b=s}s=r.jI(a)
if(s!=null){r.a=a
return r.b=s}return null},
jK(a){var s,r,q=A.B(a,!1,null,0)
if(q.m()!==52)return null
if(q.m()!==55727696)return null
s=A.i([0,0,0,0],t.t)
r=new A.dF(s)
q.m()
r.b=q.m()
B.b.h(s,0,q.K())
B.b.h(s,1,q.K())
B.b.h(s,2,q.K())
B.b.h(s,3,q.K())
q.m()
q.m()
r.f=q.m()
r.r=q.m()
q.m()
q.m()
q.m()
q.m()
r.Q=q.m()
return r},
jI(a){var s,r,q=A.B(a,!1,null,0)
if(q.m()!==52)return null
s=new A.ey()
s.b=q.m()
s.a=q.m()
q.m()
s.d=q.m()
q.m()
s.f=q.m()
q.m()
q.m()
q.m()
s.y=q.m()
r=q.m()
s.z=r
s.Q=q.m()
if(r!==559044176)return null
return s},
js(a){var s,r,q,p,o,n,m=null,l=a.length,k=A.B(a,!1,m,0)
if(k.m()!==0)return m
s=new A.he()
s.b=k.m()
s.a=k.m()
k.m()
k.m()
k.m()
k.m()
k.m()
k.m()
k.m()
r=k.m()
s.y=r
if(r===559044176)return m
q=0
p=8
if(!(l===32)){o=0
for(;;){if(!(o<10)){q=1
break}n=o<<1>>>0
if((B.a.N(64,n)&l)>>>0!==0){p=B.a.N(16,o)
q=1
break}if((B.a.N(128,n)&l)>>>0!==0){p=B.a.N(16,o)
break}++o}if(o===10)return m}if((q+1)*2===4)return m
s.b=s.a=p
return s},
ap(a){var s,r,q=this,p=q.b
if(p==null||q.a==null)return null
if(p instanceof A.he){p=p.a
s=q.b.ga8()
r=q.a
r.toString
return q.ej(p,s,r)}else if(p instanceof A.ey){p=q.a
p.toString
return q.jH(p)}else if(p instanceof A.dF){p=q.a
p.toString
return q.jJ(p)}return null},
b6(a,b){if(this.b3(a)==null)return null
return this.ap(0)},
jH(a){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null,e=a.length
if(e<52||g.b==null)return f
s=g.b
s.toString
t.fF.a(s)
r=A.B(a,!1,f,0)
r.d+=52
q=s.Q
if(q<1)q=(s.d&4096)!==0?6:1
if(q!==1)return f
p=s.a
o=s.b
if(p*o*s.f/8>e-52)return f
switch(s.d&255){case 16:n=A.a8(f,f,B.f,0,B.i,o,f,0,4,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
l=J.e(r.a,r.d++)
k=J.e(r.a,r.d++)
m.sq(k&240)
m.sB((k&15)<<4)
m.sA(l&240)
m.sv((l&15)<<4)}return n
case 17:n=A.a8(f,f,B.f,0,B.i,o,f,0,4,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
j=r.p()
i=(j&1)!==0?255:0
m.sq(j>>>8&248)
m.sB(j>>>3&248)
m.sA((j&62)<<2)
m.sv(i)}return n
case 18:n=A.a8(f,f,B.f,0,B.i,o,f,0,4,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
m.sq(J.e(r.a,r.d++))
m.sB(J.e(r.a,r.d++))
m.sA(J.e(r.a,r.d++))
m.sv(J.e(r.a,r.d++))}return n
case 19:n=A.a8(f,f,B.f,0,B.i,o,f,0,3,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
j=r.p()
m.sq(j>>>8&248)
m.sB(j>>>3&252)
m.sA((j&31)<<3)}return n
case 20:n=A.a8(f,f,B.f,0,B.i,o,f,0,3,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
j=r.p()
m.sq((j&31)<<3)
m.sB(j>>>2&248)
m.sA(j>>>7&248)}return n
case 21:n=A.a8(f,f,B.f,0,B.i,o,f,0,3,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
m.sq(J.e(r.a,r.d++))
m.sB(J.e(r.a,r.d++))
m.sA(J.e(r.a,r.d++))}return n
case 22:n=A.a8(f,f,B.f,0,B.i,o,f,0,1,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();)s.gJ().sq(J.e(r.a,r.d++))
return n
case 23:n=A.a8(f,f,B.f,0,B.i,o,f,0,4,f,B.f,p,!1)
for(s=n.a,s=s.gG(s);s.C();){m=s.gJ()
i=J.e(r.a,r.d++)
h=J.e(r.a,r.d++)
m.sq(h)
m.sB(h)
m.sA(h)
m.sv(i)}return n
case 24:return f
case 25:return s.y===0?g.fC(p,o,r.a2()):g.ej(p,o,r.a2())}return f},
jJ(a){var s,r,q,p=this
if(!(p.b instanceof A.dF))return null
s=A.B(a,!1,null,0)
r=s.d+=52
q=t.gH.a(p.b)
s.d=r+q.Q
if(q.c[0]===0)switch(q.b){case 2:return p.fC(q.r,q.f,s.a2())
case 3:return p.ej(q.r,q.f,s.a2())}return null},
fC(c6,c7,c8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6=null,b7=A.a8(b6,b6,B.f,0,B.i,c7,b6,0,3,b6,B.f,c6,!1),b8=c6/4|0,b9=b8-1,c0=J.aD(B.d.gu(c8),0,null),c1=new A.bs(c0),c2=new A.bs(J.aD(B.d.gu(c8),0,null)),c3=new A.bs(J.aD(B.d.gu(c8),0,null)),c4=new A.bs(J.aD(B.d.gu(c8),0,null)),c5=new A.bs(J.aD(B.d.gu(c8),0,null))
for(s=c0.length,r=0,q=0;r<b8;++r,q+=4)for(p=0,o=0;p<b8;++p,o+=4){c1.b=A.c9(p,r)<<1>>>0
c1.bI()
n=c1.b
if(!(n<s))return A.a(c0,n)
m=c0[n]
l=c1.c?4:0
for(k=0,j=0;j<4;++j){i=(r+(j<2?-1:0)&b9)>>>0
h=(i+1&b9)>>>0
for(n=j+q,g=0;g<4;++g){f=(p+(g<2?-1:0)&b9)>>>0
e=(f+1&b9)>>>0
c2.b=A.c9(f,i)<<1>>>0
c2.bI()
c3.b=A.c9(e,i)<<1>>>0
c3.bI()
c4.b=A.c9(f,h)<<1>>>0
c4.bI()
c5.b=A.c9(e,h)<<1>>>0
c5.bI()
d=c2.df()
if(!(k>=0&&k<16))return A.a(B.p,k)
c=B.p[k][0]
b=c3.df()
a=B.p[k][1]
a0=c4.df()
a1=B.p[k][2]
a2=c5.df()
a3=B.p[k][3]
a4=c2.dg()
a5=B.p[k][0]
a6=c3.dg()
a7=B.p[k][1]
a8=c4.dg()
a9=B.p[k][2]
b0=c5.dg()
b1=B.p[k][3]
b2=B.cv[l+m&3]
b3=b2[0]
b4=b2[1]
b5=b7.a
if(b5!=null)b5.a5(g+o,n,(d.a*c+b.a*a+a0.a*a1+a2.a*a3)*b3+(a4.a*a5+a6.a*a7+a8.a*a9+b0.a*b1)*b4>>>7,(d.b*c+b.b*a+a0.b*a1+a2.b*a3)*b3+(a4.b*a5+a6.b*a7+a8.b*a9+b0.b*b1)*b4>>>7,(d.c*c+b.c*a+a0.c*a1+a2.c*a3)*b3+(a4.c*a5+a6.c*a7+a8.c*a9+b0.c*b1)*b4>>>7)
m=m>>>2;++k}}}return b7},
ej(b4,b5,b6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4=null,a5=A.a8(a4,a4,B.f,0,B.i,b5,a4,0,4,a4,B.f,b4,!1),a6=b4/4|0,a7=a6-1,a8=J.aD(B.d.gu(b6),0,null),a9=new A.bs(a8),b0=new A.bs(J.aD(B.d.gu(b6),0,null)),b1=new A.bs(J.aD(B.d.gu(b6),0,null)),b2=new A.bs(J.aD(B.d.gu(b6),0,null)),b3=new A.bs(J.aD(B.d.gu(b6),0,null))
for(s=a8.length,r=0,q=0;r<a6;++r,q+=4)for(p=0,o=0;p<a6;++p,o+=4){a9.b=A.c9(p,r)<<1>>>0
a9.bI()
n=a9.b
if(!(n<s))return A.a(a8,n)
m=a8[n]
l=a9.c?4:0
for(k=0,j=0;j<4;++j){i=(r+(j<2?-1:0)&a7)>>>0
h=(i+1&a7)>>>0
for(n=j+q,g=0;g<4;++g){f=(p+(g<2?-1:0)&a7)>>>0
e=(f+1&a7)>>>0
b0.b=A.c9(f,i)<<1>>>0
b0.bI()
b1.b=A.c9(e,i)<<1>>>0
b1.bI()
b2.b=A.c9(f,h)<<1>>>0
b2.bI()
b3.b=A.c9(e,h)<<1>>>0
b3.bI()
d=b0.dh()
if(!(k>=0&&k<16))return A.a(B.p,k)
c=B.p[k][0]
b=b1.dh()
a=B.p[k][1]
a=new A.aY(d.a*c,d.b*c,d.c*c,d.d*c).aj(0,new A.aY(b.a*a,b.b*a,b.c*a,b.d*a))
b=b2.dh()
c=B.p[k][2]
c=a.aj(0,new A.aY(b.a*c,b.b*c,b.c*c,b.d*c))
b=b3.dh()
a=B.p[k][3]
a0=c.aj(0,new A.aY(b.a*a,b.b*a,b.c*a,b.d*a))
a=b0.di()
b=B.p[k][0]
c=b1.di()
d=B.p[k][1]
d=new A.aY(a.a*b,a.b*b,a.c*b,a.d*b).aj(0,new A.aY(c.a*d,c.b*d,c.c*d,c.d*d))
c=b2.di()
b=B.p[k][2]
b=d.aj(0,new A.aY(c.a*b,c.b*b,c.c*b,c.d*b))
c=b3.di()
d=B.p[k][3]
a1=b.aj(0,new A.aY(c.a*d,c.b*d,c.c*d,c.d*d))
a2=B.cv[l+m&3]
d=a2[0]
c=a2[1]
b=a2[2]
a=a2[3]
a3=a5.a
if(a3!=null)a3.aB(g+o,n,a0.a*d+a1.a*c>>>7,a0.b*d+a1.b*c>>>7,a0.c*d+a1.c*c>>>7,a0.d*b+a1.d*a>>>7)
m=m>>>2;++k}}}return a5}}
A.hl.prototype={
ar(a){var s,r,q=this
if(a.c-a.d<18)return
q.a=a.K()
q.b=a.K()
s=a.K()
if(s<12){if(!(s>=0))return A.a(B.ct,s)
r=B.ct[s]}else r=B.aH
q.c=r
a.p()
q.e=a.p()
q.f=a.K()
a.p()
a.p()
q.x=a.p()
q.y=a.p()
q.z=a.K()
q.Q=a.K()},
hO(){var s=this,r=s.z
if(r!==8&&r!==16&&r!==24&&r!==32)return!1
r=s.c
if(r===B.L||r===B.M){if(s.e>256||s.b!==1)return!1
r=s.f
if(r!==16&&r!==24&&r!==32)return!1}else if(s.b===1)return!1
return!0},
$iV:1}
A.aZ.prototype={
a4(){return"TgaImageType."+this.b}}
A.m0.prototype={
b6(a,b){if(this.b3(a)==null)return null
return this.ap(0)},
b3(a){var s,r,q,p,o=this
o.a=new A.hl(B.aH)
s=A.B(a,!1,null,0)
o.b=s
r=s.ai(18)
o.a.ar(r)
s=o.a
if(!s.hO())return null
q=o.b
q.d+=s.a
p=s.c
if(p===B.L||p===B.M)s.as=q.ai(s.e*B.a.k(s.f,3)).a2()
s=o.a
s.ax=o.b.d
return s},
ap(a){var s=this,r=s.a
if(r==null)return null
r=r.c
if(r===B.d9)return s.fB()
else if(r===B.d8||r===B.M)return s.jM()
else if(r===B.L)return s.fB()
return null},
fv(a,b){var s,r,q,p,o,n,m,l=this,k=A.B(a,!1,null,0),j=l.a.f
if(j===16){j=l.b
j===$&&A.c()
s=j.p()
r=s>>>7&248
q=s>>>2&248
p=(s&31)<<3
o=(s&32768)!==0?0:255
for(n=0;n<l.a.e;++n){b.bE(n,r)
b.bD(n,q)
b.bC(n,p)
b.bB(n,o)}}else{m=j===32
for(n=0;n<l.a.e;++n){p=J.e(k.a,k.d++)
q=J.e(k.a,k.d++)
r=J.e(k.a,k.d++)
o=m?J.e(k.a,k.d++):255
b.bE(n,r)
b.bD(n,q)
b.bC(n,p)
b.bB(n,o)}}},
jM(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=null,c=e.a,b=c.z,a=b===16,a0=a||b===32,a1=c.x,a2=c.y,a3=a0?4:3
c=c.c
s=A.a8(d,d,B.f,0,B.i,a2,d,0,a3,d,B.f,a1,c===B.L||c===B.M)
c=s.a
if((c==null?d:c.gU())!=null){c=e.a.as
c.toString
a1=s.a
a1=a1==null?d:a1.gU()
a1.toString
e.fv(c,a1)}r=s.gaR()
q=s.ga8()-1
c=b===8
p=0
for(;;){a1=e.b
a1===$&&A.c()
a2=a1.d
if(!(a2<a1.c&&q>=0))break
a3=a1.a
a1.d=a2+1
o=J.e(a3,a2)
n=(o&127)+1
m=0
if((o&128)!==0)if(c){a1=e.b
l=J.e(a1.a,a1.d++)
for(k=0;k<n;++k){j=p+1
a1=s.a
if(a1!=null)a1.aS(p,q,l)
if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}}else{a1=e.b
if(a){i=a1.p()
l=i>>>7&248
h=i>>>2&248
g=(i&31)<<3
f=(i&32768)!==0?0:255
for(k=0;k<n;++k){j=p+1
a1=s.a
if(a1!=null)a1.aB(p,q,l,h,g,f)
if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}}else{g=J.e(a1.a,a1.d++)
a1=e.b
h=J.e(a1.a,a1.d++)
a1=e.b
l=J.e(a1.a,a1.d++)
if(a0){a1=e.b
f=J.e(a1.a,a1.d++)}else f=255
for(k=0;k<n;++k){j=p+1
a1=s.a
if(a1!=null)a1.aB(p,q,l,h,g,f)
if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}}}else if(c)for(k=0;k<n;++k){a1=e.b
l=J.e(a1.a,a1.d++)
j=p+1
a1=s.a
if(a1!=null)a1.aS(p,q,l)
if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}else if(a)for(k=0;k<n;++k){i=e.b.p()
f=(i&32768)!==0?0:255
j=p+1
a1=s.a
if(a1!=null)a1.aB(p,q,i>>>7&248,i>>>2&248,(i&31)<<3,f)
a1=e.b
if(a1.d>=a1.c){p=j
break}if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}else for(k=0;k<n;++k){a1=e.b
g=J.e(a1.a,a1.d++)
a1=e.b
h=J.e(a1.a,a1.d++)
a1=e.b
l=J.e(a1.a,a1.d++)
if(a0){a1=e.b
f=J.e(a1.a,a1.d++)}else f=255
j=p+1
a1=s.a
if(a1!=null)a1.aB(p,q,l,h,g,f)
if(j>=r){--q
if(q<0){p=m
break}p=0}else p=j}if(p>=r){--q
if(q<0)break
p=0}}return s},
fB(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this,c=null,b=d.b
b===$&&A.c()
s=d.a
b.d=s.ax
r=s.z
b=r===16
q=!0
if(!b)if(r!==32){p=s.c
if(p===B.L||p===B.M){p=s.f
p=p===16||p===32}else p=!1
q=p}p=s.x
o=s.y
n=q?4:3
s=s.c
m=A.a8(c,c,B.f,0,B.i,o,c,0,n,c,B.f,p,s===B.L||s===B.M)
s=d.a
p=s.c
if(p===B.L||p===B.M){s=s.as
s.toString
p=m.a
p=p==null?c:p.gU()
p.toString
d.fv(s,p)}if(r===8)for(l=m.ga8()-1;l>=0;--l){k=0
for(;;){b=m.a
b=b==null?c:b.a
if(!(k<(b==null?0:b)))break
b=d.b
j=J.e(b.a,b.d++)
b=m.a
if(b!=null)b.aS(k,l,j);++k}}else if(b)for(l=m.ga8()-1;l>=0;--l){k=0
for(;;){b=m.a
b=b==null?c:b.a
if(!(k<(b==null?0:b)))break
i=d.b.p()
h=(i&32768)!==0?0:255
b=m.a
if(b!=null)b.aB(k,l,i>>>7&248,i>>>2&248,(i&31)<<3,h);++k}}else for(l=m.ga8()-1;l>=0;--l){k=0
for(;;){b=m.a
b=b==null?c:b.a
if(!(k<(b==null?0:b)))break
b=d.b
g=J.e(b.a,b.d++)
b=d.b
f=J.e(b.a,b.d++)
b=d.b
e=J.e(b.a,b.d++)
if(q){b=d.b
h=J.e(b.a,b.d++)}else h=255
b=m.a
if(b!=null)b.aB(k,l,e,f,g,h);++k}}return m}}
A.m1.prototype={
al(a){var s,r,q,p,o,n=this
if(a===0)return 0
if(n.c===0){n.c=8
n.b=n.a.K()}for(s=n.a,r=0;q=n.c,a>q;){p=B.a.L(r,q)
o=n.b
if(!(q>=0&&q<9))return A.a(B.D,q)
r=p+(o&B.D[q])
a-=q
n.c=8
n.b=J.e(s.a,s.d++)}if(a>0){if(q===0){n.c=8
n.b=s.K()}s=B.a.L(r,a)
q=n.b
p=n.c-a
q=B.a.aP(q,p)
if(!(a<9))return A.a(B.D,a)
r=s+(q&B.D[a])
n.c=p}return r}}
A.jJ.prototype={
D(a){var s=this,r=s.a,q=$.pt().i(0,r)
if(q!=null)return q.a+": "+s.b.D(0)+" "+s.c
return"<"+r+">: "+s.b.D(0)+" "+s.c},
br(){var s,r,q,p,o=this,n=o.e
if(n!=null)return n
n=o.f
n.d=o.d
s=o.c
r=o.b
if(r!==B.e){q=r.a
if(!(q<14))return A.a(B.au,q)
q=B.au[q]}else q=0
p=n.ai(s*q)
switch(r.a){case 1:return o.e=new A.c4(new Uint8Array(A.A(p.ai(s).a2())))
case 2:return o.e=new A.db(s===0?"":p.am(s-1))
case 7:return o.e=new A.c4(new Uint8Array(A.A(p.ai(s).a2())))
case 3:return o.e=A.q_(p,s)
case 4:return o.e=A.pV(p,s)
case 5:return o.e=A.pW(p,s)
case 11:return o.e=A.q0(p,s)
case 12:return o.e=A.pU(p,s)
case 6:return o.e=new A.cr(new Int8Array(A.A(J.kr(B.d.gu(p.a2()),0,s))))
case 8:return o.e=A.pZ(p,s)
case 9:return o.e=A.pX(p,s)
case 10:return o.e=A.pY(p,s)
case 13:case 0:return null}}}
A.m3.prototype={
lu(a,b,c,d){var s,r,q,p=this
p.r=b
p.x=p.w=0
s=B.a.F(p.a+7,8)
for(r=0,q=0;q<d;++q){p.eh(a,r,c)
r+=s}},
eh(a,b,c){var s,r,q,p,o,n,m,l,k=this
k.d=0
for(s=k.a,r=!0;c<s;){while(r){q=k.c5(10)
if(!(q<1024))return A.a(B.aA,q)
p=B.aA[q]
o=B.a.k(p,1)&15
if(o===12){q=(q<<2&12|k.b4(2))>>>0
if(!(q<16))return A.a(B.J,q)
p=B.J[q]
n=B.a.k(p,1)
c+=B.a.k(p,4)&4095
k.aI(4-(n&7))}else if(o===0)throw A.d(A.r("TIFFFaxDecoder0"))
else if(o===15)throw A.d(A.r("TIFFFaxDecoder1"))
else{c+=B.a.k(p,5)&2047
k.aI(10-o)
if((p&1)===0){B.b.h(k.f,k.d++,c)
r=!1}}}if(c===s){if(k.z===2)if(k.w!==0){s=k.x
s.toString
k.x=s+1
k.w=0}break}while(!r){q=k.b4(4)
if(!(q<16))return A.a(B.aq,q)
p=B.aq[q]
m=p>>>5&2047
l=!0
if(m===100){q=k.c5(9)
if(!(q<512))return A.a(B.av,q)
p=B.av[q]
o=B.a.k(p,1)&15
m=B.a.k(p,5)&2047
if(o===12){k.aI(5)
q=k.b4(4)
if(!(q<16))return A.a(B.J,q)
p=B.J[q]
n=B.a.k(p,1)
m=B.a.k(p,4)&4095
k.bd(a,b,c,m)
c+=m
k.aI(4-(n&7))}else if(o===15)throw A.d(A.r("TIFFFaxDecoder2"))
else{k.bd(a,b,c,m)
c+=m
k.aI(9-o)
if((p&1)===0){B.b.h(k.f,k.d++,c)
r=l}}}else{if(m===200){q=k.b4(2)
if(!(q<4))return A.a(B.ap,q)
p=B.ap[q]
m=p>>>5&2047
k.bd(a,b,c,m)
c+=m
k.aI(2-(p>>>1&15))
B.b.h(k.f,k.d++,c)}else{k.bd(a,b,c,m)
c+=m
k.aI(4-(p>>>1&15))
B.b.h(k.f,k.d++,c)}r=l}}if(c===s){if(k.z===2)if(k.w!==0){s=k.x
s.toString
k.x=s+1
k.w=0}break}}B.b.h(k.f,k.d++,c)},
lv(a1,a2,a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=this
a0.r=a2
a0.z=3
a0.x=a0.w=0
s=a0.a
r=B.a.F(s+7,8)
q=A.S(2,null,!1,t.v)
a0.at=a5&1
a0.as=a5>>>2&1
if(a0.h2()!==1)throw A.d(A.r("TIFFFaxDecoder3"))
a0.eh(a1,0,a3)
for(p=r,o=1;o<a4;++o){if(a0.h2()===0){n=a0.e
a0.e=a0.f
a0.f=n
a0.y=0
m=a3
l=-1
k=!0
j=0
for(;;){m.toString
if(!(m<s))break
a0.fN(l,k,q)
i=q[0]
h=q[1]
g=a0.b4(7)
if(!(g<128))return A.a(B.ay,g)
g=B.ay[g]&255
f=g>>>3&15
e=g&7
if(f===0){if(!k){h.toString
a0.bd(a1,p,m,h-m)}a0.aI(7-e)
m=h
l=m}else if(f===1){a0.aI(7-e)
d=j+1
c=d+1
if(k){m+=a0.dz()
B.b.h(a0.f,j,m)
b=a0.dw()
a0.bd(a1,p,m,b)
m+=b
B.b.h(a0.f,d,m)}else{b=a0.dw()
a0.bd(a1,p,m,b)
m+=b
B.b.h(a0.f,j,m)
m+=a0.dz()
B.b.h(a0.f,d,m)}j=c
l=m}else{if(f<=8){i.toString
a=i+(f-5)
d=j+1
B.b.h(a0.f,j,a)
k=!k
if(k)a0.bd(a1,p,m,a-m)
a0.aI(7-e)}else throw A.d(A.r("TIFFFaxDecoder4"))
m=a
j=d
l=m}}B.b.h(a0.f,j,m)
a0.d=j+1}else a0.eh(a1,p,a3)
p+=r}},
lG(a5,a6,a7,a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4=this
a4.r=a6
a4.z=4
a4.x=a4.w=0
s=a4.a
r=B.a.F(s+7,8)
q=A.S(2,null,!1,t.v)
p=a4.f
a4.d=0
a4.d=1
B.b.h(p,0,s)
B.b.h(p,a4.d++,s)
for(o=0,n=0;n<a8;++n){m=a4.e
a4.e=a4.f
a4.f=m
a4.y=0
l=a7
k=-1
j=!0
i=0
for(;;){l.toString
if(!(l<s))break
a4.fN(k,j,q)
h=q[0]
g=q[1]
f=a4.b4(7)
if(!(f<128))return A.a(B.ay,f)
f=B.ay[f]&255
e=f>>>3&15
d=f&7
if(e===0){if(!j){g.toString
a4.bd(a5,o,l,g-l)}a4.aI(7-d)
l=g
k=l}else if(e===1){a4.aI(7-d)
c=i+1
b=c+1
if(j){l+=a4.dz()
B.b.h(m,i,l)
a=a4.dw()
a4.bd(a5,o,l,a)
l+=a
B.b.h(m,c,l)}else{a=a4.dw()
a4.bd(a5,o,l,a)
l+=a
B.b.h(m,i,l)
l+=a4.dz()
B.b.h(m,c,l)}i=b
k=l}else if(e<=8){h.toString
a0=h+(e-5)
c=i+1
B.b.h(m,i,a0)
j=!j
if(j)a4.bd(a5,o,l,a0-l)
a4.aI(7-d)
l=a0
i=c
k=l}else if(e===11){if(a4.b4(3)!==7)throw A.d(A.r("TIFFFaxDecoder5"))
for(a1=0,a2=!1;!a2;j=a3){while(a4.b4(1)!==1)++a1
if(a1>5){a1-=6
if(!j&&a1>0){c=i+1
B.b.h(m,i,l)
i=c}l+=a1
if(a1>0)j=!0
a3=a4.b4(1)===0
if(a3){if(!j){c=i+1
B.b.h(m,i,l)
i=c}}else if(j){c=i+1
B.b.h(m,i,l)
i=c}j=a3
a2=!0}a3=a1===5
if(a3){if(!j){c=i+1
B.b.h(m,i,l)
i=c}l+=a1}else{l+=a1
c=i+1
B.b.h(m,i,l)
a4.bd(a5,o,l,1);++l
i=c}}}else throw A.d(A.r("TIFFFaxDecoder5 "+e))}B.b.h(m,i,l)
a4.d=i+1
o+=r}},
dz(){var s,r,q,p,o,n,m=this
for(s=0,r=!0;r;){q=m.c5(10)
if(!(q<1024))return A.a(B.aA,q)
p=B.aA[q]
o=B.a.k(p,1)&15
if(o===12){q=(q<<2&12|m.b4(2))>>>0
if(!(q<16))return A.a(B.J,q)
p=B.J[q]
n=B.a.k(p,1)
s+=B.a.k(p,4)&4095
m.aI(4-(n&7))}else if(o===0)throw A.d(A.r("TIFFFaxDecoder0"))
else if(o===15)throw A.d(A.r("TIFFFaxDecoder1"))
else{s+=B.a.k(p,5)&2047
m.aI(10-o)
if((p&1)===0)r=!1}}return s},
dw(){var s,r,q,p,o,n,m,l=this
for(s=0,r=!1;!r;){q=l.b4(4)
if(!(q<16))return A.a(B.aq,q)
p=B.aq[q]
o=p>>>5&2047
if(o===100){q=l.c5(9)
if(!(q<512))return A.a(B.av,q)
p=B.av[q]
n=B.a.k(p,1)&15
m=B.a.k(p,5)
if(n===12){l.aI(5)
q=l.b4(4)
if(!(q<16))return A.a(B.J,q)
p=B.J[q]
m=B.a.k(p,1)
s+=B.a.k(p,4)&4095
l.aI(4-(m&7))}else if(n===15)throw A.d(A.r("TIFFFaxDecoder2"))
else{s+=m&2047
l.aI(9-n)
if((p&1)===0)r=!0}}else{if(o===200){q=l.b4(2)
if(!(q<4))return A.a(B.ap,q)
p=B.ap[q]
s+=p>>>5&2047
l.aI(2-(p>>>1&15))}else{s+=o
l.aI(4-(p>>>1&15))}r=!0}}return s},
h2(){var s,r,q=this,p="TIFFFaxDecoder8",o=q.as
if(o===0){if(q.c5(12)!==1)throw A.d(A.r("TIFFFaxDecoder6"))}else if(o===1){o=q.w
o.toString
s=8-o
if(q.c5(s)!==0)throw A.d(A.r(p))
if(s<4)if(q.c5(8)!==0)throw A.d(A.r(p))
while(r=q.c5(8),r!==1)if(r!==0)throw A.d(A.r(p))}if(q.at===0)return 1
else return q.b4(1)},
fN(a,b,c){var s,r,q,p,o,n,m=this
t.dW.a(c)
s=m.e
r=m.d
q=m.y
p=q>0?q-1:0
p=b?(p&4294967294)>>>0:(p|1)>>>0
for(q=s.length,o=p;o<r;o+=2){if(!(o<q))return A.a(s,o)
n=s[o]
n.toString
a.toString
if(n>a){m.y=o
B.b.h(c,0,n)
break}}n=o+1
if(n<r){if(!(n<q))return A.a(s,n)
B.b.h(c,1,s[n])}},
bd(a,b,c,d){var s,r,q,p,o,n=8*b+A.t(c),m=n+d,l=B.a.k(n,3),k=n&7
if(k>0){s=B.a.L(1,7-k)
r=J.e(a.a,a.d+l)
for(;;){if(!(s>0&&n<m))break
r=(r|s)>>>0
s=s>>>1;++n}a.h(0,l,r)}l=B.a.k(n,3)
for(q=m-7;n<q;l=p){p=l+1
J.J(a.a,a.d+l,255)
n+=8}while(n<m){l=B.a.k(n,3)
q=J.e(a.a,a.d+l)
o=B.a.L(1,7-(n&7))
J.J(a.a,a.d+l,(q|o)>>>0);++n}},
c5(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=f.r
e===$&&A.c()
s=e.d
r=e.c-s-1
q=f.x
p=f.c
o=0
n=0
if(p===1){q.toString
m=J.e(e.a,s+q)
if(!(q===r)){e=q+1
s=f.r
p=s.a
s=s.d
if(e===r)o=J.e(p,s+e)
else{o=J.e(p,s+e)
e=f.r
n=J.e(e.a,e.d+(q+2))}}}else if(p===2){q.toString
m=B.a1[J.e(e.a,s+q)&255]
if(!(q===r)){e=q+1
s=f.r
p=s.a
s=s.d
if(e===r)o=B.a1[J.e(p,s+e)&255]
else{o=B.a1[J.e(p,s+e)&255]
e=f.r
n=B.a1[J.e(e.a,e.d+(q+2))&255]}}}else throw A.d(A.r("TIFFFaxDecoder7"))
e=f.w
e.toString
l=8-e
k=a-l
if(k>8){j=k-8
i=8}else{i=k
j=0}e=f.x
e.toString
e=f.x=e+1
if(!(l>=0&&l<9))return A.a(B.D,l)
h=B.a.L(m&B.D[l],k)
if(!(i>=0))return A.a(B.Z,i)
g=B.a.X(o&B.Z[i],8-i)
if(j!==0){g=B.a.L(g,j)
if(!(j<9))return A.a(B.Z,j)
g|=B.a.X(n&B.Z[j],8-j)
f.x=e+1
f.w=j}else if(i===8){f.w=0
f.x=e+1}else f.w=i
return(h|g)>>>0},
b4(a){var s,r,q,p,o,n,m,l,k,j,i=this,h=i.r
h===$&&A.c()
s=h.d
r=h.c-s-1
q=i.x
p=i.c
o=0
if(p===1){q.toString
n=J.e(h.a,s+q)
if(!(q===r)){h=i.r
o=J.e(h.a,h.d+(q+1))}}else if(p===2){q.toString
n=B.a1[J.e(h.a,s+q)&255]
if(!(q===r)){h=i.r
o=B.a1[J.e(h.a,h.d+(q+1))&255]}}else throw A.d(A.r("TIFFFaxDecoder7"))
h=i.w
h.toString
m=8-h
l=a-m
k=m-a
if(k>=0){if(!(m>=0&&m<9))return A.a(B.D,m)
j=B.a.X(n&B.D[m],k)
h+=a
i.w=h
if(h===8){i.w=0
h=i.x
h.toString
i.x=h+1}}else{if(!(m>=0&&m<9))return A.a(B.D,m)
j=B.a.L(n&B.D[m],-k)
if(!(l>=0&&l<9))return A.a(B.Z,l)
j=(j|B.a.X(o&B.Z[l],8-l))>>>0
h=i.x
h.toString
i.x=h+1
i.w=l}return j},
aI(a){var s,r=this,q=r.w
q.toString
s=q-a
if(s<0){q=r.x
q.toString
r.x=q-1
r.w=8+s}else r.w=s}}
A.jK.prototype={
iS(a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this,c=null,b=A.u(a0,c,0),a=a0.p()
for(s=d.a,r=0;r<a;++r){q=a0.p()
p=a0.p()
o=a0.m()
if(p>13){a0.d+=4
continue}n=B.cq[p]
if(o*B.au[p]>4)m=a0.m()
else{m=a0.d
a0.d=m+4}l=new A.jJ(q,n,o,m,b)
s.h(0,q,l)
if(q===256){k=l.br()
k=k==null?c:k.j(0)
d.b=k==null?0:k}else if(q===257){k=l.br()
k=k==null?c:k.j(0)
d.c=k==null?0:k}else if(q===262){j=l.br()
i=j==null?c:j.j(0)
if(i==null)i=17
if(i<17){if(!(i>=0))return A.a(B.cj,i)
d.d=B.cj[i]}else d.d=B.bj}else if(q===259){k=l.br()
k=k==null?c:k.j(0)
d.e=k==null?0:k}else if(q===258){k=l.br()
k=k==null?c:k.j(0)
d.f=k==null?0:k}else if(q===277){k=l.br()
k=k==null?c:k.j(0)
d.r=k==null?0:k}else if(q===317){k=l.br()
k=k==null?c:k.j(0)
d.Q=k==null?0:k}else if(q===339){k=l.br()
j=k==null?c:k.j(0)
if(j==null)j=0
if(!(j>=0&&j<4))return A.a(B.cn,j)
d.x=B.cn[j]}else if(q===320){j=l.br()
if(j!=null){k=J.tc(B.d.gu(j.bu()))
d.id=k
d.k1=0
k=k.length/3|0
d.k2=k
d.k3=k*2}}}k=d.id
h=k!=null
if(h&&d.d===B.bk)d.r=1
if(d.b===0||d.c===0)return
if(h&&d.f===8){g=k.length
for(h=k.$flags|0,r=0;r<g;++r){f=k[r]
h&2&&A.b(k)
k[r]=f>>>8}}if(d.d===B.bi)d.z=!0
d.w=d.r
if(s.W(324)){d.ay=d.cw(322)
d.ch=d.cw(323)
d.CW=d.dK(324)
d.cx=d.dK(325)}else{d.ay=d.dJ(322,d.b)
if(!s.W(278))d.ch=d.dJ(323,d.c)
else{e=d.cw(278)
if(e===-1)d.ch=d.c
else d.ch=e}d.CW=d.dK(273)
d.cx=d.dK(279)}k=d.b
h=d.ay
d.cy=B.a.T(k+h-1,h)
h=d.c
k=d.ch
d.db=B.a.T(h+k-1,k)
d.dy=d.dJ(266,1)
d.fr=d.cw(292)
d.fx=d.cw(293)
d.cw(338)
switch(d.d.a){case 0:case 1:s=d.f
if(s===1&&d.r===1)d.y=B.bh
else if(s===4&&d.r===1)d.y=B.oI
else if(B.a.E(s,8)===0){s=d.r
if(s===1)d.y=B.oJ
else if(s===2)d.y=B.oK
else d.y=B.ag}break
case 2:if(B.a.E(d.f,8)===0){s=d.r
if(s===3)d.y=B.db
else if(s===4)d.y=B.oM
else d.y=B.ag}break
case 3:s=!1
if(d.r===1)if(d.id!=null){s=d.f
s=s===4||s===8||s===16}if(s)d.y=B.oL
break
case 4:if(d.f===1&&d.r===1)d.y=B.bh
break
case 6:if(d.e===7&&d.f===8&&d.r===3)d.y=B.db
else{if(s.W(530)){j=s.i(0,530).br()
d.as=j.j(0)
s=d.at=j.a9(0,1)}else s=d.at=d.as=2
k=d.as
k===$&&A.c()
if(k*s===1)d.y=B.ag
else if(d.f===8&&d.r===3)d.y=B.oN}break
case 5:if(B.a.E(d.f,8)===0)d.y=B.ag
s=d.r
if(s===4)d.w=3
else if(s===5)d.w=4
break
default:if(B.a.E(d.f,8)===0)d.y=B.ag
break}},
be(a3){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=this,a=null,a0=b.x,a1=a0===B.af,a2=a0===B.h
a0=b.f
if(a0===1)s=B.y
else if(a0===2)s=B.B
else{if(a0===4)a0=B.C
else if(a1&&a0===16)a0=B.E
else if(a1&&a0===32)a0=B.H
else if(a1&&a0===64)a0=B.P
else if(a2&&a0===8)a0=B.Q
else if(a2&&a0===16)a0=B.R
else if(a2&&a0===32)a0=B.S
else if(a0===16)a0=B.o
else a0=a0===32?B.I:B.f
s=a0}r=b.id!=null&&b.d===B.bk
q=r?3:b.w
a0=b.b
p=A.a8(a,a,s,0,B.i,b.c,a,0,q,a,s,a0,r)
if(r){a0=p.a
a0=a0==null?a:a0.gU()
a0.toString
o=b.id
n=o.length
m=n/3|0
l=b.k1
l===$&&A.c()
k=b.k2
k===$&&A.c()
j=b.k3
j===$&&A.c()
for(i=j,h=k,g=l,f=0;f<m;++f,++g,++h,++i){if(i>=n)break
if(!(g<n))return A.a(o,g)
l=o[g]
if(!(h<n))return A.a(o,h)
a0.bj(f,l,o[h],o[i])}}e=0
d=0
for(;;){a0=b.db
a0===$&&A.c()
if(!(e<a0))break
c=0
for(;;){a0=b.cy
a0===$&&A.c()
if(!(c<a0))break
b.jO(a3,p,c,e);++c;++d}++e}return p},
jO(b2,b3,b4,b5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0=this,b1=null
if(b0.y===B.bh){b0.jw(b2,b3,b4,b5)
return}p=b0.cy
p===$&&A.c()
o=b5*p+b4
p=b0.CW
if(!(o>=0&&o<p.length))return A.a(p,o)
b2.d=p[o]
p=b0.ay
n=b4*p
m=b0.ch
l=b5*m
k=b0.cx
if(!(o<k.length))return A.a(k,o)
s=k[o]
j=p*m*b0.r
p=b0.f
m=p===16
if(m)j*=2
else if(p===32)j*=4
r=null
if(p===8||m||p===32||p===64){p=b0.e
if(p===1)r=b2
else if(p===5){r=A.B(new Uint8Array(j),!1,b1,0)
q=A.qd()
try{q.hB(A.u(b2,s,0),r.a)}catch(i){}if(b0.Q===2)for(h=0;h<b0.ch;++h){g=b0.r
p=b0.ay
f=g*(h*p+1)
e=p*g
for(;g<e;++g){p=r
m=J.e(p.a,p.d+f)
k=r
d=b0.r
d=J.e(k.a,k.d+(f-d))
J.J(p.a,p.d+f,m+d);++f}}}else if(p===32773){r=A.B(new Uint8Array(j),!1,b1,0)
b0.fA(b2,j,r.a)}else if(p===32946)r=A.B(B.O.bz(b2.dc(0,0,s)),!1,b1,0)
else if(p===8)r=A.B(B.O.bz(b2.dc(0,0,s)),!1,b1,0)
else if(p===6||p===7){b0.kq(new A.iZ().be(t.D.a(b2.dc(0,0,s))),b3,n,l,b0.ay,b0.ch)
return}else throw A.d(A.r("Unsupported Compression Type: "+p))
c=A.i([0,0,0],t.t)
for(b=l,a=0;a<b0.ch;++a,++b)for(a0=n,a1=0;a1<b0.ay;++a1,++a0){p=r
if(p.d>=p.c||a0>=b0.b||b>=b0.c)break
p=b0.r
if(p===1){p=b0.x
if(p===B.af){p=b0.f
if(p===32){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.cN()
if(0>=p.length)return A.a(p,0)
a2=p[0]}else if(p===64)a2=r.e0()
else if(p===16){p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a2=m[p]}else a2=0
if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.aS(a0,b,a2)}}else{m=b0.f
if(m===8)if(p===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a2=p[0]}else{p=r
a2=J.e(p.a,p.d++)}else if(m===16)if(p===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a2=p[0]}else a2=r.p()
else if(m===32)if(p===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a2=p[0]}else a2=r.m()
else a2=0
if(b0.d===B.bi){p=b3.a
a3=p==null?b1:p.gH()
a2=(a3==null?0:a3)-a2}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.aS(a0,b,a2)}}}else if(p===2){p=b0.f
if(p===8){if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a4=p[0]}else{p=r
a4=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else{p=r
a5=J.e(p.a,p.d++)}}else if(p===16){if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a4=p[0]}else a4=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else a5=r.p()}else if(p===32){if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a4=p[0]}else a4=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else a5=r.m()}else{a4=0
a5=0}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.a5(a0,b,a4,a5,0)}}else if(p===3){p=b0.x
if(p===B.af){p=b0.f
if(p===32){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.cN()
if(0>=p.length)return A.a(p,0)
a6=p[0]
m[0]=r.m()
a7=p[0]
m[0]=r.m()
a8=p[0]}else{a7=0
a8=0
if(p===64)a6=r.e0()
else if(p===16){p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a6=m[p]
p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a7=m[p]
p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a8=m[p]}else a6=0}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.a5(a0,b,a6,a7,a8)}}else{m=b0.f
if(m===8){if(p===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else{p=r
a6=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else{p=r
a7=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else{p=r
a8=J.e(p.a,p.d++)}}else if(m===16){if(p===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else a6=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else a7=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else a8=r.p()}else if(m===32){if(p===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else a6=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else a7=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else a8=r.m()}else{a6=0
a7=0
a8=0}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.a5(a0,b,a6,a7,a8)}}}else if(p>=4)if(b0.x===B.af){p=b0.f
if(p===32){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.cN()
if(0>=p.length)return A.a(p,0)
a6=p[0]
m[0]=r.m()
a7=p[0]
m[0]=r.m()
a8=p[0]
m[0]=r.m()
a9=p[0]}else{a7=0
a8=0
a9=0
if(p===64)a6=r.e0()
else if(p===16){p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a6=m[p]
p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a7=m[p]
p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a8=m[p]
p=r.p()
m=$.a1
m=m!=null?m:A.ab()
if(!(p<m.length))return A.a(m,p)
a9=m[p]}else a6=0}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.aB(a0,b,a6,a7,a8,a9)}}else{p=b3.a
a5=p==null?b1:p.gH()
if(a5==null)a5=0
p=b0.f
if(p===8){if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else{p=r
a6=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else{p=r
a7=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else{p=r
a8=J.e(p.a,p.d++)}if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a9=p[0]}else{p=r
a9=J.e(p.a,p.d++)}if(b0.r===5)if(b0.x===B.h){p=r
p=J.e(p.a,p.d++)
m=$.aS()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b3()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else{p=r
a5=J.e(p.a,p.d++)}}else if(p===16){if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else a6=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else a7=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else a8=r.p()
if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a9=p[0]}else a9=r.p()
if(b0.r===5)if(b0.x===B.h){p=r.p()
m=$.aR()
m.$flags&2&&A.b(m)
m[0]=p
p=$.b2()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else a5=r.p()}else if(p===32){if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a6=p[0]}else a6=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a7=p[0]}else a7=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a8=p[0]}else a8=r.m()
if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a9=p[0]}else a9=r.m()
if(b0.r===5)if(b0.x===B.h){p=r.m()
m=$.W()
m.$flags&2&&A.b(m)
m[0]=p
p=$.ao()
if(0>=p.length)return A.a(p,0)
a5=p[0]}else a5=r.m()}else{a6=0
a7=0
a8=0
a9=0}if(b0.d===B.dc){A.rq(a6,a7,a8,a9,c)
a6=c[0]
a7=c[1]
a8=c[2]
a9=a5}if(a0<b0.b&&b<b0.c){p=b3.a
if(p!=null)p.aB(a0,b,a6,a7,a8,a9)}}}}else throw A.d(A.r("Unsupported bitsPerSample: "+p))},
kq(a,b,c,d,e,f){var s,r,q,p
for(s=0;s<f;++s)for(r=s+d,q=0;q<e;++q){p=a.a
p=p==null?null:p.ag(q,s,null)
if(p==null)p=new A.ap()
b.e6(q+c,r,p)}},
jw(a5,a6,a7,a8){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=this,a3=null,a4=a2.cy
a4===$&&A.c()
r=a8*a4+a7
a4=a2.CW
if(!(r>=0&&r<a4.length))return A.a(a4,r)
a5.d=a4[r]
a4=a2.ay
q=a7*a4
p=a2.ch
o=a8*p
n=a2.cx
if(!(r<n.length))return A.a(n,r)
m=n[r]
s=null
n=a2.e
if(n===32773){l=B.a.E(a4,8)===0?B.a.F(a4,8)*p:(B.a.F(a4,8)+1)*p
s=A.B(new Uint8Array(a4*p),!1,a3,0)
a2.fA(a5,l,s.a)}else if(n===5){s=A.B(new Uint8Array(a4*p),!1,a3,0)
A.qd().hB(A.u(a5,m,0),s.a)
if(a2.Q===2)for(k=0;k<a2.c;++k){j=a2.r
i=j*(k*a2.b+1)
for(;j<a2.b*a2.r;++j){a4=s
p=J.e(a4.a,a4.d+i)
n=s
h=a2.r
h=J.e(n.a,n.d+(i-h))
J.J(a4.a,a4.d+i,p+h);++i}}}else if(n===2){s=A.B(new Uint8Array(a4*p),!1,a3,0)
try{A.oO(a2.dy,a2.ay,a2.ch).lu(s,a5,0,a2.ch)}catch(g){}}else if(n===3){s=A.B(new Uint8Array(a4*p),!1,a3,0)
try{A.oO(a2.dy,a2.ay,a2.ch).lv(s,a5,0,a2.ch,a2.fr)}catch(g){}}else if(n===4){s=A.B(new Uint8Array(a4*p),!1,a3,0)
try{A.oO(a2.dy,a2.ay,a2.ch).lG(s,a5,0,a2.ch,a2.fx)}catch(g){}}else if(n===8)s=A.B(B.O.bz(a5.dc(0,0,m)),!1,a3,0)
else if(n===32946)s=A.B(B.O.bz(a5.dc(0,0,m)),!1,a3,0)
else if(n===1)s=a5
else throw A.d(A.r("Unsupported Compression Type: "+n))
f=new A.m1(s)
e=a6.gH()
a4=a2.z
d=a4?e:0
c=a4?0:e
for(b=o,a=0;a<a2.ch;++a,++b){for(a0=q,a1=0;a1<a2.ay;++a1,++a0){a4=a6.a
p=a4==null
n=p?a3:a4.b
if(b<(n==null?0:n)){a4=p?a3:a4.a
a4=a0>=(a4==null?0:a4)}else a4=!0
if(a4)break
a4=f.al(1)
p=a6.a
if(a4===0){if(p!=null)p.a5(a0,b,d,0,0)}else if(p!=null)p.a5(a0,b,c,0,0)}f.c=0}},
fA(a,b,c){var s,r,q,p,o,n,m,l,k,j
t.L.a(c)
for(s=J.aM(c),r=0,q=0;q<b;){p=r+1
o=J.e(a.a,a.d+r)
n=$.aS()
n.$flags&2&&A.b(n)
n[0]=o
o=$.b3()
if(0>=o.length)return A.a(o,0)
m=o[0]
if(m>=0&&m<=127)for(o=m+1,r=p,l=0;l<o;++l,q=k,r=p){k=q+1
p=r+1
s.h(c,q,J.e(a.a,a.d+r))}else{o=m<=-1&&m>=-127
r=p+1
if(o){j=J.e(a.a,a.d+p)
for(o=-m+1,l=0;l<o;++l,q=k){k=q+1
s.h(c,q,j)}}}}},
dJ(a,b){var s=this.a
if(!s.W(a))return b
s=s.i(0,a).br()
s=s==null?null:s.j(0)
return s==null?0:s},
cw(a){return this.dJ(a,0)},
dK(a){var s,r=this.a
if(!r.W(a))return null
s=r.i(0,a)
r=s.br()
r.toString
return A.qb(s.c,r.gbR(r),t.p)}}
A.dH.prototype={
a4(){return"TiffFormat."+this.b}}
A.aq.prototype={
a4(){return"TiffPhotometricType."+this.b}}
A.bu.prototype={
a4(){return"TiffImageType."+this.b}}
A.jL.prototype={$iV:1}
A.ly.prototype={
hB(a,b){var s,r,q,p,o,n,m,l,k=this
t.L.a(b)
k.r=b
s=J.bn(b)
k.w=0
r=t.D.a(a.a)
k.e=r
q=k.f=r.length
k.b=a.d
if(0>=q)return A.a(r,0)
if(r[0]===0){if(1>=q)return A.a(r,1)
r=r[1]===1}else r=!1
if(r)throw A.d(A.r("Invalid LZW Data"))
k.fV()
k.d=k.c=0
p=k.es()
r=k.x
o=0
for(;;){if(!(p!==257&&k.w<s))break
if(p===256){k.fV()
p=k.es()
k.as=0
if(p===257)break
J.J(k.r,k.w++,p)
o=p}else{q=k.Q
q.toString
if(p<q){k.fQ(p)
q=k.as
q===$&&A.c()
n=q-1
for(;n>=0;--n){q=k.r
m=k.w++
if(!(n<4096))return A.a(r,n)
J.J(q,m,r[n])}q=k.as-1
if(!(q>=0&&q<4096))return A.a(r,q)
k.fh(o,r[q])}else{k.fQ(o)
q=k.as
q===$&&A.c()
n=q-1
for(;n>=0;--n){q=k.r
m=k.w++
if(!(n<4096))return A.a(r,n)
J.J(q,m,r[n])}q=k.r
m=k.w++
l=k.as-1
if(!(l>=0&&l<4096))return A.a(r,l)
J.J(q,m,r[l])
l=k.as-1
if(!(l>=0&&l<4096))return A.a(r,l)
k.fh(o,r[l])}o=p}p=k.es()}},
fh(a,b){var s,r=this,q=r.y
q===$&&A.c()
s=r.Q
s.toString
q.$flags&2&&A.b(q)
if(!(s<4096))return A.a(q,s)
q[s]=b
q=r.z
q===$&&A.c()
q.$flags&2&&A.b(q)
q[s]=a
s=r.Q=s+1
if(s===511)r.a=10
else if(s===1023)r.a=11
else if(s===2047)r.a=12},
fQ(a){var s,r,q,p,o,n,m,l=this
l.as=0
s=l.x
l.as=1
r=l.y
r===$&&A.c()
if(!(a<4096))return A.a(r,a)
q=r[a]
s.$flags&2&&A.b(s)
s[0]=q
q=l.z
q===$&&A.c()
p=q[a]
for(o=1;p!==4098;o=n){n=o+1
l.as=n
if(!(p>=0&&p<4096))return A.a(r,p)
m=r[p]
if(!(o<4096))return A.a(s,o)
s[o]=m
p=q[p]}},
es(){var s,r,q,p,o=this,n=o.b,m=o.f
m===$&&A.c()
if(n>=m)return 257
for(;s=o.d,r=o.a,s<r;n=p){if(n>=m)return 257
r=o.c
q=o.e
q===$&&A.c()
p=n+1
o.b=p
if(!(n>=0&&n<q.length))return A.a(q,n)
o.c=(r<<8>>>0)+q[n]>>>0
o.d=s+8}n=s-r
o.d=n
n=B.a.X(o.c,n)
r-=9
if(!(r>=0&&r<4))return A.a(B.c2,r)
return n&B.c2[r]},
fV(){var s,r,q=this
q.y=new Uint8Array(4096)
s=new Uint32Array(4096)
q.z=s
B.l.a_(s,0,4096,4098)
for(s=q.y,r=0;r<256;++r){s.$flags&2&&A.b(s)
s[r]=r}q.a=9
q.Q=258}}
A.m2.prototype={
ap(a){var s,r,q=this.a
if(q==null)return null
q=q.f
if(!(a<q.length))return A.a(q,a)
q=q[a]
s=this.c
s===$&&A.c()
r=q.be(s)
return r},
b6(a,b){var s,r,q,p=this,o=null,n=A.B(a,!1,o,0)
p.c=n
n=p.a=p.h4(n)
if(n==null)return o
s=n.f.length
r=p.ap(0)
if(r==null)return o
r.e=A.oc(A.B(a,!1,o,0))
r.w=B.bD
for(q=1;q<s;++q)r.bJ(p.ap(q))
return r},
h4(a){var s,r,q,p,o,n,m,l,k,j,i=null,h=A.i([],t.fZ),g=new A.jL(h),f=a.p()
if(f!==18761&&f!==19789)return i
if(f===19789)a.e=!0
else a.e=!1
q=a.p()
g.d=q
if(q!==42)return i
p=a.m()
o=A.u(a,i,0)
o.d=p
s=o
for(q=t.p,n=t.e8;p!==0;){r=null
try{m=new A.jK(A.C(q,n),B.bj,B.da,B.oO)
m.iS(s)
r=m
l=r
if(!(l.b!==0&&l.c!==0))break}catch(k){break}B.b.t(h,r)
l=h.length
if(l===1){if(0>=l)return A.a(h,0)
j=h[0]
g.a=j.b
if(0>=l)return A.a(h,0)
g.b=j.c}p=s.m()
if(p!==0)s.d=p}return h.length!==0?g:i}}
A.m9.prototype={
cY(){var s,r=this.a,q=r.bs()
if((q&1)!==0)return!1
if((q>>>1&7)>3)return!1
if((q>>>4&1)===0)return!1
this.f.d=q>>>5
if(r.bs()!==2752925)return!1
s=this.b
s.a=r.p()
s.b=r.p()
return!0},
bW(){var s,r,q,p,o=this,n=null
if(!o.ki())return n
s=o.b
r=s.a
o.d=A.a8(n,n,B.f,0,B.i,s.b,n,0,4,n,B.f,r,!1)
o.kn()
if(!o.kw())return n
r=s.w
if(r.length!==0){q=A.B(new A.bC(r),!1,n,0)
r=o.d
r.toString
r.e=A.oc(q)}p=s.r
if(p!=null)o.d.c=new A.c3("",B.ao,p)
return o.d},
ki(){var s,r,q,p,o=this
if(!o.cY())return!1
o.fr=A.vc()
for(s=o.dy,r=0;r<4;++r){q=new Int32Array(2)
p=new Int32Array(2)
B.b.h(s,r,new A.jT(q,p,new Int32Array(2)))}o.y=o.Q=0
s=o.b
q=s.a
o.z=q
s=s.b
o.as=s
o.at=q+15>>>4
o.ax=s+15>>>4
o.k1=0
s=o.a
q=o.f
p=q.d
p===$&&A.c()
p=A.qB(s.az(p))
o.c=p
s.d+=q.d
p.a0(1)
o.c.a0(1)
o.kC(o.x,o.fr)
o.kv()
if(!o.ky(s))return!1
o.kA()
o.c.a0(1)
o.kz()
return!0},
kC(a,b){var s,r,q,p=this,o=p.c
o===$&&A.c()
o=o.a0(1)!==0
a.a=o
if(o){a.b=p.c.a0(1)!==0
if(p.c.a0(1)!==0){a.c=p.c.a0(1)!==0
for(o=a.d,s=0;s<4;++s){if(p.c.a0(1)!==0){r=p.c
q=r.a0(7)
r=r.a0(1)===1?-q:q}else r=0
o.$flags&2&&A.b(o)
o[s]=r}for(o=a.e,s=0;s<4;++s){if(p.c.a0(1)!==0){r=p.c
q=r.a0(6)
r=r.a0(1)===1?-q:q}else r=0
o.$flags&2&&A.b(o)
o[s]=r}}if(a.b)for(s=0;s<3;++s){o=b.a
r=p.c.a0(1)!==0?p.c.a0(8):255
o.$flags&2&&A.b(o)
o[s]=r}}else a.b=!1
return!0},
kv(){var s,r,q,p=this,o=p.w,n=p.c
n===$&&A.c()
o.a=n.a0(1)!==0
o.b=p.c.a0(6)
o.c=p.c.a0(3)
n=p.c.a0(1)!==0
o.d=n
if(n)if(p.c.a0(1)!==0){for(n=o.e,s=0;s<4;++s)if(p.c.a0(1)!==0){r=p.c
q=r.a0(6)
r=r.a0(1)===1?-q:q
n.$flags&2&&A.b(n)
n[s]=r}for(n=o.f,s=0;s<4;++s)if(p.c.a0(1)!==0){r=p.c
q=r.a0(6)
r=r.a0(1)===1?-q:q
n.$flags&2&&A.b(n)
n[s]=r}}if(o.b===0)n=0
else n=o.a?1:2
p.aL=n
return!0},
ky(a){var s,r,q,p,o,n,m,l=a.c-a.d,k=this.c
k===$&&A.c()
k=B.a.N(1,k.a0(2))
this.cy=k
s=k-1
r=s*3
if(l<r)return!1
for(k=this.db,q=0,p=0;p<s;++p,r=n){o=a.dn(3,q)
n=r+((J.e(o.a,o.d)|J.e(o.a,o.d+1)<<8|J.e(o.a,o.d+2)<<16)>>>0)
if(n>l)n=l
m=new A.hr(a.ca(n-r,r))
m.b=254
m.c=0
m.d=-8
B.b.h(k,p,m)
q+=3}B.b.h(k,s,A.qB(a.ca(l-r,a.d-a.b+r)))
return r<l},
kA(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=f.c
e===$&&A.c()
s=e.a0(7)
r=f.c.a0(1)!==0?f.c.cJ(4):0
q=f.c.a0(1)!==0?f.c.cJ(4):0
p=f.c.a0(1)!==0?f.c.cJ(4):0
o=f.c.a0(1)!==0?f.c.cJ(4):0
n=f.c.a0(1)!==0?f.c.cJ(4):0
m=f.x
for(e=f.dy,l=m.d,k=0;k<4;++k){if(m.a){j=l[k]
if(!m.c)j+=s}else{if(k>0){i=e[0]
if(!(k>=0&&k<4))return A.a(e,k)
e[k]=i
continue}j=s}h=e[k]
i=h.a
g=j+r
if(g<0)g=0
else if(g>127)g=127
g=B.b6[g]
i.$flags&2&&A.b(i)
i[0]=g
if(j<0)g=0
else g=j>127?127:j
i[1]=B.b7[g]
g=h.b
i=j+q
if(i<0)i=0
else if(i>127)i=127
i=B.b6[i]
g.$flags&2&&A.b(g)
g[0]=i*2
i=j+p
if(i<0)i=0
else if(i>127)i=127
g[1]=B.b7[i]*101581>>>16
if(g[1]<8)g[1]=8
i=h.c
g=j+o
if(g<0)g=0
else if(g>117)g=117
g=B.b6[g]
i.$flags&2&&A.b(i)
i[0]=g
g=j+n
if(g<0)g=0
else if(g>127)g=127
i[1]=B.b7[g]}},
kz(){var s,r,q,p,o,n,m=this,l=m.fr
for(s=0;s<4;++s)for(r=0;r<8;++r)for(q=0;q<3;++q)for(p=0;p<11;++p){o=m.c
o===$&&A.c()
n=o.ab(B.mP[s][r][q][p])!==0?m.c.a0(8):B.hK[s][r][q][p]
o=l.b
if(!(s<o.length))return A.a(o,s)
o=o[s]
if(!(r<o.length))return A.a(o,r)
o=o[r].a
if(!(q<o.length))return A.a(o,q)
o=o[q]
o.$flags&2&&A.b(o)
o[p]=n}o=m.c
o===$&&A.c()
o=o.a0(1)!==0
m.fx=o
if(o)m.fy=m.c.a0(8)},
kF(){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=g.aL
f.toString
if(f>0){s=g.w
for(f=s.e,r=s.f,q=g.x,p=q.e,o=0;o<4;++o){if(q.a){n=p[o]
if(!q.c){m=s.b
m.toString
n+=m}}else n=s.b
for(l=0;l<=1;++l){m=g.bN
m===$&&A.c()
if(!(o<m.length))return A.a(m,o)
k=m[o][l]
m=s.d
m===$&&A.c()
if(m){n.toString
j=n+f[0]
if(l!==0)j+=r[0]}else j=n
j.toString
if(j<0)j=0
else if(j>63)j=63
if(j>0){m=s.c
m===$&&A.c()
if(m>0){i=m>4?B.a.k(j,2):B.a.k(j,1)
h=9-m
if(i>h)i=h}else i=j
if(i<1)i=1
k.b=i
k.a=2*j+i
if(j>=40)m=2
else m=j>=15?1:0
k.d=m}else k.a=0
k.c=l!==0}}}},
kn(){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=h.b,e=f.at
if(e!=null)h.bX=e
s=J.aN(4,t.jz)
for(e=t.by,r=0;r<4;++r)s[r]=A.i([new A.ch(),new A.ch()],e)
h.bN=t.cc.a(s)
e=h.at
e.toString
s=J.aN(e,t.ij)
for(q=0;q<e;++q){p=new Uint8Array(16)
o=new Uint8Array(8)
s[q]=new A.hv(p,o,new Uint8Array(8))}h.k2=t.f4.a(s)
h.ok=new Uint8Array(832)
e=h.at
e.toString
h.go=new Uint8Array(4*e)
p=h.p4=16*e
e=8*e
h.R8=e
o=h.aL
o.toString
if(!(o<3))return A.a(B.X,o)
n=B.X[o]
m=n*p
l=(n/2|0)*e
h.p1=A.B(new Uint8Array(16*p+m),!1,g,m)
e=h.R8
e.toString
h.p2=A.B(new Uint8Array(8*e+l),!1,g,l)
e=h.R8
e.toString
h.p3=A.B(new Uint8Array(8*e+l),!1,g,l)
e=f.a
h.RG=A.B(new Uint8Array(e),!1,g,0)
k=f.a+1>>>1
h.rx=A.B(new Uint8Array(k),!1,g,0)
h.ry=A.B(new Uint8Array(k),!1,g,0)
f=h.aL
f.toString
if(!(f<3))return A.a(B.X,f)
j=B.X[f]
if(f===2)h.ch=h.ay=0
else{f=B.a.F(h.y-j,16)
h.ay=f
e=B.a.F(h.Q-j,16)
h.ch=e
if(f<0)h.ay=0
if(e<0)h.ch=0}f=B.a.F(h.as+15+j,16)
h.cx=f
e=B.a.F(h.z+15+j,16)
h.CW=e
p=h.at
p.toString
if(e>p)h.CW=p
e=h.ax
e.toString
if(f>e)h.cx=e
i=p+1
s=J.aN(i,t.f_)
for(q=0;q<i;++q)s[q]=new A.ht()
h.k3=t.jt.a(s)
f=h.at
f.toString
s=J.aN(f,t.h2)
for(q=0;q<f;++q){e=new Int16Array(384)
s[q]=new A.hu(e,new Uint8Array(16))}h.bM=t.as.a(s)
f=h.at
f.toString
h.k4=t.kb.a(A.S(f,g,!1,t.fA))
h.kF()
A.uD()
h.e=new A.ma()
return!0},
kw(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this
e.y2=0
s=e.id
r=e.x
q=e.db
p=0
for(;;){o=e.cx
o.toString
if(!(p<o))break
o=e.cy
o===$&&A.c()
o=(p&o-1)>>>0
if(!(o>=0&&o<8))return A.a(q,o)
n=q[o]
for(;;){p=e.y1
o=e.at
o.toString
if(!(p<o))break
o=e.k3
o===$&&A.c()
m=o.length
if(0>=m)return A.a(o,0)
l=o[0]
k=1+p
if(!(k<m))return A.a(o,k)
j=o[k]
k=e.bM
k===$&&A.c()
if(!(p<k.length))return A.a(k,p)
i=k[p]
if(r.b){p=e.c
p===$&&A.c()
p=p.ab(e.fr.a[0])
o=e.c
m=e.fr
e.k1=p===0?o.ab(m.a[1]):2+o.ab(m.a[2])}p=e.fx
p===$&&A.c()
if(p){p=e.c
p===$&&A.c()
o=e.fy
o===$&&A.c()
h=p.ab(o)!==0}else h=!1
e.kx()
if(!h)h=e.kB(j,n)
else{l.a=j.a=0
p=i.b
p===$&&A.c()
if(!p)l.b=j.b=0
i.f=i.e=0}p=e.aL
p.toString
if(p>0){p=e.k4
p===$&&A.c()
o=e.y1
m=e.bN
m===$&&A.c()
k=e.k1
k===$&&A.c()
if(!(k<m.length))return A.a(m,k)
k=m[k]
m=i.b
m===$&&A.c()
B.b.h(p,o,k[m?1:0])
p=e.k4
o=e.y1
if(!(o<p.length))return A.a(p,o)
g=p[o]
g.c=g.c||!h}++e.y1}p=e.k3
p===$&&A.c()
if(0>=p.length)return A.a(p,0)
p=p[0]
p.b=p.a=0
B.d.a_(s,0,4,0)
e.y1=0
e.l8()
p=e.aL
p.toString
f=!1
if(p>0){p=e.y2
o=e.ch
o===$&&A.c()
if(p>=o){o=e.cx
o.toString
o=p<=o
f=o}}if(!e.ke(f))return!1
p=++e.y2}return!0},
l8(){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4=this,a5=null,a6=a4.y2,a7=a4.ok
a7===$&&A.c()
s=A.B(a7,!1,a5,40)
r=A.B(a4.ok,!1,a5,584)
q=A.B(a4.ok,!1,a5,600)
a7=a6>0
p=0
for(;;){o=a4.at
o.toString
if(!(p<o))break
o=a4.bM
o===$&&A.c()
if(!(p<o.length))return A.a(o,p)
n=o[p]
if(p>0){for(m=-1;m<16;++m){o=m*32
s.bq(o-4,4,s,o+12)}for(m=-1;m<8;++m){o=m*32
l=o-4
o+=4
r.bq(l,4,r,o)
q.bq(l,4,q,o)}}else{for(m=0;m<16;++m)J.J(s.a,s.d+(m*32-1),129)
for(m=0;m<8;++m){o=m*32-1
J.J(r.a,r.d+o,129)
J.J(q.a,q.d+o,129)}if(a7){J.J(q.a,q.d+-33,129)
J.J(r.a,r.d+-33,129)
J.J(s.a,s.d+-33,129)}}o=a4.k2
o===$&&A.c()
if(!(p<o.length))return A.a(o,p)
k=o[p]
j=n.a
i=n.e
if(a7){s.c7(-32,16,k.a)
r.c7(-32,8,k.b)
q.c7(-32,8,k.c)}else if(p===0){o=s.a
l=s.d+-33
J.bQ(o,l,l+21,127)
l=r.a
o=r.d+-33
J.bQ(l,o,o+9,127)
o=q.a
l=q.d+-33
J.bQ(o,l,l+9,127)}o=n.b
o===$&&A.c()
if(o){h=A.u(s,a5,-16)
g=h.dd()
if(a7){o=a4.at
o.toString
if(p>=o-1){o=k.a[15]
l=h.a
f=h.d
J.bQ(l,f,f+4,o)}else{o=a4.k2
l=p+1
if(!(l<o.length))return A.a(o,l)
h.c7(0,4,o[l].a)}}o=g.length
if(0>=o)return A.a(g,0)
e=g[0]
g.$flags&2&&A.b(g)
if(96>=o)return A.a(g,96)
g[96]=e
g[64]=e
g[32]=e
for(o=n.c,d=0;d<16;++d,i=i<<2>>>0){c=A.u(s,a5,B.cM[d])
l=o[d]
if(!(l<10))return A.a(B.cu,l)
B.cu[l].$1(c)
i.toString
l=d*16
a4.fG(i,new A.ay(j,l,Math.min(384,384),l,!1),c)}}else{o=A.qD(p,a6,n.c[0])
o.toString
if(!(o<7))return A.a(B.cL,o)
B.cL[o].$1(s)
if(i!==0)for(d=0;d<16;++d,i=i<<2>>>0){c=A.u(s,a5,B.cM[d])
i.toString
o=d*16
a4.fG(i,new A.ay(j,o,Math.min(384,384),o,!1),c)}}o=n.f
o===$&&A.c()
l=A.qD(p,a6,n.d)
l.toString
if(!(l<7))return A.a(B.b9,l)
B.b9[l].$1(r)
B.b9[l].$1(q)
l=Math.min(384,384)
b=new A.ay(j,256,l,256,!1)
if((o&255)!==0){f=a4.e
if((o&170)!==0){f===$&&A.c()
f.bS(b,r)
f.bS(A.u(b,a5,16),A.u(r,a5,4))
a=A.u(b,a5,32)
a0=A.u(r,a5,128)
f.bS(a,a0)
f.bS(A.u(a,a5,16),A.u(a0,a5,4))}else{f===$&&A.c()
f.i2(b,r)}}a1=new A.ay(j,320,l,320,!1)
o=o>>>8
if((o&255)!==0){l=a4.e
if((o&170)!==0){l===$&&A.c()
l.bS(a1,q)
l.bS(A.u(a1,a5,16),A.u(q,a5,4))
o=A.u(a1,a5,32)
f=A.u(q,a5,128)
l.bS(o,f)
l.bS(A.u(o,a5,16),A.u(f,a5,4))}else{l===$&&A.c()
l.i2(a1,q)}}o=a4.ax
o.toString
if(a6<o-1){B.d.a1(k.a,0,16,s.a2(),480)
B.d.a1(k.b,0,8,r.a2(),224)
B.d.a1(k.c,0,8,q.a2(),224)}a2=p*16
a3=p*8
for(m=0;m<16;++m){o=a4.p4
o.toString
l=a4.p1
l===$&&A.c()
l.bq(a2+m*o,16,s,m*32)}for(m=0;m<8;++m){o=a4.R8
o.toString
l=a4.p2
l===$&&A.c()
f=m*32
l.bq(a3+m*o,8,r,f)
o=a4.R8
o.toString
l=a4.p3
l===$&&A.c()
l.bq(a3+m*o,8,q,f)}++p}},
fG(a,b,c){var s,r,q,p,o,n
switch(a>>>30){case 3:s=this.e
s===$&&A.c()
s.ml(b,c,!1)
break
case 2:this.e===$&&A.c()
r=J.e(b.a,b.d)+4
q=B.a.a6(B.a.k(J.e(b.a,b.d+4)*35468,16),32)
p=B.a.a6(B.a.k(J.e(b.a,b.d+4)*85627,16),32)
o=B.a.a6(B.a.k(J.e(b.a,b.d+1)*35468,16),32)
n=B.a.a6(B.a.k(J.e(b.a,b.d+1)*85627,16),32)
A.mc(c,0,r+p,n,o)
A.mc(c,1,r+q,n,o)
A.mc(c,2,r-q,n,o)
A.mc(c,3,r-p,n,o)
break
case 1:s=this.e
s===$&&A.c()
s.de(b,c)
break
default:break}},
k_(a,b){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=h.p4,e=h.k4
e===$&&A.c()
if(!(a>=0&&a<e.length))return A.a(e,a)
e=e[a]
e.toString
s=h.p1
s===$&&A.c()
r=A.u(s,g,a*16)
q=e.b
p=e.a
if(p===0)return
if(h.aL===1){if(a>0){s=h.e
s===$&&A.c()
f.toString
s.f6(r,f,p+4)}if(e.c){s=h.e
s===$&&A.c()
f.toString
s.is(r,f,p)}if(b>0){s=h.e
s===$&&A.c()
f.toString
s.f7(r,f,p+4)}if(e.c){e=h.e
e===$&&A.c()
f.toString
e.it(r,f,p)}}else{o=h.R8
s=h.p2
s===$&&A.c()
n=a*8
m=A.u(s,g,n)
s=h.p3
s===$&&A.c()
l=A.u(s,g,n)
k=e.d
if(a>0){s=h.e
s===$&&A.c()
f.toString
n=p+4
s.ct(r,1,f,16,n,q,k)
o.toString
s.ct(m,1,o,8,n,q,k)
s.ct(l,1,o,8,n,q,k)}if(e.c){s=h.e
s===$&&A.c()
f.toString
s.lQ(r,f,p,q,k)
o.toString
j=A.u(m,g,4)
i=A.u(l,g,4)
s.cs(j,1,o,8,p,q,k)
s.cs(i,1,o,8,p,q,k)}if(b>0){s=h.e
s===$&&A.c()
f.toString
n=p+4
s.ct(r,f,1,16,n,q,k)
o.toString
s.ct(m,o,1,8,n,q,k)
s.ct(l,o,1,8,n,q,k)}if(e.c){e=h.e
e===$&&A.c()
f.toString
e.mp(r,f,p,q,k)
o.toString
s=4*o
j=A.u(m,g,s)
i=A.u(l,g,s)
e.cs(j,o,1,8,p,q,k)
e.cs(i,o,1,8,p,q,k)}}},
kd(){var s,r=this,q=r.ay
q===$&&A.c()
s=q
for(;;){q=r.CW
q.toString
if(!(s<q))break
r.k_(s,r.y2);++s}},
ke(a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this,a0=null,a1=a.aL
a1.toString
if(!(a1<3))return A.a(B.X,a1)
s=B.X[a1]
a1=a.p4
a1.toString
r=s*a1
a1=a.R8
a1.toString
q=(s/2|0)*a1
a1=a.p1
a1===$&&A.c()
p=-r
o=A.u(a1,a0,p)
a1=a.p2
a1===$&&A.c()
n=-q
m=A.u(a1,a0,n)
a1=a.p3
a1===$&&A.c()
l=A.u(a1,a0,n)
k=a.y2
a1=a.cx
a1.toString
j=k*16
i=(k+1)*16
if(a2)a.kd()
if(k!==0){j-=s
a.to=A.u(o,a0,0)
a.x1=A.u(m,a0,0)
a.x2=A.u(l,a0,0)}else{a.to=A.u(a.p1,a0,0)
a.x1=A.u(a.p2,a0,0)
a.x2=A.u(a.p3,a0,0)}a1=k<a1-1
if(a1)i-=s
h=a.as
if(i>h)i=h
a.xr=null
if(a.bX!=null&&j<i){g=a.xr=a.jR(j,i-j)
if(g==null)return!1}else g=a0
f=a.Q
if(j<f){e=f-j
d=a.to
d===$&&A.c()
c=d.d
b=a.p4
b.toString
d.d=c+b*e
b=a.x1
b===$&&A.c()
c=b.d
d=a.R8
d.toString
d*=B.a.k(e,1)
b.d=c+d
c=a.x2
c===$&&A.c()
c.d+=d
if(g!=null)g.d=g.d+a.b.a*e
j=f}if(j<i){d=a.to
d===$&&A.c()
c=d.d
b=a.y
d.d=c+b
c=a.x1
c===$&&A.c()
d=b>>>1
c.d=c.d+d
c=a.x2
c===$&&A.c()
c.d+=d
if(g!=null)g.d+=b
a.kK(j-f,a.z-b,i-j)}if(a1){a1=a.p1
g=a.p4
g.toString
a1.bq(p,r,o,16*g)
g=a.p2
p=a.R8
p.toString
g.bq(n,q,m,8*p)
p=a.p3
g=a.R8
g.toString
p.bq(n,q,l,8*g)}return!0},
kK(a,b,c){if(b<=0||c<=0)return!1
this.k6(a,b,c)
this.k5(a,b,c)
return!0},
ee(a){var s
if((a&-4194304)>>>0===0)s=B.a.k(a,14)
else s=a<0?0:255
return s},
dO(a,b,c,d){var s=19077*a
d.h(0,0,this.ee(s+26149*c+-3644112))
d.h(0,1,this.ee(s-6419*b-13320*c+2229552))
d.h(0,2,this.ee(s+33050*b+-4527440))},
dN(a7,a8,a9,b0,b1,b2,b3,b4,b5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this,a0=null,a1=new A.ml(),a2=b5-1,a3=B.a.k(a2,1),a4=a1.$2(J.e(a9.a,a9.d),J.e(b0.a,b0.d)),a5=a1.$2(J.e(b1.a,b1.d),J.e(b2.a,b2.d)),a6=B.a.k(3*a4+a5+131074,2)
a.dO(J.e(a7.a,a7.d),a6&255,a6>>>16,b3)
b3.h(0,3,255)
s=a8!=null
if(s){a6=B.a.k(3*a5+a4+131074,2)
r=J.e(a8.a,a8.d)
b4.toString
a.dO(r,a6&255,a6>>>16,b4)
b4.h(0,3,255)}for(q=1;q<=a3;++q,a5=o,a4=p){p=a1.$2(J.e(a9.a,a9.d+q),J.e(b0.a,b0.d+q))
o=a1.$2(J.e(b1.a,b1.d+q),J.e(b2.a,b2.d+q))
n=a4+p+a5+o+524296
m=B.a.k(n+2*(p+a5),3)
l=B.a.k(n+2*(a4+o),3)
a6=B.a.k(m+a4,1)
k=B.a.k(l+p,1)
r=2*q
j=r-1
i=J.e(a7.a,a7.d+j)
h=a6&255
g=a6>>>16
f=j*4
e=A.u(b3,a0,f)
i=19077*i
d=i+26149*g+-3644112
if((d&-4194304)>>>0===0)c=B.a.k(d,14)
else c=d<0?0:255
J.J(e.a,e.d,c)
g=i-6419*h-13320*g+2229552
if((g&-4194304)>>>0===0)c=B.a.k(g,14)
else c=g<0?0:255
J.J(e.a,e.d+1,c)
i=i+33050*h+-4527440
if((i&-4194304)>>>0===0)c=B.a.k(i,14)
else c=i<0?0:255
J.J(e.a,e.d+2,c)
J.J(e.a,e.d+3,255)
i=J.e(a7.a,a7.d+r)
h=k&255
g=k>>>16
e=r*4
d=A.u(b3,a0,e)
i=19077*i
b=i+26149*g+-3644112
if((b&-4194304)>>>0===0)c=B.a.k(b,14)
else c=b<0?0:255
J.J(d.a,d.d,c)
g=i-6419*h-13320*g+2229552
if((g&-4194304)>>>0===0)c=B.a.k(g,14)
else c=g<0?0:255
J.J(d.a,d.d+1,c)
i=i+33050*h+-4527440
if((i&-4194304)>>>0===0)c=B.a.k(i,14)
else c=i<0?0:255
J.J(d.a,d.d+2,c)
J.J(d.a,d.d+3,255)
if(s){a6=B.a.k(l+a5,1)
k=B.a.k(m+o,1)
j=J.e(a8.a,a8.d+j)
i=a6&255
h=a6>>>16
b4.toString
f=A.u(b4,a0,f)
j=19077*j
g=j+26149*h+-3644112
if((g&-4194304)>>>0===0)c=B.a.k(g,14)
else c=g<0?0:255
J.J(f.a,f.d,c)
h=j-6419*i-13320*h+2229552
if((h&-4194304)>>>0===0)c=B.a.k(h,14)
else c=h<0?0:255
J.J(f.a,f.d+1,c)
j=j+33050*i+-4527440
if((j&-4194304)>>>0===0)c=B.a.k(j,14)
else c=j<0?0:255
J.J(f.a,f.d+2,c)
J.J(f.a,f.d+3,255)
r=J.e(a8.a,a8.d+r)
j=k&255
i=k>>>16
e=A.u(b4,a0,e)
r=19077*r
h=r+26149*i+-3644112
if((h&-4194304)>>>0===0)c=B.a.k(h,14)
else c=h<0?0:255
J.J(e.a,e.d,c)
i=r-6419*j-13320*i+2229552
if((i&-4194304)>>>0===0)c=B.a.k(i,14)
else c=i<0?0:255
J.J(e.a,e.d+1,c)
r=r+33050*j+-4527440
if((r&-4194304)>>>0===0)c=B.a.k(r,14)
else c=r<0?0:255
J.J(e.a,e.d+2,c)
J.J(e.a,e.d+3,255)}}if((b5&1)===0){a6=B.a.k(3*a4+a5+131074,2)
r=J.e(a7.a,a7.d+a2)
j=a2*4
i=A.u(b3,a0,j)
a.dO(r,a6&255,a6>>>16,i)
i.h(0,3,255)
if(s){a6=B.a.k(3*a5+a4+131074,2)
a2=J.e(a8.a,a8.d+a2)
b4.toString
j=A.u(b4,a0,j)
a.dO(a2,a6&255,a6>>>16,j)
j.h(0,3,255)}}},
k5(a,b,c){var s,r,q,p,o,n,m,l,k=this,j=k.xr
if(j==null)return
s=A.u(j,null,0)
if(a===0){r=c-1
q=a}else{q=a-1
s.d=s.d-k.b.a
r=c}j=k.Q
p=k.as
if(j+a+c===p)r=p-j-q
for(j=k.b,o=0;o<r;++o){for(p=o+q,n=0;n<b;++n){m=J.e(s.a,s.d+n)
l=k.d.a
l=l==null?null:l.ag(n,p,null);(l==null?new A.ap():l).sv(m)}s.d=s.d+j.a}},
k6(a,b,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null,e=g.b,d=A.B(J.U(g.d.gu(0),0,null),!1,f,a*e.a*4),c=g.to
c===$&&A.c()
s=A.u(c,f,0)
c=g.x1
c===$&&A.c()
r=A.u(c,f,0)
c=g.x2
c===$&&A.c()
q=A.u(c,f,0)
p=a+a0
o=B.a.k(b+1,1)
n=e.a*4
e=g.rx
e===$&&A.c()
m=A.u(e,f,0)
e=g.ry
e===$&&A.c()
l=A.u(e,f,0)
if(a===0){g.dN(s,f,r,q,r,q,d,f,b)
k=a0}else{e=g.RG
e===$&&A.c()
g.dN(e,s,m,l,r,q,A.u(d,f,-n),d,b)
k=a0+1}m.su(0,r.a)
l.su(0,q.a)
for(e=2*n,c=-n,j=a;j+=2,j<p;){m.d=r.d
l.d=q.d
i=r.d
h=g.R8
h.toString
r.d=i+h
q.d+=h
d.d+=e
h=s.d
i=g.p4
i.toString
s.d=h+2*i
g.dN(A.u(s,f,-i),s,m,l,r,q,A.u(d,f,c),d,b)}e=s.d
c=g.p4
c.toString
s.d=e+c
if(g.Q+p<g.as){e=g.RG
e===$&&A.c()
e.c7(0,b,s)
g.rx.c7(0,o,r)
g.ry.c7(0,o,q);--k}else if((p&1)===0)g.dN(s,f,r,q,r,q,A.u(d,f,n),f,b)
return k},
jR(a,b){var s,r,q,p,o,n,m,l,k,j=this,i=j.b,h=i.a,g=i.b
if(a<0||b<=0||a+b>g)return null
if(a===0){i=h*g
j.aQ=new Uint8Array(i)
s=j.bX
r=new A.mm(s,h,g)
q=s.K()
p=r.d=q&3
r.e=B.a.k(q,2)&3
r.f=B.a.k(q,4)&3
r.r=B.a.k(q,6)&3
if(r.ghN())if(p===0){if(s.c-s.d<i)r.r=1}else if(p===1){o=new A.eL(B.ah,A.i([],t.x))
o.a=h
o.b=g
i=A.i([],t.nK)
p=A.i([],t.ip)
n=new Uint32Array(2)
m=new A.jR(s,n)
n=m.e=J.U(B.l.gu(n),0,null)
l=s.K()
n.$flags&2&&A.b(n)
if(0>=n.length)return A.a(n,0)
n[0]=l
l=s.K()
n.$flags&2&&A.b(n)
if(1>=n.length)return A.a(n,1)
n[1]=l
l=s.K()
n.$flags&2&&A.b(n)
if(2>=n.length)return A.a(n,2)
n[2]=l
l=s.K()
n.$flags&2&&A.b(n)
if(3>=n.length)return A.a(n,3)
n[3]=l
l=s.K()
n.$flags&2&&A.b(n)
if(4>=n.length)return A.a(n,4)
n[4]=l
l=s.K()
n.$flags&2&&A.b(n)
if(5>=n.length)return A.a(n,5)
n[5]=l
l=s.K()
n.$flags&2&&A.b(n)
if(6>=n.length)return A.a(n,6)
n[6]=l
s=s.K()
n.$flags&2&&A.b(n)
if(7>=n.length)return A.a(n,7)
n[7]=s
m.b=!1
p=new A.iS(m,o,i,p)
p.dy=h
p.fr=g
r.x=p
p.cM(h,g,!0)
i=r.x
s=i.ch
p=s.length
if(p===1){if(0>=p)return A.a(s,0)
i=s[0].a===B.de&&i.kp()}else i=!1
if(i){r.y=!0
i=r.x
s=i.c
k=s.a*s.b
i.db=0
s=B.a.E(k,4)
s=new Uint8Array(k+(4-s))
i.cy=s
i.cx=J.aD(B.d.gu(s),0,null)}else{r.y=!1
r.x.fi(h)}}else r.r=1
j.cj=r}i=j.cj
if(i!=null)if(!i.w){s=j.aQ
s===$&&A.c()
if(!i.lt(a,b,s))return null}i=j.aQ
i===$&&A.c()
return A.B(i,!1,null,a*h)},
kB(a6,a7){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2=this,a3=a2.fr.b,a4=a2.dy,a5=a2.k1
a5===$&&A.c()
if(!(a5<4))return A.a(a4,a5)
s=a4[a5]
a5=a2.bM
a5===$&&A.c()
a4=a2.y1
if(!(a4<a5.length))return A.a(a5,a4)
r=a5[a4]
q=A.B(r.a,!1,null,0)
a4=a2.k3
a4===$&&A.c()
if(0>=a4.length)return A.a(a4,0)
p=a4[0]
q.m_(0,q.c-q.d,0)
a4=r.b
a4===$&&A.c()
if(!a4){o=A.B(new Int16Array(16),!1,null,0)
a4=a6.b
a5=p.b
if(1>=a3.length)return A.a(a3,1)
n=a2.eq(a7,a3[1],a4+a5,s.b,0,o)
a6.b=p.b=n>0?1:0
if(n>1)a2.lg(o,q)
else{m=B.a.k(J.e(o.a,o.d)+3,3)
for(l=0;l<256;l+=16)J.J(q.a,q.d+l,m)}k=a3[0]
j=1}else{if(3>=a3.length)return A.a(a3,3)
k=a3[3]
j=0}i=a6.a&15
h=p.a&15
for(g=0,f=0;f<4;++f){e=h&1
for(d=0,c=0;c<4;++c){n=a2.eq(a7,k,e+(i&1),s.a,j,q)
e=n>j?1:0
i=i>>>1|e<<7
a4=J.e(q.a,q.d)!==0?1:0
if(n>3)a4=3
else if(n>1)a4=2
d=d<<2|a4
q.d+=16}i=i>>>4
h=h>>>1|e<<7
g=(g<<8|d)>>>0}b=h>>>4
for(a4=a3.length,a=i,a0=0,a1=0;a1<4;a1+=2){a5=4+a1
i=B.a.Z(a6.a,a5)
h=B.a.Z(p.a,a5)
for(d=0,f=0;f<2;++f){e=h&1
for(c=0;c<2;++c){if(2>=a4)return A.a(a3,2)
n=a2.eq(a7,a3[2],e+(i&1),s.c,0,q)
e=n>0?1:0
i=i>>>1|e<<3
a5=J.e(q.a,q.d)!==0?1:0
if(n>3)a5=3
else if(n>1)a5=2
d=(d<<2|a5)>>>0
q.d+=16}i=i>>>2
h=h>>>1|e<<5}a0=(a0|B.a.N(d,4*a1))>>>0
a=(a|B.a.N(i<<4>>>0,a1))>>>0
b=(b|B.a.N(h&240,a1))>>>0}a6.a=a
p.a=b
r.e=g
r.f=a0
if((a0&43690)===0)s.toString
return(g|a0)>>>0===0},
lg(a,b){var s,r,q,p,o,n,m,l,k,j,i=new Int32Array(16)
for(s=0;s<4;++s){r=12+s
q=J.e(a.a,a.d+s)+J.e(a.a,a.d+r)
p=4+s
o=8+s
n=J.e(a.a,a.d+p)+J.e(a.a,a.d+o)
m=J.e(a.a,a.d+p)-J.e(a.a,a.d+o)
l=J.e(a.a,a.d+s)-J.e(a.a,a.d+r)
if(!(s<16))return A.a(i,s)
i[s]=q+n
if(!(o<16))return A.a(i,o)
i[o]=q-n
i[p]=l+m
if(!(r<16))return A.a(i,r)
i[r]=l-m}for(k=0,s=0;s<4;++s){r=s*4
if(!(r<16))return A.a(i,r)
j=i[r]+3
p=3+r
if(!(p<16))return A.a(i,p)
p=i[p]
q=j+p
o=1+r
if(!(o<16))return A.a(i,o)
o=i[o]
r=2+r
if(!(r<16))return A.a(i,r)
r=i[r]
n=o+r
m=o-r
l=j-p
p=B.a.k(q+n,3)
J.J(b.a,b.d+k,p)
p=B.a.k(l+m,3)
J.J(b.a,b.d+(k+16),p)
p=B.a.k(q-n,3)
J.J(b.a,b.d+(k+32),p)
p=B.a.k(l-m,3)
J.J(b.a,b.d+(k+48),p)
k+=64}},
kj(a,b){var s,r,q,p,o,n,m
t.L.a(b)
if(a.ab(b[3])===0)s=a.ab(b[4])===0?2:3+a.ab(b[5])
else if(a.ab(b[6])===0)s=a.ab(b[7])===0?5+a.ab(159):7+2*a.ab(165)+a.ab(145)
else{r=a.ab(b[8])
q=9+r
if(!(q<11))return A.a(b,q)
p=2*r+a.ab(b[q])
if(!(p<4))return A.a(B.c5,p)
o=B.c5[p]
n=o.length
for(s=0,m=0;m<n;++m)s+=s+a.ab(o[m])
s+=3+B.a.N(8,p)}return s},
eq(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j
t.ac.a(b)
t.L.a(d)
s=b.length
if(!(e<s))return A.a(b,e)
r=b[e].a
if(!(c<r.length))return A.a(r,c)
q=r[c]
for(;e<16;e=p){if(a.ab(q[0])===0)return e
while(a.ab(q[1])===0){r=$.pu();++e
if(!(e>=0&&e<r.length))return A.a(r,e)
r=r[e]
if(!(r<s))return A.a(b,r)
r=b[r].a
if(0>=r.length)return A.a(r,0)
q=r[0]
if(e===16)return 16}r=$.pu()
p=e+1
if(!(p>=0&&p<r.length))return A.a(r,p)
r=r[p]
if(!(r<s))return A.a(b,r)
o=b[r].a
r=o.length
if(a.ab(q[2])===0){if(1>=r)return A.a(o,1)
q=o[1]
n=1}else{n=this.kj(a,q)
if(2>=r)return A.a(o,2)
q=o[2]}r=$.ta()
if(!(e>=0&&e<r.length))return A.a(r,e)
r=r[e]
m=a.b
m===$&&A.c()
l=a.fl(B.a.k(m,1))
m=a.b
if(m>>>0!==m||m>=128)return A.a(B.az,m)
k=B.az[m]
a.b=B.cw[m]
m=a.d
m===$&&A.c()
a.d=m-k
m=l!==0?-n:n
j=d[e>0?1:0]
J.J(f.a,f.d+r,m*j)}return 16},
kx(){var s,r,q,p,o,n,m,l,k,j,i=this,h=i.y1,g=4*h,f=i.go,e=i.id,d=i.bM
d===$&&A.c()
if(!(h<d.length))return A.a(d,h)
s=d[h]
h=i.c
h===$&&A.c()
h=h.ab(145)===0
s.b=h
if(!h){if(i.c.ab(156)!==0)r=i.c.ab(128)!==0?1:3
else r=i.c.ab(163)!==0?2:0
h=s.c
h.$flags&2&&A.b(h)
h[0]=r
f.toString
B.d.a_(f,g,g+4,r)
B.d.a_(e,0,4,r)}else{q=s.c
for(p=0,o=0;o<4;++o,p=j){r=e[o]
for(n=0;n<4;++n){h=g+n
if(!(h<f.length))return A.a(f,h)
d=f[h]
if(!(d<10))return A.a(B.cs,d)
d=B.cs[d]
if(!(r>=0&&r<10))return A.a(d,r)
m=d[r]
l=i.c.ab(m[0])
if(!(l<18))return A.a(B.ax,l)
k=B.ax[l]
while(k>0){d=i.c
if(!(k<9))return A.a(m,k)
d=2*k+d.ab(m[k])
if(!(d>=0&&d<18))return A.a(B.ax,d)
k=B.ax[d]}r=-k
f.$flags&2&&A.b(f)
f[h]=r}j=p+4
f.toString
B.d.a1(q,p,j,f,g)
e.$flags&2&&A.b(e)
if(!(o<4))return A.a(e,o)
e[o]=r}}if(i.c.ab(142)===0)h=0
else if(i.c.ab(114)===0)h=2
else h=i.c.ab(183)!==0?1:3
s.d=h}}
A.ml.prototype={
$2(a,b){return(a|b<<16)>>>0},
$S:10}
A.hr.prototype={
a0(a){var s,r
for(s=0;r=a-1,a>0;a=r)s=(s|B.a.L(this.ab(128),r))>>>0
return s},
cJ(a){var s=this.a0(a)
return this.a0(1)===1?-s:s},
ab(a){var s,r=this,q=r.b
q===$&&A.c()
s=r.fl(B.a.k(q*a,8))
if(r.b<=126)r.le()
return s},
fl(a){var s,r,q,p,o,n=this,m=n.d
m===$&&A.c()
if(m<0){s=n.a
r=s.c
q=s.d
if(r-q>=1){p=s.K()
m=n.c
m===$&&A.c()
n.c=(p|m<<8)>>>0
m=n.d+8
n.d=m
o=m}else{if(q<r){m=s.K()
s=n.c
s===$&&A.c()
n.c=(m|s<<8)>>>0
s=n.d+8
n.d=s
m=s}else if(!n.e){s=n.c
s===$&&A.c()
n.c=s<<8>>>0
m+=8
n.d=m
n.e=!0}o=m}}else o=m
m=n.c
m===$&&A.c()
if(B.a.aP(m,o)>a){s=n.b
s===$&&A.c()
r=a+1
n.b=s-r
n.c=m-B.a.L(r,o)
return 1}else{n.b=a
return 0}},
le(){var s,r=this,q=r.b
q===$&&A.c()
if(!(q>=0&&q<128))return A.a(B.az,q)
s=B.az[q]
r.b=B.cw[q]
q=r.d
q===$&&A.c()
r.d=q-s}}
A.ma.prototype={
f7(a,b,c){var s,r=A.u(a,null,0)
for(s=0;s<16;++s){r.d=a.d+s
if(this.fZ(r,b,c))this.dA(r,b)}},
f6(a,b,c){var s,r=A.u(a,null,0)
for(s=0;s<16;++s){r.d=a.d+s*b
if(this.fZ(r,1,c))this.dA(r,1)}},
it(a,b,c){var s,r,q=A.u(a,null,0)
for(s=4*b,r=3;r>0;--r){q.d+=s
this.f7(q,b,c)}},
is(a,b,c){var s,r=A.u(a,null,0)
for(s=3;s>0;--s){r.d+=4
this.f6(r,b,c)}},
mp(a,b,c,d,e){var s,r,q=A.u(a,null,0)
for(s=4*b,r=3;r>0;--r){q.d+=s
this.cs(q,b,1,16,c,d,e)}},
lQ(a,b,c,d,e){var s,r=A.u(a,null,0)
for(s=3;s>0;--s){r.d+=4
this.cs(r,1,b,16,c,d,e)}},
ct(a,a0,a1,a2,a3,a4,a5){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b=A.u(a,null,0)
for(s=-3*a0,r=-2*a0,q=-a0,p=2*a0;o=a2-1,a2>0;a2=o){if(this.h_(b,a0,a3,a4))if(this.fS(b,a0,a5))this.dA(b,a0)
else{n=J.e(b.a,b.d+s)
m=J.e(b.a,b.d+r)
l=J.e(b.a,b.d+q)
k=J.e(b.a,b.d)
j=J.e(b.a,b.d+a0)
i=J.e(b.a,b.d+p)
h=$.o4()
g=1020+m-j
if(!(g>=0&&g<2041))return A.a(h,g)
g=1020+3*(k-l)+h[g]
if(!(g>=0&&g<2041))return A.a(h,g)
f=h[g]
g=B.a.k(27*f+63,7)
e=(g&2147483647)-((g&2147483648)>>>0)
g=B.a.k(18*f+63,7)
d=(g&2147483647)-((g&2147483648)>>>0)
g=B.a.k(9*f+63,7)
c=(g&2147483647)-((g&2147483648)>>>0)
g=$.bd()
h=255+n+c
if(!(h>=0&&h<766))return A.a(g,h)
h=g[h]
J.J(b.a,b.d+s,h)
h=$.bd()
g=255+m+d
if(!(g>=0&&g<766))return A.a(h,g)
g=h[g]
J.J(b.a,b.d+r,g)
g=$.bd()
h=255+l+e
if(!(h>=0&&h<766))return A.a(g,h)
h=g[h]
J.J(b.a,b.d+q,h)
h=$.bd()
g=255+k-e
if(!(g>=0&&g<766))return A.a(h,g)
g=h[g]
J.J(b.a,b.d,g)
g=$.bd()
h=255+j-d
if(!(h>=0&&h<766))return A.a(g,h)
h=g[h]
J.J(b.a,b.d+a0,h)
h=$.bd()
g=255+i-c
if(!(g>=0&&g<766))return A.a(h,g)
g=h[g]
J.J(b.a,b.d+p,g)}b.d+=a1}},
cs(a,b,c,d,e,a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=A.u(a,null,0)
for(s=-2*b,r=-b;q=d-1,d>0;d=q){if(this.h_(f,b,e,a0))if(this.fS(f,b,a1))this.dA(f,b)
else{p=J.e(f.a,f.d+s)
o=J.e(f.a,f.d+r)
n=J.e(f.a,f.d)
m=J.e(f.a,f.d+b)
l=3*(n-o)
k=$.o5()
j=B.a.k(l+4,3)
j=112+((j&2147483647)-((j&2147483648)>>>0))
if(!(j>=0&&j<225))return A.a(k,j)
i=k[j]
j=B.a.k(l+3,3)
j=112+((j&2147483647)-((j&2147483648)>>>0))
if(!(j>=0&&j<225))return A.a(k,j)
h=k[j]
j=B.a.k(i+1,1)
g=(j&2147483647)-((j&2147483648)>>>0)
j=$.bd()
k=255+p+g
if(!(k>=0&&k<766))return A.a(j,k)
k=j[k]
J.J(f.a,f.d+s,k)
k=$.bd()
j=255+o+h
if(!(j>=0&&j<766))return A.a(k,j)
j=k[j]
J.J(f.a,f.d+r,j)
j=$.bd()
k=255+n-i
if(!(k>=0&&k<766))return A.a(j,k)
k=j[k]
J.J(f.a,f.d,k)
k=$.bd()
j=255+m-g
if(!(j>=0&&j<766))return A.a(k,j)
j=k[j]
J.J(f.a,f.d+b,j)}f.d+=c}},
dA(a,b){var s,r,q,p=J.e(a.a,a.d+-2*b),o=-b,n=J.e(a.a,a.d+o),m=J.e(a.a,a.d),l=J.e(a.a,a.d+b),k=$.o4(),j=1020+p-l
if(!(j>=0&&j<2041))return A.a(k,j)
s=3*(m-n)+k[j]
j=$.o5()
k=112+B.a.a6(B.a.k(s+4,3),32)
if(!(k>=0&&k<225))return A.a(j,k)
r=j[k]
k=112+B.a.a6(B.a.k(s+3,3),32)
if(!(k>=0&&k<225))return A.a(j,k)
q=j[k]
k=$.bd()
j=255+n+q
if(!(j>=0&&j<766))return A.a(k,j)
a.h(0,o,k[j])
j=$.bd()
k=255+m-r
if(!(k>=0&&k<766))return A.a(j,k)
a.h(0,0,j[k])},
fS(a,b,c){var s=J.e(a.a,a.d+-2*b),r=J.e(a.a,a.d+-b),q=J.e(a.a,a.d),p=J.e(a.a,a.d+b),o=$.km(),n=255+s-r
if(!(n>=0&&n<511))return A.a(o,n)
if(o[n]<=c){n=255+p-q
if(!(n>=0&&n<511))return A.a(o,n)
n=o[n]>c
o=n}else o=!0
return o},
fZ(a,b,c){var s,r=J.e(a.a,a.d+-2*b),q=J.e(a.a,a.d+-b),p=J.e(a.a,a.d),o=J.e(a.a,a.d+b),n=$.km(),m=255+q-p
if(!(m>=0&&m<511))return A.a(n,m)
m=n[m]
n=$.o3()
s=255+r-o
if(!(s>=0&&s<511))return A.a(n,s)
return 2*m+n[s]<=c},
h_(a,b,c,d){var s,r,q,p=J.e(a.a,a.d+-4*b),o=J.e(a.a,a.d+-3*b),n=J.e(a.a,a.d+-2*b),m=J.e(a.a,a.d+-b),l=J.e(a.a,a.d),k=J.e(a.a,a.d+b),j=J.e(a.a,a.d+2*b),i=J.e(a.a,a.d+3*b),h=$.km(),g=255+m-l
if(!(g>=0&&g<511))return A.a(h,g)
g=h[g]
s=$.o3()
r=255+n
q=r-k
if(!(q>=0&&q<511))return A.a(s,q)
if(2*g+s[q]>c)return!1
g=255+p-o
if(!(g>=0&&g<511))return A.a(h,g)
s=!1
if(h[g]<=d){g=255+o-n
if(!(g>=0&&g<511))return A.a(h,g)
if(h[g]<=d){g=r-m
if(!(g>=0&&g<511))return A.a(h,g)
if(h[g]<=d){g=255+i-j
if(!(g>=0&&g<511))return A.a(h,g)
if(h[g]<=d){g=255+j-k
if(!(g>=0&&g<511))return A.a(h,g)
if(h[g]<=d){g=255+k-l
if(!(g>=0&&g<511))return A.a(h,g)
g=h[g]<=d
h=g}else h=s}else h=s}else h=s}else h=s}else h=s
return h},
bS(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=new Int32Array(16)
for(s=0,r=0,q=0;q<4;++q){p=s+8
o=J.e(a.a,a.d+s)+J.e(a.a,a.d+p)
n=J.e(a.a,a.d+s)-J.e(a.a,a.d+p)
p=s+4
m=B.a.k(J.e(a.a,a.d+p)*35468,16)
l=s+12
k=B.a.k(J.e(a.a,a.d+l)*85627,16)
j=(m&2147483647)-((m&2147483648)>>>0)-((k&2147483647)-((k&2147483648)>>>0))
p=B.a.k(J.e(a.a,a.d+p)*85627,16)
l=B.a.k(J.e(a.a,a.d+l)*35468,16)
i=(p&2147483647)-((p&2147483648)>>>0)+((l&2147483647)-((l&2147483648)>>>0))
h=r+1
if(!(r<16))return A.a(e,r)
e[r]=o+i
r=h+1
if(!(h<16))return A.a(e,h)
e[h]=n+j
h=r+1
if(!(r<16))return A.a(e,r)
e[r]=n-j
r=h+1
if(!(h<16))return A.a(e,h)
e[h]=o-i;++s}for(g=0,r=0,q=0;q<4;++q){if(!(r<16))return A.a(e,r)
f=e[r]+4
p=r+8
if(!(p<16))return A.a(e,p)
p=e[p]
o=f+p
n=f-p
p=r+4
if(!(p<16))return A.a(e,p)
p=e[p]
m=B.a.k(p*35468,16)
l=r+12
if(!(l<16))return A.a(e,l)
l=e[l]
k=B.a.k(l*85627,16)
j=(m&2147483647)-((m&2147483648)>>>0)-((k&2147483647)-((k&2147483648)>>>0))
p=B.a.k(p*85627,16)
l=B.a.k(l*35468,16)
i=(p&2147483647)-((p&2147483648)>>>0)+((l&2147483647)-((l&2147483648)>>>0))
A.cG(b,g,0,0,o+i)
A.cG(b,g,1,0,n+j)
A.cG(b,g,2,0,n-j)
A.cG(b,g,3,0,o-i);++r
g+=32}},
ml(a,b,c){this.bS(a,b)
if(c)this.bS(A.u(a,null,16),A.u(b,null,4))},
de(a,b){var s,r,q=J.e(a.a,a.d)+4
for(s=0;s<4;++s)for(r=0;r<4;++r)A.cG(b,0,r,s,q)},
i2(a,b){var s=this,r=null
if(J.e(a.a,a.d)!==0)s.de(a,b)
if(J.e(a.a,a.d+16)!==0)s.de(A.u(a,r,16),A.u(b,r,4))
if(J.e(a.a,a.d+32)!==0)s.de(A.u(a,r,32),A.u(b,r,128))
if(J.e(a.a,a.d+48)!==0)s.de(A.u(a,r,48),A.u(b,r,132))}}
A.mf.prototype={}
A.mi.prototype={}
A.mk.prototype={}
A.hq.prototype={}
A.mj.prototype={}
A.mb.prototype={}
A.ch.prototype={}
A.ht.prototype={}
A.jT.prototype={}
A.hu.prototype={}
A.hv.prototype={}
A.hs.prototype={
cY(){var s,r,q,p,o=this,n=o.b
if(n.al(8)!==47)return!1
s=n.al(14)+1
r=n.al(14)+1
q=n.al(1)
o.dy=s
o.fr=r
p=o.c
p.f=B.aI
p.a=s
p.b=r
p.d=q!==0
if(n.al(3)!==0)return!1
return!0},
bW(){var s,r,q,p,o,n,m=this,l=null
m.f=0
if(!m.cY())return l
m.cM(m.dy,m.fr,!0)
m.fi(m.dy)
s=m.dy
m.d=A.a8(l,l,B.f,0,B.i,m.fr,l,0,4,l,B.f,s,!1)
s=m.cx
s.toString
r=m.c
q=r.a
p=r.b
if(!m.eg(s,q,p,p,m.gkH()))return l
s=r.w
if(s.length!==0){o=A.B(new A.bC(s),!1,l,0)
s=m.d
s.toString
s.e=A.oc(o)}n=r.r
if(n!=null)m.d.c=new A.c3("",B.ao,n)
return m.d},
fi(a){var s,r=this,q=r.c
q=q.a*q.b+a
s=new Uint32Array(q+a*16)
r.cx=s
r.cy=J.U(B.l.gu(s),0,null)
r.db=q
return!0},
l7(a){var s,r,q,p,o,n,m,l=this
t.L.a(a)
s=l.b
r=s.al(2)
q=l.CW
p=B.a.N(1,r)
if((q&p)>>>0!==0)return!1
l.CW=(q|p)>>>0
o=new A.jS(B.dd)
B.b.t(l.ch,o)
if(!(r<4))return A.a(B.cH,r)
q=B.cH[r]
o.a=q
o.b=a[0]
o.c=a[1]
switch(q.a){case 0:case 1:s=s.al(3)+2
o.e=s
o.d=l.cM(A.cH(o.b,s),A.cH(o.c,o.e),!1)
break
case 3:n=s.al(8)+1
if(n>16)m=0
else if(n>4)m=1
else{s=n>2?2:3
m=s}B.b.h(a,0,A.cH(o.b,m))
o.e=m
o.d=l.cM(n,1,!1)
l.k9(n,o)
break
case 2:break}return!0},
cM(a,b,c){var s,r,q,p,o,n,m,l,k=this
if(c)for(s=k.b,r=t.t,q=b,p=a;s.al(1)!==0;){o=A.i([p,q],r)
if(!k.l7(o))throw A.d(A.r("Invalid Transform"))
p=o[0]
q=o[1]}else{q=b
p=a}s=k.b
if(s.al(1)!==0){n=s.al(4)
if(!(n>=1&&n<=11))throw A.d(A.r("Invalid Color Cache"))}else n=0
if(!k.kV(p,q,n,c))throw A.d(A.r("Invalid Huffman Codes"))
if(n>0){s=B.a.N(1,n)
k.w=s
k.x=new A.mg(new Uint32Array(s),32-n)}else k.w=0
s=k.c
s.a=p
s.b=q
m=k.z
k.Q=A.cH(p,m)
k.y=m===0?4294967295:B.a.N(1,m)-1
if(c){k.f=0
return null}l=new Uint32Array(p*q)
if(!k.eg(l,p,q,q,null))throw A.d(A.r("Failed to decode image data."))
k.f=0
return l},
eg(b6,b7,b8,b9,c0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=this,b5=506832829
t.ec.a(c0)
s=b4.f
r=B.a.T(s,b7)
q=B.a.E(s,b7)
p=b7*b8
o=b7*b9
if(s>=o){if(c0!=null)c0.$2(b9,!1)
return!0}n=b4.fK(q,r)
m=b4.w
l=280+m
k=m>0?b4.x:null
j=b4.y
for(m=b6.length,i=b4.b,h=c0!=null,g=b6.$flags|0,f=s;f<o;){if((q&j)>>>0===0){e=b4.cP(b4.as,b4.Q,b4.z,q,r)
d=b4.ax
if(!(e<d.length))return A.a(d,e)
n=d[e]}c=0
if(n.d){d=n.c
g&2&&A.b(b6)
if(!(f>=0&&f<m))return A.a(b6,f)
b6[f]=d;++f;++q
if(q>=b7){++r
if(h&&r<=b9)c0.$2(r,!0)
if(k!=null)for(d=k.a,b=k.b,a=d.$flags|0;s<f;){if(!(s>=0&&s<m))return A.a(b6,s)
a0=b6[s]
a1=B.a.X(A.hY(a0,b5),b)
a&2&&A.b(d)
if(!(a1<d.length))return A.a(d,a1)
d[a1]=a0;++s}q=c}continue}if(i.a>=32)i.cf()
if(n.e){a2=i.d7()&63
d=n.f
if(!(a2<d.length))return A.a(d,a2)
a3=d[a2]
d=a3.a
b=i.a
if(d<256){i.a=b+d
d=a3.b
g&2&&A.b(b6)
if(!(f>=0&&f<m))return A.a(b6,f)
b6[f]=d
a4=0}else{i.a=b+(d-256)
a4=a3.b}if(i.b)break
if(a4===0){++f;++q
if(q>=b7){++r
if(h&&r<=b9)c0.$2(r,!0)
if(k!=null)for(d=k.a,b=k.b,a=d.$flags|0;s<f;){if(!(s>=0&&s<m))return A.a(b6,s)
a0=b6[s]
a1=B.a.X(A.hY(a0,b5),b)
a&2&&A.b(d)
if(!(a1<d.length))return A.a(d,a1)
d[a1]=a0;++s}q=c}continue}}else a4=n.cm(0,i)
if(a4<256){if(n.b){d=n.c
g&2&&A.b(b6)
if(!(f>=0&&f<m))return A.a(b6,f)
b6[f]=(d|a4<<8)>>>0}else{a5=n.cm(1,i)
if(i.a>=32)i.cf()
a6=A.rD(n.cm(2,i),a4,a5,n.cm(3,i))
g&2&&A.b(b6)
if(!(f>=0&&f<m))return A.a(b6,f)
b6[f]=a6}++f;++q
if(q>=b7){++r
if(h&&r<=b9)c0.$2(r,!0)
if(k!=null)for(d=k.a,b=k.b,a=d.$flags|0;s<f;){if(!(s>=0&&s<m))return A.a(b6,s)
a0=b6[s]
a1=B.a.X(A.hY(a0,b5),b)
a&2&&A.b(d)
if(!(a1<d.length))return A.a(d,a1)
d[a1]=a0;++s}q=c}}else if(a4<280){a7=b4.dE(a4-256)
a8=n.cm(4,i)
if(i.a>=32)i.cf()
a9=b4.h1(b7,b4.dE(a8))
if(f<a9||p-f<a7)return!1
else{b0=f-a9
for(b1=0;b1<a7;++b1){d=f+b1
b=b0+b1
if(!(b>=0&&b<m))return A.a(b6,b)
b=b6[b]
g&2&&A.b(b6)
if(!(d>=0&&d<m))return A.a(b6,d)
b6[d]=b}}f+=a7
q+=a7
while(q>=b7){q-=b7;++r
if(h&&r<=b9)c0.$2(r,!0)}if((q&j)>>>0!==0){e=b4.cP(b4.as,b4.Q,b4.z,q,r)
d=b4.ax
if(!(e<d.length))return A.a(d,e)
n=d[e]}if(k!=null)for(d=k.a,b=k.b,a=d.$flags|0;s<f;){if(!(s>=0&&s<m))return A.a(b6,s)
a0=b6[s]
a1=B.a.X(A.hY(a0,b5),b)
a&2&&A.b(d)
if(!(a1<d.length))return A.a(d,a1)
d[a1]=a0;++s}}else if(a4<l){b2=a4-280
while(s<f){k.toString
if(!(s>=0&&s<m))return A.a(b6,s)
d=b6[s]
b=k.a
a=B.a.X(A.hY(d,b5),k.b)
b.$flags&2&&A.b(b)
if(!(a<b.length))return A.a(b,a)
b[a]=d;++s}d=k.a
b=d.length
if(!(b2<b))return A.a(d,b2)
a=d[b2]
g&2&&A.b(b6)
if(!(f>=0&&f<m))return A.a(b6,f)
b6[f]=a;++f;++q
if(q>=b7){++r
if(h&&r<=b9)c0.$2(r,!0)
for(a=k.b,a0=d.$flags|0;s<f;){if(!(s>=0&&s<m))return A.a(b6,s)
a1=b6[s]
b3=B.a.X(A.hY(a1,b5),a)
a0&2&&A.b(d)
if(!(b3<b))return A.a(d,b3)
d[b3]=a1;++s}q=c}}else return!1}if(h)c0.$2(r>b9?b9:r,!1)
b4.f=f
return!0},
kp(){var s,r,q,p,o,n,m,l
if(this.w>0)return!1
for(s=this.at,r=this.ax,q=r.length,p=0;p<s;++p){if(!(p<q))return A.a(r,p)
o=r[p].a
n=o.length
if(1>=n)return A.a(o,1)
m=o[1]
l=m.a
m=m.b
if(!(m<l.length))return A.a(l,m)
if(l[m].a>0)return!1
if(2>=n)return A.a(o,2)
m=o[2]
l=m.a
m=m.b
if(!(m<l.length))return A.a(l,m)
if(l[m].a>0)return!1
if(3>=n)return A.a(o,3)
n=o[3]
m=n.a
n=n.b
if(!(n<m.length))return A.a(m,n)
if(m[n].a>0)return!1}return!0},
ka(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g=this
if(b&&B.a.E(a,16)!==0)return
s=g.r
r=a-s
q=g.dy
p=q*s
while(r>0){o=r>16?16:r
n=q*o
m=q*s
l=g.db
g.fj(s,o,p)
for(q=g.dx,k=g.cx,j=0;j<n;++j){q.toString
i=m+j
h=l+j
if(!(h<k.length))return A.a(k,h)
h=k[h]
q.$flags&2&&A.b(q)
if(!(i>=0&&i<q.length))return A.a(q,i)
q[i]=h>>>8&255}r-=o
q=g.dy
p+=o*q
s+=o}g.r=a},
jr(a0,a1,a2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=f.f,d=B.a.T(e,a0),c=B.a.E(e,a0),b=a0*a1,a=a0*a2
if(e>=a){f.dC(d)
return!0}s=f.fK(c,d)
r=f.y
q=f.b
for(;;){if(!(!q.b&&e<a))break
if((c&r)>>>0===0){p=f.cP(f.as,f.Q,f.z,c,d)
o=f.ax
if(!(p<o.length))return A.a(o,p)
s=o[p]}if(q.a>=32)q.cf()
n=s.cm(0,q)
if(n<256){o=f.cy
o===$&&A.c()
o.$flags&2&&A.b(o)
if(!(e>=0&&e<o.length))return A.a(o,e)
o[e]=n;++e;++c
if(c>=a0){++d
if(B.a.E(d,16)===0)f.dC(d)
c=0}}else if(n<280){m=f.dE(n-256)
l=s.cm(4,q)
if(q.a>=32)q.cf()
k=f.h1(a0,f.dE(l))
if(e>=k&&b-e>=m)for(o=f.cy,j=0;j<m;++j){o===$&&A.c()
i=e+j
h=i-k
g=o.length
if(!(h>=0&&h<g))return A.a(o,h)
h=o[h]
o.$flags&2&&A.b(o)
if(!(i>=0&&i<g))return A.a(o,i)
o[i]=h}else{f.f=e
return!0}e+=m
c+=m
while(c>=a0){c-=a0;++d
if(B.a.E(d,16)===0)f.dC(d)}if(e<a&&(c&r)>>>0!==0){p=f.cP(f.as,f.Q,f.z,c,d)
o=f.ax
if(!(p<o.length))return A.a(o,p)
s=o[p]}}else return!1}f.dC(d)
f.f=e
return!0},
dC(a){var s,r,q,p=this,o=p.r,n=a-o,m=p.cy
m===$&&A.c()
s=A.B(m,!1,null,p.c.a*o)
if(n>0){r=p.r
o=p.dx
o.toString
q=A.B(o,!1,null,p.dy*r)
o=p.ch
if(0>=o.length)return A.a(o,0)
o[0].ln(r,r+n,s,q)}p.r=a},
kI(a,b){var s,r,q,p,o,n,m=this,l=m.c.a,k=m.r
if(b)if(B.a.E(a,16)!==0)return
s=a-k
if(s<=0){m.r=a
return}m.fj(k,s,l*k)
for(r=m.db,q=m.r,p=0;p<s;++p,++q)for(o=0;o<m.dy;++o,++r){l=m.cx
if(!(r>=0&&r<l.length))return A.a(l,r)
n=l[r]
l=m.d.a
if(l!=null)l.aB(o,q,n>>>16&255,n>>>8&255,n&255,n>>>24&255)}m.r=a},
fj(a,b,c){var s,r=this,q=r.ch,p=q.length,o=r.c.a,n=a+b,m=r.db,l=r.cx
l.toString
B.l.a1(l,m,m+o*b,l,c)
for(;s=p-1,p>0;p=s){if(!(s>=0&&s<q.length))return A.a(q,s)
o=q[s]
l=r.cx
l.toString
o.lY(a,n,l,m,l,m)}},
kV(a,b,a0,a1){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=1,c=null
if(a1&&e.b.al(1)!==0){s=2+e.b.al(3)
r=A.cH(a,s)
q=A.cH(b,s)
p=r*q
o=e.cM(r,q,!1)
if(o==null)return!1
e.z=s
for(n=o.length,m=o.$flags|0,l=d,k=0;k<p;++k){if(!(k<n))return A.a(o,k)
j=o[k]>>>8&65535
m&2&&A.b(o)
o[k]=j
if(j>=l)l=j+1}if(l>1000||l>a*b){c=new Int32Array(1)
B.m.a_(c,0,1,255)
for(d=0,k=0;k<p;++k){if(!(k<n))return A.a(o,k)
i=o[k]
if(!(i<1))return A.a(c,i)
if(c[i]===-1){h=d+1
c[i]=d
d=h}g=c[i]
m&2&&A.b(o)
o[k]=g}}else d=l}else{o=null
l=1}if(e.b.b)return!1
f=e.kW(a0,d,l,c)
if(f==null)return!1
e.as=o
e.at=d
e.ax=f
return!0},
eE(a,b,c,d,e,f){var s,r=a.a,q=a.b,p=d
do{p-=c
s=q+(b+p)
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
s.a=e
s.b=f}while(p>0)},
ks(a,b,c){var s=B.a.L(1,b-c)
while(b<15){s-=a[b]
if(s<=0)break;++b
s=s<<1>>>0}return b-c},
fO(a,b){var s=B.a.L(1,b-1)
while((a&s)>>>0!==0)s=s>>>1
return s!==0?((a&s-1)>>>0)+s:a},
fm(a5,a6,a7,a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=this,a2=B.a.N(1,a6),a3=new Int32Array(16),a4=new Int32Array(16)
for(s=a7.length,r=0;r<a8;++r){if(!(r<s))return A.a(a7,r)
q=a7[r]
if(q>15)return 0
if(!(q>=0))return A.a(a3,q)
a3[q]=a3[q]+1}if(a3[0]===a8)return 0
a4[1]=0
for(p=1;p<15;p=o){q=a3[p]
if(q>B.a.N(1,p))return 0
o=p+1
a4[o]=a4[p]+q}for(q=a9!=null,r=0;r<a8;++r){if(!(r<s))return A.a(a7,r)
n=a7[r]
if(n>0)if(q){if(!(n<16))return A.a(a4,n)
m=a4[n]
if(m>=a8)return 0
a4[n]=m+1
a9.$flags&2&&A.b(a9)
if(!(m>=0&&m<a9.length))return A.a(a9,m)
a9[m]=r}else{if(!(n<16))return A.a(a4,n)
a4[n]=a4[n]+1}}if(a4[15]===1){if(q){a5.toString
if(0>=a9.length)return A.a(a9,0)
a1.eE(a5,0,1,a2,0,a9[0])}return a2}l=a2-1
for(s=a5==null,k=0,j=1,i=1,r=0,p=1,h=2;p<=a6;++p,h=h<<1>>>0){i=i<<1>>>0
j+=i
if(!(p<16))return A.a(a3,p)
i-=a3[p]
if(i<0)return 0
if(s)continue
for(g=p&255;a3[p]>0;a3[p]=a3[p]-1,r=f){f=r+1
if(!(r>=0&&r<a9.length))return A.a(a9,r)
a1.eE(a5,k,h,a2,g,a9[r])
k=a1.fO(k,p)}}for(p=a6+1,s=!s,e=a2,d=0,c=4294967295,h=2;p<=15;++p,h=h<<1>>>0){i=i<<1>>>0
j+=i
i-=a3[p]
if(i<0)return 0
for(g=p-a6&255;a3[p]>0;a3[p]=a3[p]-1){b=(k&l)>>>0
if(b!==c){if(s)d+=e
a=a1.ks(a3,p,a6)
e=B.a.L(1,a)
a2+=e
if(s){q=a5.a
m=a5.b+b
if(!(m>=0&&m<q.length))return A.a(q,m)
m=q[m]
m.a=a+a6&255
m.b=d-b}c=b}if(s){f=r+1
if(!(r>=0&&r<a9.length))return A.a(a9,r)
a0=a9[r]
a1.eE(a5,d+B.a.Z(k,a6),h,e,g,a0)
r=f}k=a1.fO(k,p)}}if(j!==2*a4[15]-1)return 0
return a2},
hk(a,b,c,d){var s,r,q,p,o,n,m=this.fm(null,b,c,d,null)
if(m===0||a==null)return m
s=a.b
r=s.d
q=s.e
if(r+m>=q){p=new A.ft()
if(m>q)q=m
o=A.og(q)
p.e=q
p.b=p.a=o
a.b=p
s=p}n=new Uint16Array(d)
this.fm(s.b,b,c,d,n)
return m},
kU(a,b,a0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=new A.iA(new A.ft())
c.ff(128)
if(this.hk(c,7,a,19)===0)return!1
s=this.b
if(s.al(1)!==0){r=2+s.al(2+2*s.al(3))
if(r>b)return!1}else r=b
for(q=8,p=0;p<b;r=o){o=r-1
if(r===0)break
if(s.a>=32)s.cf()
n=c.b.a
n.toString
m=n.a
n=n.b+(s.d7()&127)
if(!(n<m.length))return A.a(m,n)
l=m[n]
s.a=s.a+l.a
k=l.b
if(k<16){j=p+1
a0.$flags&2&&A.b(a0)
if(!(p>=0&&p<a0.length))return A.a(a0,p)
a0[p]=k
if(k!==0)q=k
p=j}else{i=k-16
if(!(i<3))return A.a(B.c_,i)
h=B.c_[i]
g=B.ho[i]
f=s.al(h)+g
if(p+f>b)return!1
e=k===16?q:0
for(n=a0.$flags|0;d=f-1,f>0;f=d,p=j){j=p+1
n&2&&A.b(a0)
if(!(p>=0&&p<a0.length))return A.a(a0,p)
a0[p]=e}}}return!0},
h5(a,b,c){var s,r,q,p,o,n,m,l=this.b,k=l.al(1)
B.m.a_(b,0,a,0)
if(k!==0){s=l.al(1)
r=l.al(l.al(1)===0?1:8)
b.$flags&2&&A.b(b)
q=b.length
if(!(r<q))return A.a(b,r)
b[r]=1
if(s+1===2){r=l.al(8)
if(!(r<q))return A.a(b,r)
b[r]=1}p=!0}else{o=new Int32Array(19)
n=l.al(4)+4
for(m=0;m<n;++m){if(!(m<19))return A.a(B.cp,m)
s=B.cp[m]
q=l.al(3)
if(!(s<19))return A.a(o,s)
o[s]=q}p=this.kU(o,a,b)}return p&&!l.b?this.hk(c,8,b,a):0},
ds(a,b,c){var s=c.a,r=a.a
c.a=s+r
c.b=(c.b|B.a.N(a.b,b))>>>0
return r},
j9(a){var s,r,q,p,o,n,m,l,k,j,i=this
for(s=a.a,r=s.length,q=a.f,p=q.length,o=0;o<64;++o){if(!(o<p))return A.a(q,o)
n=q[o]
if(0>=r)return A.a(s,0)
m=s[0]
l=m.a
m=m.b+o
if(!(m<l.length))return A.a(l,m)
k=l[m]
m=k.b
if(m>=256){n.a=k.a+256
n.b=m}else{n.b=n.a=0
j=B.a.Z(o,i.ds(k,8,n))
if(1>=r)return A.a(s,1)
m=s[1]
l=m.a
m=m.b+j
if(!(m<l.length))return A.a(l,m)
j=B.a.Z(j,i.ds(l[m],16,n))
if(2>=r)return A.a(s,2)
m=s[2]
l=m.a
m=m.b+j
if(!(m<l.length))return A.a(l,m)
j=B.a.Z(j,i.ds(l[m],0,n))
if(3>=r)return A.a(s,3)
m=s[3]
l=m.a
m=m.b+j
if(!(m<l.length))return A.a(l,m)
B.a.Z(j,i.ds(l[m],24,n))}}},
kW(a9,b0,b1,b2){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5=this,a6=null,a7=a9>0,a8=280+(a7?B.a.N(1,a9):0)
if(!(a9<12))return A.a(B.c9,a9)
s=B.c9[a9]
r=b2==null
if(r&&b0!==b1)return a6
q=new Int32Array(a8)
p=J.aN(b0,t.co)
for(o=0;o<b0;++o)p[o]=A.tO()
n=new A.iA(new A.ft())
n.ff(b0*s)
a5.ay=n
for(n=!r,m=0;m<b1;++m){if(n){if(!(m<b2.length))return A.a(b2,m)
l=b2[m]===-1}else l=!1
if(l)for(k=0;k<5;++k){j=B.cc[k]
if(a5.h5(k===0&&a7?j+B.a.N(1,a9):j,q,a6)===0)return a6}else{if(r)l=m
else{if(!(m<b2.length))return A.a(b2,m)
l=b2[m]}if(!(l>=0&&l<b0))return A.a(p,l)
i=p[l]
h=i.a
for(l=h.length,g=0,f=!0,e=0,k=0;k<5;++k){j=B.cc[k]
if(k===0&&a7)j+=B.a.N(1,a9)
d=a5.h5(j,q,a5.ay)
c=a5.ay.b.b
c.toString
B.b.h(h,k,c)
if(d===0)return a6
if(f&&B.l4[k]===1){if(!(k<l))return A.a(h,k)
c=h[k]
b=c.a
c=c.b
if(!(c<b.length))return A.a(b,c)
f=b[c].a===0}if(!(k<l))return A.a(h,k)
c=h[k]
b=c.a
c=c.b
if(!(c<b.length))return A.a(b,c)
e+=b[c].a
c=a5.ay.b
c.d+=d
b=c.b
c.b=new A.fs(b.a,b.b+d)
if(k<=3){a=q[0]
for(a0=1;a0<j;++a0){if(!(a0<a8))return A.a(q,a0)
a1=q[a0]
if(a1>a)a=a1}g+=a}}i.b=f
i.d=!1
c=!1
if(f){if(1>=l)return A.a(h,1)
b=h[1]
a2=b.a
b=b.b
if(!(b<a2.length))return A.a(a2,b)
a3=a2[b].b
if(2>=l)return A.a(h,2)
b=h[2]
a2=b.a
b=b.b
if(!(b<a2.length))return A.a(a2,b)
a4=a2[b].b
if(3>=l)return A.a(h,3)
l=h[3]
b=l.a
l=l.b
if(!(l<b.length))return A.a(b,l)
l=(b[l].b<<24|a3<<16|a4)>>>0
i.c=l
if(e===0){c=h[0]
b=c.a
c=c.b
if(!(c<b.length))return A.a(b,c)
c=b[c].b<256}if(c){i.d=!0
b=h[0]
a2=b.a
b=b.b
if(!(b<a2.length))return A.a(a2,b)
i.c=(l|a2[b].b<<8)>>>0}l=c}else l=c
l=!l&&g<6
i.e=l
if(l)a5.j9(i)}}return p},
dE(a){var s
if(a<4)return a+1
s=B.a.k(a-2,1)
return B.a.N(2+(a&1),s)+this.b.al(s)+1},
h1(a,b){var s,r,q
if(b>120)return b-120
else{s=b-1
if(!(s>=0))return A.a(B.cd,s)
r=B.cd[s]
q=(r>>>4)*a+(8-(r&15))
return q>=1?q:1}},
k9(a,b){var s,r,q,p,o,n,m,l,k=B.a.N(1,B.a.Z(8,b.e)),j=new Uint32Array(k),i=b.d
i.toString
s=J.U(B.l.gu(i),0,null)
r=J.U(B.l.gu(j),0,null)
i=b.d
if(0>=i.length)return A.a(i,0)
i=i[0]
if(0>=k)return A.a(j,0)
j[0]=i
q=4*a
for(i=s.length,p=r.length,o=r.$flags|0,n=4;n<q;++n){if(!(n<i))return A.a(s,n)
m=s[n]
l=n-4
if(!(l<p))return A.a(r,l)
l=r[l]
o&2&&A.b(r)
if(!(n<p))return A.a(r,n)
r[n]=m+l&255}for(q=4*k;n<q;++n){o&2&&A.b(r)
if(!(n<p))return A.a(r,n)
r[n]=0}b.d=j
return!0},
cP(a,b,c,d,e){var s
if(c===0||a==null)return 0
s=b*B.a.k(e,c)+B.a.k(d,c)
if(!(s<a.length))return A.a(a,s)
return a[s]},
fK(a,b){var s=this,r=s.cP(s.as,s.Q,s.z,a,b),q=s.ax
if(!(r<q.length))return A.a(q,r)
return q[r]}}
A.iS.prototype={
lO(a,b){return this.ka(a,b)}}
A.jR.prototype={
d7(){var s,r,q,p=this.a
if(p<32){s=this.d
r=B.a.X(s[0],p)
s=s[1]
if(!(p>=0))return A.a(B.ab,p)
q=r+((s&B.ab[p])>>>0)*(B.ab[32-p]+1)}else{s=this.d
q=p===32?s[1]:B.a.X(s[1],p-32)}return q},
al(a){var s,r,q=this
if(!q.b&&a<25){s=q.d7()
if(!(a<33))return A.a(B.ab,a)
r=B.ab[a]
q.a+=a
q.cf()
return(s&r)>>>0}else{q.b=!0
throw A.d(A.r("Not enough data in input."))}},
cf(){var s,r,q,p=this,o=p.c,n=p.d,m=n.$flags|0,l=o.c
for(;;){if(!(p.a>=8&&o.d<l))break
s=J.e(o.a,o.d++)
r=n[0]
q=n[1]
m&2&&A.b(n)
n[0]=(r>>>8)+(q&255)*16777216
n[1]=q>>>8
n[1]=(n[1]|s*16777216)>>>0
p.a-=8}}}
A.mg.prototype={}
A.dI.prototype={
a4(){return"VP8LImageTransformType."+this.b}}
A.jS.prototype={
lY(a,b,c,d,e,f){var s,r,q,p,o=this,n=o.b
switch(o.a.a){case 2:o.lj(e,f,(b-a)*n)
break
case 0:o.m5(a,b,c,d,e,f)
if(b!==o.c){s=f-n
B.l.a1(e,s,s+n,c,f+(b-a-1)*n)}break
case 1:o.lo(a,b,c,d,e,f)
break
case 3:if(d===f&&o.e>0){r=b-a
q=r*A.cH(n,o.e)
p=f+r*n-q
B.l.a1(e,p,p+q,c,f)
o.hx(a,b,c,p,e,f)}else o.hx(a,b,c,d,e,f)
break}},
ln(a,b,c,d){var s,r,q,p,o,n,m=this.e,l=B.a.Z(8,m),k=this.b,j=this.d
if(l<8){s=B.a.N(1,m)-1
r=B.a.N(1,l)-1
for(q=a;q<b;++q)for(p=0,o=0;o<k;++o){if((o&s)>>>0===0){p=J.e(c.a,c.d);++c.d}m=(p&r)>>>0
if(!(m>=0&&m<j.length))return A.a(j,m)
m=j[m]
J.J(d.a,d.d,m>>>8&255);++d.d
p=B.a.k(p,l)}}else for(q=a;q<b;++q)for(o=0;o<k;++o){n=J.e(c.a,c.d);++c.d
if(!(n>=0&&n<j.length))return A.a(j,n)
m=j[n]
J.J(d.a,d.d,m>>>8&255);++d.d}},
hx(a,b,c,d,e,f){var s,r,q,p,o,n,m,l,k,j=this.e,i=B.a.Z(8,j),h=this.b,g=this.d
if(i<8){s=B.a.N(1,j)-1
r=B.a.N(1,i)-1
for(j=e.$flags|0,q=c.length,p=a;p<b;++p)for(o=0,n=0;n<h;++n,f=l){if((n&s)>>>0===0){m=d+1
if(!(d>=0&&d<q))return A.a(c,d)
o=c[d]>>>8&255
d=m}l=f+1
k=o&r
if(!(k>=0&&k<g.length))return A.a(g,k)
k=g[k]
j&2&&A.b(e)
if(!(f>=0&&f<e.length))return A.a(e,f)
e[f]=k
o=B.a.Z(o,i)}}else for(j=c.length,q=e.$flags|0,p=a;p<b;++p)for(n=0;n<h;++n,f=l,d=m){l=f+1
g.toString
m=d+1
if(!(d>=0&&d<j))return A.a(c,d)
k=c[d]>>>8&255
if(!(k<g.length))return A.a(g,k)
k=g[k]
q&2&&A.b(e)
if(!(f>=0&&f<e.length))return A.a(e,f)
e[f]=k}},
lo(a5,a6,a7,a8,a9,b0){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=this,a0=a.b,a1=a.e,a2=B.a.N(1,a1)-1,a3=A.cH(a0,a1),a4=B.a.k(a5,a.e)*a3
for(a1=a7.length,s=a9.$flags|0,r=a5;r<a6;){q=new Uint8Array(3)
for(p=a4,o=0;o<a0;++o){if((o&a2)>>>0===0){n=a.d
m=p+1
if(!(p<n.length))return A.a(n,p)
n=n[p]
q[0]=n&255
q[1]=n>>>8&255
q[2]=n>>>16&255
p=m}n=b0+o
l=a8+o
if(!(l<a1))return A.a(a7,l)
l=a7[l]
k=l>>>8&255
j=q[0]
i=$.aS()
i.$flags&2&&A.b(i)
i[0]=j
j=$.b3()
if(0>=j.length)return A.a(j,0)
h=j[0]
i[0]=k
g=j[0]
f=$.pr()
f.$flags&2&&A.b(f)
f[0]=h*g
e=$.t4()
if(0>=e.length)return A.a(e,0)
d=(l>>>16&255)+(e[0]>>>5)>>>0&255
i[0]=q[1]
h=j[0]
i[0]=k
f[0]=h*j[0]
c=e[0]
i[0]=q[2]
h=j[0]
i[0]=d
f[0]=h*j[0]
b=e[0]
s&2&&A.b(a9)
if(!(n<a9.length))return A.a(a9,n)
a9[n]=(l&4278255360|d<<16|((l&255)+(c>>>5)>>>0)+(b>>>5)>>>0&255)>>>0}b0+=a0
a8+=a0;++r
if((r&a2)>>>0===0)a4+=a3}},
cp(a,b){return(((a&4278255360)>>>0)+((b&4278255360)>>>0)&4278255360|(a&16711935)+(b&16711935)&16711935)>>>0},
m5(b1,b2,b3,b4,b5,b6){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9=4278190080,b0=a8.b
if(b1===0){s=b3.length
if(!(b4<s))return A.a(b3,b4)
r=a8.cp(b3[b4],a9)
b5.$flags&2&&A.b(b5)
q=b5.length
if(!(b6<q))return A.a(b5,b6)
b5[b6]=r
p=b4+1
o=b6+1
n=b0-1
m=b5[b6]
for(r=b5.$flags|0,l=0;l<n;++l){k=p+l
if(!(k<s))return A.a(b3,k)
m=a8.cp(b3[k],m)
k=o+l
r&2&&A.b(b5)
if(!(k<q))return A.a(b5,k)
b5[k]=m}b4+=b0
b6+=b0;++b1}s=a8.e
j=B.a.N(1,s)
i=j-1
h=A.cH(b0,s)
g=B.a.k(b1,a8.e)*h
for(s=b3.length,r=~i,q=b5.length,f=b1;f<b2;){k=b6-b0
if(!(k>=0&&k<q))return A.a(b5,k)
e=b5[k]
if(!(b4<s))return A.a(b3,b4)
k=a8.cp(b3[b4],e)
b5.$flags&2&&A.b(b5)
if(!(b6<q))return A.a(b5,b6)
b5[b6]=k
for(d=g,c=1;c<b0;c=a1,d=b){k=a8.d
b=d+1
if(!(d<k.length))return A.a(k,d)
a=k[d]>>>8&15
a0=$.vb[a]
a1=((c&r)>>>0)+j
if(a1>b0)a1=b0
a2=b4+c
k=b6+c
a3=k-b0
a4=a1-c
if(a===0)for(a5=b5.$flags|0,l=0;l<a4;++l){a6=k+l
a7=a2+l
if(!(a7>=0&&a7<s))return A.a(b3,a7)
a7=a8.cp(b3[a7],a9)
a5&2&&A.b(b5)
if(!(a6>=0&&a6<q))return A.a(b5,a6)
b5[a6]=a7}else if(a===1){a5=k-1
if(!(a5>=0&&a5<q))return A.a(b5,a5)
m=b5[a5]
for(a5=b5.$flags|0,l=0;l<a4;++l){a6=a2+l
if(!(a6>=0&&a6<s))return A.a(b3,a6)
m=a8.cp(b3[a6],m)
a6=k+l
a5&2&&A.b(b5)
if(!(a6>=0&&a6<q))return A.a(b5,a6)
b5[a6]=m}}else for(l=0;l<a4;++l){a5=k+l
a6=a5-1
if(!(a6>=0&&a6<q))return A.a(b5,a6)
e=a0.$3(b5[a6],b5,a3+l)
a6=a2+l
if(!(a6>=0&&a6<s))return A.a(b3,a6)
a6=a8.cp(b3[a6],e)
b5.$flags&2&&A.b(b5)
if(!(a5>=0&&a5<q))return A.a(b5,a5)
b5[a5]=a6}}b4+=b0
b6+=b0;++f
if((f&i)>>>0===0)g+=h}},
lj(a,b,c){var s,r,q,p,o,n
for(s=a.length,r=a.$flags|0,q=0;q<c;++q){p=b+q
if(!(p<s))return A.a(a,p)
o=a[p]
n=o>>>8&255
r&2&&A.b(a)
a[p]=(o&4278255360|(o&16711935)+(n<<16|n)&16711935)>>>0}}}
A.mm.prototype={
ghN(){var s=this,r=s.d
if(r>1||s.e>=4||s.f>1||s.r!==0)return!1
return!0},
lt(a,b,c){var s,r,q,p,o,n,m=this
if(!m.ghN())return!1
s=m.e
if(!(s<4))return A.a(B.cN,s)
r=B.cN[s]
if(m.d===0){s=m.b
q=a*s
p=m.a
B.d.a1(c,q,q+b*s,p.a,p.d-p.b+q)}else{s=a+b
p=m.x
p===$&&A.c()
p.dx=c
o=p.c
if(m.y)s=p.jr(o.a,o.b,s)
else{n=p.cx
n.toString
p=p.eg(n,o.a,o.b,s,t.kX.a(p.glN()))
s=p}if(!s)return!1}if(r!=null){s=m.b
r.$6(s,m.c,s,a,b,c)}if(m.f===1)if(!m.jY(c,m.b,m.c,a,b))return!1
if(a+b>=m.c)m.w=!0
return!0},
jY(a,b,c,d,e){if(b<=0||c<=0||d<0||e<0||d+e>c)return!1
return!0}}
A.hw.prototype={
iT(a,b){var s=this,r=a.K()
s.w=0
s.f=(r&1)!==0
s.r=(r&2)===0
s.x=a.d-a.b
s.y=b-16}}
A.iT.prototype={}
A.ix.prototype={}
A.iy.prototype={}
A.fs.prototype={
gn(a){return this.a.length-this.b}}
A.fr.prototype={
cm(a,b){var s,r,q,p,o,n=b.d7()&255,m=this.a
if(!(a<m.length))return A.a(m,a)
s=m[a]
r=s.a
q=s.b+n
if(!(q<r.length))return A.a(r,q)
p=r[q].a-8
if(p>0){b.a+=8
o=b.d7()
m=m[a]
s=m.a
r=m.b+n
if(!(r<s.length))return A.a(s,r)
n=n+s[r].b+((o&B.a.L(1,p)-1)>>>0)}else m=s
s=b.a
r=m.a
m=m.b+n
if(!(m>=0&&m<r.length))return A.a(r,m)
m=r[m]
b.a=s+m.a
return m.b}}
A.ft.prototype={}
A.iA.prototype={
ff(a){var s=this.b=this.a,r=A.og(a)
s.e=a
s.b=s.a=r}}
A.eK.prototype={
a4(){return"WebPFormat."+this.b}}
A.eL.prototype={$iV:1}
A.fC.prototype={}
A.mn.prototype={
bA(a){var s=A.B(t.L.a(a),!1,null,0)
this.b=s
if(!this.fJ(s))return!1
return!0},
b3(a){var s,r=this,q=null,p=A.B(t.L.a(a),!1,q,0)
r.b=p
if(!r.fJ(p))return q
p=new A.fC(B.ah,A.i([],t.x))
r.a=p
s=r.b
s.toString
if(!r.hl(s,p))return q
p=r.a
switch(p.f.a){case 3:p.as=p.z.length
return p
case 2:s=r.b
s.toString
s.d=p.ay
if(!A.oS(s,p).cY())return q
p=r.a
p.as=p.z.length
return p
case 1:s=r.b
s.toString
s.d=p.ay
if(!A.oQ(s,p).cY())return q
p=r.a
p.as=p.z.length
return p
case 0:throw A.d(A.r("Unknown format for WebP"))}},
ap(a){var s,r,q,p,o=this,n=o.b
if(n==null||o.a==null)return null
s=o.a
if(s.e){s=s.z
r=s.length
if(a>=r)return null
if(!(a<r))return A.a(s,a)
q=s[a]
s=q.y
s===$&&A.c()
r=q.x
r===$&&A.c()
return o.fw(n.ca(s,r),a)}r=s.f
if(r===B.aI){p=n.ca(s.ch,s.ay)
n=o.a
n.toString
return A.oS(p,n).bW()}else if(r===B.bm){p=n.ca(s.ch,s.ay)
n=o.a
n.toString
return A.oQ(p,n).bW()}return null},
b6(a3,a4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=this,a2=null
if(a1.b3(t.L.a(a3))==null)return a2
s=a1.a.e
if(!s)return a1.ap(0)
for(s=t.N,r=t.P,q=a2,p=q,o=p,n=0;m=a1.a,n<m.as;++n){m=m.z
if(!(n<m.length))return A.a(m,n)
a4=m[n]
l=a1.ap(n)
if(l==null)continue
m=a4.e
l.y=m
if(o==null||p==null){k=a1.a
j=k.a
k=k.b
i=l.gck()
h=l.a
h=h==null?a2:h.gP()
if(h==null)h=B.f
g=l.y
f=a1.a
e=f.y
d=f.c
f=f.w
if(f.length===0)f=a2
else{f=new A.bC(f)
c=f.gn(0)
b=f.gn(0)
a=new A.cn(A.C(s,r))
a.ar(new A.ay(f,0,Math.min(c,b),0,!1))
f=a}a0=a1.a.r
o=A.a8(d,f,h,g,B.i,k,a0==null?a2:new A.c3("",B.ao,a0),e,i,a2,B.f,j,!1)
p=o}else{p=A.iF(p,!1,!1)
if(q!=null){k=q.f
k===$&&A.c()}else k=!1
if(k){k=q.a
j=q.b
i=q.c
h=q.d
A.rv(p,!1,$.rV(),k,k+i-1,j,j+h-1)}}p.y=m
m=a4.r
m===$&&A.c()
m=m?B.aL:B.aj
A.pc(p,l,m,a2,a2,a4.a,a4.b,a2,a2,a2,a2)
if(p!==o)o.bJ(p)
q=a4}return o},
fw(a,b){var s,r,q,p=null,o=A.i([],t.x),n=new A.fC(B.ah,o)
if(!this.hl(a,n))return p
if(n.f===B.ah)return p
n.as=this.a.as
if(n.e){s=o.length
if(b>=s)return p
if(!(b<s))return A.a(o,b)
r=o[b]
o=r.y
o===$&&A.c()
s=r.x
s===$&&A.c()
return this.fw(a.ca(o,s),b)}else{q=a.ca(n.ch,n.ay)
o=n.f
if(o===B.aI)return A.oS(q,n).bW()
else if(o===B.bm)return A.oQ(q,n).bW()}return p},
fJ(a){if(a.am(4)!=="RIFF")return!1
a.m()
if(a.am(4)!=="WEBP")return!1
return!0},
hl(a,b){var s,r,q,p,o,n,m,l,k,j,i,h,g
for(s=a.c,r=a.b;a.d<s;){q=a.am(4)
p=a.m()
o=p+1>>>1<<1>>>0
n=a.d
m=n-r
switch(q){case"VP8X":if(!this.kk(a,b))return!1
break
case"VP8 ":b.ay=m
b.ch=p
b.f=B.bm
break
case"VP8L":b.ay=m
b.ch=p
b.f=B.aI
break
case"ALPH":b.toString
n=a.a
l=a.e
k=J.P(n)
j=k.gn(n)
k=k.gn(n)
n=new A.ay(n,0,Math.min(j,k),0,l)
b.at=n
n.d=a.d
a.d+=o
break
case"ANIM":b.f=B.pi
i=a.m()
n=new Uint8Array(4)
n[0]=i>>>16&255
n[1]=i>>>8&255
n[2]=i&255
n[3]=i>>>24&255
b.c=new A.cT(n)
b.y=a.p()
break
case"ANMF":if(!this.kg(a,b,p))return!1
break
case"ICCP":b.toString
h=a.az(p)
a.d=a.d+(h.c-h.d)
b.r=h.a2()
break
case"EXIF":b.toString
b.w=a.am(p)
break
case"XMP ":b.toString
a.am(p)
break
default:a.d=n+o
break}n=a.d
g=o-(n-r-m)
if(g>0)a.d=n+g}if(!b.d)b.d=b.at!=null
return b.f!==B.ah},
kk(a,b){var s,r,q,p,o=a.K()
if((o&192)!==0)return!1
s=B.a.k(o,4)
r=B.a.k(o,1)
if((o&1)!==0)return!1
if(a.bs()!==0)return!1
q=a.bs()
p=a.bs()
b.a=q+1
b.b=p+1
b.e=(r&1)!==0
b.d=(s&1)!==0
return!0},
kg(a,b,c){var s=new A.iT(a.bs()*2,a.bs()*2,a.bs()+1,a.bs()+1,a.bs())
s.iT(a,c)
if(s.w!==0)return!1
B.b.t(b.z,s)
return!0}}
A.iB.prototype={
a4(){return"IccProfileCompression."+this.b}}
A.c3.prototype={}
A.iw.prototype={
a4(){return"FrameType."+this.b}}
A.c6.prototype={
gbO(){var s=this.x
return s===$?this.x=A.i([],t.Q):s},
iL(a,b,c){var s,r,q,p,o=this,n=a.b
if(n!=null)o.b=A.op(n,t.N,t.w)
n=a.d
if(n!=null){s=t.N
o.d=A.op(n,s,s)}B.b.t(o.gbO(),o)
if(!b&&a.gbO().length>1){r=a.gbO().length
for(n=t.Q,q=1;q<r;++q){p=a.x
if(p===$)p=a.x=A.i([],n)
if(!(q<p.length))return A.a(p,q)
o.bJ(A.iF(p[q],!1,!1))}}},
iM(a,b,c,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this
B.b.t(e.gbO(),e)
if(a7>4)throw A.d(A.r("An Image can only have 1-4 channels."))
if(a7===1)a8=B.bv
else if(a7===2)a8=B.bu
else if(a7===3){if(a8!==B.aQ&&a8!==B.am)a8=B.aQ}else if(a7===4)if(a8!==B.a6&&a8!==B.a5&&a8!==B.al&&a8!==B.a7)a8=B.a5
e.fU(b3,a4,d,a0,a5,a7,a9,b0,!1)
s=e.a
if(s==null)return
r=J.ak(s.gu(s))
q=J.U(b,c,null)
if(a0===B.y)b1=B.c.aU(b3*a7/8)
else if(a0===B.B){s=B.c.aU(b3*a7/4)
b1=s}else{s=b3*a7
if(a0===B.C)s=B.c.aU(s/2)
else{p=B.o5.i(0,a0)
p.toString
p=s*p
s=p}b1=s}o=e.a.gbt()
n=Math.min(b1,o)
for(m=0,l=0,k=0;k<a4;++k,l+=b1,m+=o)B.d.ao(r,m,m+n,A.a4(q,l,l+n))
if(a7===3&&a8===B.am)for(s=e.a,s=s.gG(s);s.C();){j=s.gJ()
i=j.gq()
j.sq(j.gA())
j.sA(i)}else{s=a7===4
if(s&&a8===B.al)for(s=e.a,s=s.gG(s);s.C();){j=s.gJ()
i=j.gq()
h=j.gB()
g=j.gA()
j.sq(j.gv())
j.sB(g)
j.sA(h)
j.sv(i)}else if(s&&a8===B.a7)for(s=e.a,s=s.gG(s);s.C();){j=s.gJ()
i=j.gq()
h=j.gB()
g=j.gA()
j.sq(j.gv())
j.sB(i)
j.sA(h)
j.sv(g)}else if(s&&a8===B.a6)for(s=e.a,s=s.gG(s);s.C();){j=s.gJ()
i=j.gq()
h=j.gB()
g=j.gA()
f=j.gv()
j.sq(g)
j.sB(h)
j.sA(i)
j.sv(f)}}},
bJ(a){var s=this
if(a==null)a=A.iF(s,!0,!0)
a.z=s.gbO().length
if(s.gbO().length===0||B.b.gd3(s.gbO())!==a)B.b.t(s.gbO(),a)
return a},
fU(a,b,c,d,e,f,g,h,i){var s,r=this
r.c=e
if(c!=null)r.e=A.kM(c)
s=!1
if(g==null)if(i)s=r.gP()===B.y||r.gP()===B.B||r.gP()===B.C||r.gP()===B.f||r.gP()===B.o
r.jj(a,b,d,f,s?r.jk(d,h,f):g)},
jj(a,b,c,d,e){var s,r,q=this,p=null
switch(c.a){case 0:if(e==null){s=B.c.aU(a*d/8)
r=new A.ef($,s,p,a,b,d)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}else{s=B.c.aU(a/8)
r=new A.ef($,s,e,a,b,1)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}break
case 1:if(e==null){s=B.c.aU(a*(d<<1>>>0)/8)
r=new A.eh($,s,p,a,b,d)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}else{s=B.c.aU(a/4)
r=new A.eh($,s,e,a,b,1)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}break
case 2:if(e==null){if(d===2)s=a
else if(d===4)s=a*2
else s=d===3?B.c.aU(a*1.5):B.c.aU(a/2)
r=new A.ej($,s,p,a,b,d)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}else{s=B.c.aU(a/2)
r=new A.ej($,s,e,a,b,1)
s=Math.max(s*b,1)
r.d=new Uint8Array(s)
q.a=r}break
case 3:if(e==null)q.a=A.q1(a,b,d)
else q.a=new A.ek(new Uint8Array(a*b),e,a,b,1)
break
case 4:s=a*b
if(e==null)q.a=new A.eg(new Uint16Array(s*d),p,a,b,d)
else q.a=new A.eg(new Uint16Array(s),e,a,b,1)
break
case 5:q.a=A.tV(a,b,d)
break
case 6:q.a=new A.fy(new Int8Array(a*b*d),a,b,d)
break
case 7:q.a=new A.fw(new Int16Array(a*b*d),a,b,d)
break
case 8:q.a=new A.fx(new Int32Array(a*b*d),a,b,d)
break
case 9:q.a=A.tT(a,b,d)
break
case 10:q.a=A.tU(a,b,d)
break
case 11:q.a=new A.fv(new Float64Array(a*b*4*d),a,b,d)
break}},
D(a){var s=this
return"Image("+s.gaR()+", "+s.ga8()+", "+s.gP().b+", "+s.gck()+")"},
gaR(){var s=this.a
s=s==null?null:s.a
return s==null?0:s},
ga8(){var s=this.a
s=s==null?null:s.b
return s==null?0:s},
gP(){var s=this.a
s=s==null?null:s.gP()
return s==null?B.f:s},
glM(){var s=this.e
return s==null?this.e=new A.cn(A.C(t.N,t.P)):s},
ip(a,b){var s=this,r=s.b;(r==null?s.b=A.C(t.N,t.w):r).h(0,a,b)
if(s.b.a===0)s.b=null},
gG(a){var s=this.a
return s.gG(s)},
gu(a){var s=this.a
s=s==null?null:s.gu(s)
if(s==null)s=B.d.gu(new Uint8Array(0))
return s},
a2(){var s=this.a
s=s==null?null:J.ak(s.gu(s))
return s==null?J.ak(this.gu(0)):s},
ig(a){var s=this,r=B.cQ.i(0,a),q=s.gck(),p=r!==q?s.lp(null,B.cQ.i(0,a)):s
r=p.a
r=r==null?null:r.ih(p!==s,a)
return r==null?s.a2():r},
gck(){var s=this.a
s=s==null?null:s.gU()
s=s==null?null:s.b
if(s==null){s=this.a
s=s==null?null:s.c}return s==null?0:s},
geR(){var s=this.a
return(s==null?null:s.gU())!=null},
hM(a,b){return a>=0&&b>=0&&a<this.gaR()&&b<this.ga8()},
ag(a,b,c){var s=this.a
s=s==null?null:s.ag(a,b,c)
return s==null?new A.ap():s},
f2(a,b){return this.ag(a,b,null)},
ii(a,b){if(a<0||a>=this.gaR()||b<0||b>=this.ga8())return new A.ap()
return this.ag(a,b,null)},
e6(a,b,c){var s
if(t.mK.b(c))if(c.gbg().gU()!=null)if(this.geR()){s=this.a
if(s!=null)s.a5(a,b,c.gY(),0,0)
return}s=this.a
if(s!=null)s.aB(a,b,c.gq(),c.gB(),c.gA(),c.gv())},
a5(a,b,c,d,e){var s=this.a
return s==null?null:s.a5(a,b,c,d,e)},
gH(){var s=this.a
s=s==null?null:s.gH()
return s==null?0:s},
b5(a,b){var s=this.a
return s==null?null:s.b5(0,b)},
cD(a){return this.b5(0,null)},
eL(a7,a8,a9){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1,a2,a3,a4,a5=this,a6=null
if(a8==null)a8=a5.gP()
if(a9==null)a9=a5.gck()
a7=B.cT.i(0,a8)
s=!1
if(a8===a5.gP())if(a9===a5.gck()){r=a5.a
s=(r==null?a6:r.gU())==null}if(s){q=A.iF(a5,!1,!1)
return q}for(s=a5.gbO(),r=s.length,p=t.N,o=t.p,n=a6,m=0;m<s.length;s.length===r||(0,A.I)(s),++m,n=d){l=s[m]
k=l.a
j=k==null
i=j?a6:k.a
if(i==null)i=0
k=j?a6:k.b
if(k==null)k=0
j=l.e
j=j==null?a6:A.kM(j)
h=l.c
if(h==null)h=a6
else{g=h.a
f=h.b
h=h.c
h=new A.c3(g,f,new Uint8Array(h.subarray(0,A.bj(0,a6,h.length))))}g=l.f
g=g==null?a6:new A.c0(new Uint8Array(A.A(g.a)))
f=l.w
e=l.r
q=A.a8(g,j,a8,l.y,f,k,h,e,a9,a6,B.f,i,!1)
k=l.d
q.smj(k!=null?A.op(k,p,p):a6)
if(n!=null){n.bJ(q)
d=n}else d=q
k=q.a
c=k==null?a6:k.gU()
k=q.a
k=k==null?a6:k.gU()
b=k==null?a6:k.gP()
if(b==null)b=a8
k=l.a
if(c!=null){a=A.C(o,o)
a0=k==null?a6:k.ag(0,0,a6)
if(a0==null)a0=new A.ap()
for(k=q.a,k=k.gG(k),a1=a6,a2=0;k.C();){a3=k.gJ()
a4=A.rD(B.c.cG(a0.gae()*255),B.c.cG(a0.gaa()*255),B.c.cG(a0.gad()*255),0)
if(a.W(a4)){j=a.i(0,a4)
j.toString
a3.sY(j)}else{a.h(0,a4,a2)
a3.sY(a2)
a1=A.pd(a0,a7,b,a9,a1)
c.bj(a2,a1.gq(),a1.gB(),a1.gA());++a2}a0.C()}}else{a0=k==null?a6:k.ag(0,0,a6)
if(a0==null)a0=new A.ap()
for(k=q.a,k=k.gG(k);k.C();){A.pd(a0,a7,a6,a6,k.gJ())
a0.C()}}}n.toString
return n},
lp(a,b){return this.eL(a,null,b)},
lq(a,b){return this.eL(null,a,b)},
hy(a){return this.eL(null,null,a)},
lk(a){var s,r,q,p
t.je.a(a)
if(this.d==null){s=t.N
this.d=A.C(s,s)}for(s=new A.a3(a,a.r,a.e,A.l(a).l("a3<1>"));s.C();){r=s.d
q=this.d
q.toString
p=a.i(0,r)
p.toString
q.h(0,r,p)}},
jk(a,b,c){var s,r=65536
switch(b.a){case 0:return null
case 1:return null
case 2:return null
case 3:s=a===B.o?r:256
return new A.bG(new Uint8Array(s*c),s,c)
case 4:s=a===B.o?r:256
return new A.h5(new Uint16Array(s*c),s,c)
case 5:s=a===B.o?r:256
return new A.h6(new Uint32Array(s*c),s,c)
case 6:s=a===B.o?r:256
return new A.h4(new Int8Array(s*c),s,c)
case 7:s=a===B.o?r:256
return new A.h2(new Int16Array(s*c),s,c)
case 8:s=a===B.o?r:256
return new A.h3(new Int32Array(s*c),s,c)
case 9:s=a===B.o?r:256
return new A.h_(new Uint16Array(s*c),s,c)
case 10:s=a===B.o?r:256
return new A.h0(new Float32Array(s*c),s,c)
case 11:s=a===B.o?r:256
return new A.h1(new Float64Array(s*c),s,c)}},
smj(a){this.d=t.lG.a(a)}}
A.aG.prototype={
gU(){return null},
ih(a,b){var s,r,q,p,o,n,m,l=this
if(b==null)return J.ak(l.gu(l))
s=l.c
if(s===4){s=b===B.al
if(s||b===B.a7||b===B.a6){r=a?l:l.O()
if(s)for(s=r.gG(r);s.C();){q=s.gJ()
p=q.gq()
o=q.gB()
n=q.gA()
q.sq(q.gv())
q.sB(n)
q.sA(o)
q.sv(p)}else if(b===B.a7)for(s=r.gG(r);s.C();){q=s.gJ()
p=q.gq()
o=q.gB()
n=q.gA()
q.sq(q.gv())
q.sB(p)
q.sA(o)
q.sv(n)}else if(b===B.a6)for(s=r.gG(r);s.C();){q=s.gJ()
p=q.gq()
o=q.gB()
n=q.gA()
m=q.gv()
q.sq(n)
q.sB(o)
q.sA(p)
q.sv(m)}return J.ak(r.gu(r))}}else if(s===3)if(b===B.am){r=a?l:l.O()
for(s=r.gG(r);s.C();){q=s.gJ()
p=q.gq()
q.sq(q.gA())
q.sA(p)}return J.ak(r.gu(r))}return J.ak(l.gu(l))}}
A.ed.prototype={
av(a){var s=this,r=s.d
if(a)r=new Uint16Array(r.length)
else r=new Uint16Array(A.A(r))
return new A.ed(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.E},
gu(a){return B.r.gu(this.d)},
gbt(){return this.a*this.c*2},
gG(a){return A.ou(this)},
bi(a,b,c,d,e){return A.bH(A.ou(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){return 1},
ag(a,b,c){if(c==null||!(c instanceof A.dr)||c.d!==this)c=A.ou(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*this.a*r+a*r
r=this.d
s=A.a2(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=A.a2(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=A.a2(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=A.a2(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=A.a2(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=A.a2(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=A.a2(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=A.a2(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataFloat16("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.ee.prototype={
av(a){var s=this,r=s.d
if(a)r=new Float32Array(r.length)
else r=new Float32Array(A.A(r))
return new A.ee(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.H},
gu(a){return B.u.gu(this.d)},
gG(a){return A.ov(this)},
bi(a,b,c,d,e){return A.bH(A.ov(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){return 1},
gbt(){return this.a*this.c*4},
ag(a,b,c){if(c==null||!(c instanceof A.ds)||c.d!==this)c=A.ov(this)
c.a3(a,b)
return c},
aS(a,b,c){var s=this.c,r=b*this.a*s+a*s
s=this.d
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=c},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=c
if(q>1){r=p+1
if(!(r<s))return A.a(o,r)
o[r]=d
if(q>2){q=p+2
if(!(q<s))return A.a(o,q)
o[q]=e}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=c
if(q>1){r=p+1
if(!(r<s))return A.a(o,r)
o[r]=d
if(q>2){r=p+2
if(!(r<s))return A.a(o,r)
o[r]=e
if(q>3){q=p+3
if(!(q<s))return A.a(o,q)
o[q]=f}}}},
D(a){return"ImageDataFloat32("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.fv.prototype={
av(a){var s=this,r=s.d
if(a)r=new Float64Array(r.length)
else r=new Float64Array(A.A(r))
return new A.fv(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.P},
gu(a){return B.a2.gu(this.d)},
gn(a){return this.d.byteLength},
gG(a){return A.ow(this)},
bi(a,b,c,d,e){return A.bH(A.ow(this),b,c,d,e)},
gH(){return 1},
gbt(){return this.a*this.c*8},
ag(a,b,c){if(c==null||!(c instanceof A.dt)||c.d!==this)c=A.ow(this)
c.a3(a,b)
return c},
aS(a,b,c){var s=this.c,r=b*this.a*s+a*s
s=this.d
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=c},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=c
if(q>1){r=p+1
if(!(r<s))return A.a(o,r)
o[r]=d
if(q>2){q=p+2
if(!(q<s))return A.a(o,q)
o[q]=e}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=c
if(q>1){r=p+1
if(!(r<s))return A.a(o,r)
o[r]=d
if(q>2){r=p+2
if(!(r<s))return A.a(o,r)
o[r]=e
if(q>3){q=p+3
if(!(q<s))return A.a(o,q)
o[q]=f}}}},
D(a){return"ImageDataFloat64("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.fw.prototype={
av(a){var s=this,r=s.d
if(a)r=new Int16Array(r.length)
else r=new Int16Array(A.A(r))
return new A.fw(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.R},
gu(a){return B.ac.gu(this.d)},
gG(a){return A.ox(this)},
bi(a,b,c,d,e){return A.bH(A.ox(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){return 32767},
gbt(){return this.a*this.c*2},
ag(a,b,c){if(c==null||!(c instanceof A.du)||c.d!==this)c=A.ox(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*this.a*r+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataInt16("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.fx.prototype={
av(a){var s=this,r=s.d
if(a)r=new Int32Array(r.length)
else r=new Int32Array(A.A(r))
return new A.fx(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.S},
gu(a){return B.m.gu(this.d)},
gbt(){return this.a*this.c*4},
gG(a){return A.oy(this)},
bi(a,b,c,d,e){return A.bH(A.oy(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){return 2147483647},
ag(a,b,c){if(c==null||!(c instanceof A.dv)||c.d!==this)c=A.oy(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*this.a*r+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataInt32("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.fy.prototype={
av(a){var s=this,r=s.d
if(a)r=new Int8Array(r.length)
else r=new Int8Array(A.A(r))
return new A.fy(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.Q},
gu(a){return B.ad.gu(this.d)},
gbt(){return this.a*this.c},
gG(a){return A.oz(this)},
bi(a,b,c,d,e){return A.bH(A.oz(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){return 127},
ag(a,b,c){if(c==null||!(c instanceof A.dw)||c.d!==this)c=A.oz(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*(this.a*r)+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*(this.a*q)+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*(this.a*q)+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataInt8("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.ef.prototype={
mw(a,b,c){var s=Math.max(this.e*b,1)
s=new Uint8Array(s)
this.d!==$&&A.bO()
this.d=s},
av(a){var s,r=this,q=r.d
if(a){q===$&&A.c()
q=new Uint8Array(q.length)}else{q===$&&A.c()
q=new Uint8Array(A.A(q))}s=r.f
s=s==null?null:s.O()
return new A.ef(q,r.e,s,r.a,r.b,r.c)},
O(){return this.av(!1)},
gP(){return B.y},
gn(a){var s=this.d
s===$&&A.c()
return s.byteLength},
gH(){var s=this.f
s=s==null?null:s.gH()
return s==null?1:s},
gu(a){var s=this.d
s===$&&A.c()
return B.d.gu(s)},
gG(a){return A.h7(this)},
bi(a,b,c,d,e){return A.bH(A.h7(this),b,c,d,e)},
ag(a,b,c){if(c==null||!(c instanceof A.dx)||c.f!==this)c=A.h7(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h7(r):s).a3(a,b)
r.r.aD(0,c)},
a5(a,b,c,d,e){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h7(r):s).a3(a,b)
r.r.aC(c,d,e)},
aB(a,b,c,d,e,f){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h7(r):s).a3(a,b)
r.r.an(c,d,e,f)},
D(a){return"ImageDataUint1("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){},
gbt(){return this.e},
gU(){return this.f}}
A.eg.prototype={
av(a){var s,r=this,q=r.d
if(a)q=new Uint16Array(q.length)
else q=new Uint16Array(A.A(q))
s=r.e
s=s==null?null:s.O()
return new A.eg(q,s,r.a,r.b,r.c)},
O(){return this.av(!1)},
gP(){return B.o},
gu(a){return B.r.gu(this.d)},
gH(){var s=this.e
s=s==null?null:s.gH()
return s==null?65535:s},
gbt(){return this.a*this.c*2},
gG(a){return A.oA(this)},
bi(a,b,c,d,e){return A.bH(A.oA(this),b,c,d,e)},
gn(a){return this.d.byteLength},
ag(a,b,c){if(c==null||!(c instanceof A.dy)||c.d!==this)c=A.oA(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*this.a*r+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataUint16("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){},
gU(){return this.e}}
A.eh.prototype={
mx(a,b,c){var s=Math.max(this.e*b,1)
s=new Uint8Array(s)
this.d!==$&&A.bO()
this.d=s},
av(a){var s,r=this,q=r.d
if(a){q===$&&A.c()
q=new Uint8Array(q.length)}else{q===$&&A.c()
q=new Uint8Array(A.A(q))}s=r.f
s=s==null?null:s.O()
return new A.eh(q,r.e,s,r.a,r.b,r.c)},
O(){return this.av(!1)},
gP(){return B.B},
gu(a){var s=this.d
s===$&&A.c()
return B.d.gu(s)},
gG(a){return A.h8(this)},
bi(a,b,c,d,e){return A.bH(A.h8(this),b,c,d,e)},
gn(a){var s=this.d
s===$&&A.c()
return s.byteLength},
gH(){var s=this.f
s=s==null?null:s.gH()
return s==null?3:s},
ag(a,b,c){if(c==null||!(c instanceof A.dz)||c.f!==this)c=A.h8(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h8(r):s).a3(a,b)
r.r.aE(0,c)},
a5(a,b,c,d,e){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h8(r):s).a3(a,b)
r.r.aC(c,d,e)},
aB(a,b,c,d,e,f){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h8(r):s).a3(a,b)
r.r.an(c,d,e,f)},
D(a){return"ImageDataUint2("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){},
gbt(){return this.e},
gU(){return this.f}}
A.ei.prototype={
av(a){var s=this,r=s.d
if(a)r=new Uint32Array(r.length)
else r=new Uint32Array(A.A(r))
return new A.ei(r,s.a,s.b,s.c)},
O(){return this.av(!1)},
gP(){return B.I},
gu(a){return B.l.gu(this.d)},
gbt(){return this.a*this.c*4},
gH(){return 4294967295},
gG(a){return A.oB(this)},
bi(a,b,c,d,e){return A.bH(A.oB(this),b,c,d,e)},
gn(a){return this.d.byteLength},
ag(a,b,c){if(c==null||!(c instanceof A.dA)||c.d!==this)c=A.oB(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*this.a*r+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*this.a*q+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataUint32("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){}}
A.ej.prototype={
my(a,b,c){var s=Math.max(this.e*b,1)
s=new Uint8Array(s)
this.d!==$&&A.bO()
this.d=s},
av(a){var s,r=this,q=r.d
if(a){q===$&&A.c()
q=new Uint8Array(q.length)}else{q===$&&A.c()
q=new Uint8Array(A.A(q))}s=r.f
s=s==null?null:s.O()
return new A.ej(q,r.e,s,r.a,r.b,r.c)},
O(){return this.av(!1)},
gP(){return B.C},
gu(a){var s=this.d
s===$&&A.c()
return B.d.gu(s)},
gG(a){return A.h9(this)},
bi(a,b,c,d,e){return A.bH(A.h9(this),b,c,d,e)},
gn(a){var s=this.d
s===$&&A.c()
return s.byteLength},
gH(){var s=this.f
s=s==null?null:s.gH()
return s==null?15:s},
ag(a,b,c){if(c==null||!(c instanceof A.dB)||c.e!==this)c=A.h9(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h9(r):s).a3(a,b)
r.r.aF(0,c)},
a5(a,b,c,d,e){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h9(r):s).a3(a,b)
r.r.aC(c,d,e)},
aB(a,b,c,d,e,f){var s,r=this
if(r.c<1)return
s=r.r;(s==null?r.r=A.h9(r):s).a3(a,b)
r.r.an(c,d,e,f)},
D(a){return"ImageDataUint4("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){},
gbt(){return this.e},
gU(){return this.f}}
A.ek.prototype={
av(a){var s,r=this,q=r.d
if(a)q=new Uint8Array(q.length)
else q=new Uint8Array(A.A(q))
s=r.e
s=s==null?null:s.O()
return new A.ek(q,s,r.a,r.b,r.c)},
O(){return this.av(!1)},
gP(){return B.f},
gu(a){return B.d.gu(this.d)},
gbt(){return this.a*this.c},
gG(a){return A.lL(this)},
bi(a,b,c,d,e){return A.bH(A.lL(this),b,c,d,e)},
gn(a){return this.d.byteLength},
gH(){var s=this.e
s=s==null?null:s.gH()
return s==null?255:s},
ag(a,b,c){if(c==null||!(c instanceof A.dC)||c.d!==this)c=A.lL(this)
c.a3(a,b)
return c},
aS(a,b,c){var s,r=this.c,q=b*(this.a*r)+a*r
r=this.d
s=B.c.j(c)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s},
a5(a,b,c,d,e){var s,r,q=this.c,p=b*(this.a*q)+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){q=p+2
n=B.c.j(e)
if(!(q<s))return A.a(o,q)
o[q]=n}}},
aB(a,b,c,d,e,f){var s,r,q=this.c,p=b*(this.a*q)+a*q,o=this.d,n=B.c.j(c)
o.$flags&2&&A.b(o)
s=o.length
if(!(p>=0&&p<s))return A.a(o,p)
o[p]=n
if(q>1){n=p+1
r=B.c.j(d)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>2){n=p+2
r=B.c.j(e)
if(!(n<s))return A.a(o,n)
o[n]=r
if(q>3){q=p+3
n=B.c.j(f)
if(!(q<s))return A.a(o,q)
o[q]=n}}}},
D(a){return"ImageDataUint8("+this.a+", "+this.b+", "+this.c+")"},
b5(a,b){var s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=b==null?g:A.pd(b,g,B.f,g,g),e=h.c
if(e===1){s=f==null?0:B.a.M(A.t(f.gq()),0,255)
e=h.d
B.d.a_(e,0,e.length,s)}else if(e===2){e=f==null
s=e?0:B.a.M(A.t(f.gq()),0,255)
r=e?0:B.a.M(A.t(f.gB()),0,255)
q=J.px(B.d.gu(h.d),0,null)
B.r.a_(q,0,q.length,(r<<8|s)>>>0)}else if(e===4){e=f==null
s=e?0:B.a.M(A.t(f.gq()),0,255)
r=e?0:B.a.M(A.t(f.gB()),0,255)
p=e?0:B.a.M(A.t(f.gA()),0,255)
o=e?0:B.a.M(A.t(f.gv()),0,255)
n=J.aD(B.d.gu(h.d),0,null)
B.l.a_(n,0,n.length,(o<<24|p<<16|r<<8|s)>>>0)}else{e=f==null
s=e?0:B.a.M(A.t(f.gq()),0,255)
r=e?0:B.a.M(A.t(f.gB()),0,255)
p=e?0:B.a.M(A.t(f.gA()),0,255)
for(m=A.lL(h),e=m.d,l=e.c>0,e=e.d,k=e.$flags|0;m.C();){if(l){j=m.c
i=B.c.j(B.a.M(s,0,255))
k&2&&A.b(e)
if(!(j>=0&&j<e.length))return A.a(e,j)
e[j]=i}m.sB(r)
m.sA(p)}}},
gU(){return this.e}}
A.br.prototype={}
A.h_.prototype={
O(){return new A.h_(new Uint16Array(A.A(this.c)),this.a,this.b)},
gP(){return B.E},
gH(){return 1},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=A.a2(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=A.a2(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=A.a2(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=A.a2(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s,r
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
s=s[a]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
return r[s]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]
s=$.a1
s=s!=null?s:A.ab()
if(!(r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h0.prototype={
O(){return new A.h0(new Float32Array(A.A(this.c)),this.a,this.b)},
gP(){return B.H},
gH(){return 1},
V(a,b,c){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=c}},
bj(a,b,c,d){var s,r,q,p=this.b
a*=p
s=this.c
s.$flags&2&&A.b(s)
r=s.length
if(!(a>=0&&a<r))return A.a(s,a)
s[a]=b
if(p>1){q=a+1
if(!(q<r))return A.a(s,q)
s[q]=c
if(p>2){p=a+2
if(!(p<r))return A.a(s,p)
s[p]=d}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h1.prototype={
O(){return new A.h1(new Float64Array(A.A(this.c)),this.a,this.b)},
gP(){return B.P},
gH(){return 1},
V(a,b,c){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=c}},
bj(a,b,c,d){var s,r,q,p=this.b
a*=p
s=this.c
s.$flags&2&&A.b(s)
r=s.length
if(!(a>=0&&a<r))return A.a(s,a)
s[a]=b
if(p>1){q=a+1
if(!(q<r))return A.a(s,q)
s[q]=c
if(p>2){p=a+2
if(!(p<r))return A.a(s,p)
s[p]=d}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h2.prototype={
O(){return new A.h2(new Int16Array(A.A(this.c)),this.a,this.b)},
gP(){return B.R},
gH(){return 32767},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h3.prototype={
O(){return new A.h3(new Int32Array(A.A(this.c)),this.a,this.b)},
gP(){return B.S},
gH(){return 2147483647},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h4.prototype={
O(){return new A.h4(new Int8Array(A.A(this.c)),this.a,this.b)},
gP(){return B.Q},
gH(){return 127},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h5.prototype={
O(){return new A.h5(new Uint16Array(A.A(this.c)),this.a,this.b)},
gP(){return B.o},
gH(){return 65535},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.h6.prototype={
O(){return new A.h6(new Uint32Array(A.A(this.c)),this.a,this.b)},
gP(){return B.I},
gH(){return 4294967295},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s
a*=this.b
s=this.c
if(!(a>=0&&a<s.length))return A.a(s,a)
return s[a]},
b1(a){var s,r=this.b
if(r<2)return 0
s=this.c
r=a*r+1
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
b0(a){var s,r=this.b
if(r<3)return 0
s=this.c
r=a*r+2
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
ba(a){var s,r=this.b
if(r<4)return 0
s=this.c
r=a*r+3
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.bG.prototype={
O(){return A.qk(this)},
gP(){return B.f},
gH(){return 255},
V(a,b,c){var s,r,q=this.b
if(b<q){s=this.c
q=a*q+b
r=B.a.j(c)
s.$flags&2&&A.b(s)
if(!(q>=0&&q<s.length))return A.a(s,q)
s[q]=r}},
bj(a,b,c,d){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.c.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.c.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){o=a+2
r=B.c.j(d)
if(!(o<q))return A.a(s,o)
s[o]=r}}},
dl(a,b,c,d,e){var s,r,q,p,o=this.b
a*=o
s=this.c
r=B.a.j(b)
s.$flags&2&&A.b(s)
q=s.length
if(!(a>=0&&a<q))return A.a(s,a)
s[a]=r
if(o>1){r=a+1
p=B.a.j(c)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>2){r=a+2
p=B.a.j(d)
if(!(r<q))return A.a(s,r)
s[r]=p
if(o>3){o=a+3
r=B.a.j(e)
if(!(o<q))return A.a(s,o)
s[o]=r}}}},
b9(a,b){var s,r=this.b
if(b<r){s=this.c
r=a*r+b
if(!(r>=0&&r<s.length))return A.a(s,r)
r=s[r]}else r=0
return r},
b2(a){var s,r
a*=this.b
s=this.c
r=s.length
if(a>=r)return 0
if(!(a>=0))return A.a(s,a)
return s[a]},
b1(a){var s,r,q=this.b
if(q<2)return 0
a*=q
q=this.c
s=q.length
if(a>=s)return 0
r=a+1
if(!(r>=0&&r<s))return A.a(q,r)
return q[r]},
b0(a){var s,r,q=this.b
if(q<3)return 0
a*=q
q=this.c
s=q.length
if(a>=s)return 0
r=a+2
if(!(r>=0&&r<s))return A.a(q,r)
return q[r]},
ba(a){var s,r,q=this.b
if(q<4)return 255
a*=q
q=this.c
s=q.length
if(a>=s)return 0
r=a+3
if(!(r>=0&&r<s))return A.a(q,r)
return q[r]},
bE(a,b){return this.V(a,0,b)},
bD(a,b){return this.V(a,1,b)},
bC(a,b){return this.V(a,2,b)},
bB(a,b){return this.V(a,3,b)}}
A.dr.prototype={
O(){var s=this
return new A.dr(s.a,s.b,s.c,s.d)},
gP(){return B.E},
gn(a){return this.d.c},
gU(){return null},
gH(){return 1},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=A.a2(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=A.a2(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r,q=this.d
if(q.c>1){q=q.d
s=this.c+1
r=A.a2(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r,q=this.d
if(q.c>2){q=q.d
s=this.c+2
r=A.a2(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=$.a1
r=r!=null?r:A.ab()
if(!(s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=1
return r},
sv(a){var s,r,q=this.d
if(q.c>3){q=q.d
s=this.c+3
r=A.a2(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gae(){return this.gq()/1},
sae(a){this.sq(a)},
gaa(){return this.gB()/1},
saa(a){this.sB(a)},
gad(){return this.gA()/1},
sad(a){this.sA(a)},
gah(){return this.gv()/1},
sah(a){this.sv(a)},
gaq(){return A.aj(this)},
ak(a){var s=this
if(s.d.c>0){s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())}},
aC(a,b,c){var s,r,q,p=this,o=p.d,n=o.c
if(n>0){o=o.d
s=p.c
r=A.a2(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){s=p.c+1
r=A.a2(b)
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>2){n=p.c+2
s=A.a2(c)
if(!(n>=0&&n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p=this,o=p.d,n=o.c
if(n>0){o=o.d
s=p.c
r=A.a2(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){s=p.c+1
r=A.a2(b)
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>2){s=p.c+2
r=A.a2(c)
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>3){n=p.c+3
s=A.a2(d)
if(!(n>=0&&n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.dr){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.ds.prototype={
O(){var s=this
return new A.ds(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 1},
gP(){return B.H},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=c}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=1
return r},
sv(a){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gae(){return this.gq()/1},
sae(a){this.sq(a)},
gaa(){return this.gB()/1},
saa(a){this.sB(a)},
gad(){return this.gA()/1},
sad(a){this.sA(a)},
gah(){return this.gv()/1},
sah(a){this.sv(a)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q=this.d,p=q.d,o=this.c
p.$flags&2&&A.b(p)
s=p.length
if(!(o>=0&&o<s))return A.a(p,o)
p[o]=a
q=q.c
if(q>1){r=o+1
if(!(r<s))return A.a(p,r)
p[r]=b
if(q>2){q=o+2
if(!(q<s))return A.a(p,q)
p[q]=c}}},
an(a,b,c,d){var s,r,q=this.d,p=q.d,o=this.c
p.$flags&2&&A.b(p)
s=p.length
if(!(o>=0&&o<s))return A.a(p,o)
p[o]=a
q=q.c
if(q>1){r=o+1
if(!(r<s))return A.a(p,r)
p[r]=b
if(q>2){r=o+2
if(!(r<s))return A.a(p,r)
p[r]=c
if(q>3){q=o+3
if(!(q<s))return A.a(p,q)
p[q]=d}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.ds){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.dt.prototype={
O(){var s=this
return new A.dt(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 1},
gP(){return B.P},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=c}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=1
return r},
sv(a){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
r.$flags&2&&A.b(r)
if(!(s>=0&&s<r.length))return A.a(r,s)
r[s]=a}},
gae(){return this.gq()/1},
sae(a){this.sq(a)},
gaa(){return this.gB()/1},
saa(a){this.sB(a)},
gad(){return this.gA()/1},
sad(a){this.sA(a)},
gah(){return this.gv()/1},
sah(a){this.sv(a)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q=this.d,p=q.d,o=this.c
p.$flags&2&&A.b(p)
s=p.length
if(!(o>=0&&o<s))return A.a(p,o)
p[o]=a
q=q.c
if(q>1){r=o+1
if(!(r<s))return A.a(p,r)
p[r]=b
if(q>2){q=o+2
if(!(q<s))return A.a(p,q)
p[q]=c}}},
an(a,b,c,d){var s,r,q=this.d,p=q.d,o=this.c
p.$flags&2&&A.b(p)
s=p.length
if(!(o>=0&&o<s))return A.a(p,o)
p[o]=a
q=q.c
if(q>1){r=o+1
if(!(r<s))return A.a(p,r)
p[r]=b
if(q>2){r=o+2
if(!(r<s))return A.a(p,r)
p[r]=c
if(q>3){q=o+3
if(!(q<s))return A.a(p,q)
p[q]=d}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.dt){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.du.prototype={
O(){var s=this
return new A.du(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 32767},
gP(){return B.R},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r,q=this.d
if(q.c>1){q=q.d
s=this.c+1
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r,q=this.d
if(q.c>2){q=q.d
s=this.c+2
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=32767
return r},
sv(a){var s,r,q=this.d
if(q.c>3){q=q.d
s=this.c+3
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gae(){return this.gq()/32767},
sae(a){this.sq(a*32767)},
gaa(){return this.gB()/32767},
saa(a){this.sB(a*32767)},
gad(){return this.gA()/32767},
sad(a){this.sA(a*32767)},
gah(){return this.gv()/32767},
sah(a){this.sv(a*32767)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.du){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.dv.prototype={
O(){var s=this
return new A.dv(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 2147483647},
gP(){return B.S},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r,q=this.d
if(q.c>1){q=q.d
s=this.c+1
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r,q=this.d
if(q.c>2){q=q.d
s=this.c+2
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=2147483647
return r},
sv(a){var s,r,q=this.d
if(q.c>3){q=q.d
s=this.c+3
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gae(){return this.gq()/2147483647},
sae(a){this.sq(a*2147483647)},
gaa(){return this.gB()/2147483647},
saa(a){this.sB(a*2147483647)},
gad(){return this.gA()/2147483647},
sad(a){this.sA(a*2147483647)},
gah(){return this.gv()/2147483647},
sah(a){this.sv(a*2147483647)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.dv){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.dw.prototype={
O(){var s=this
return new A.dw(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 127},
gP(){return B.Q},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r,q=this.d
if(q.c>1){q=q.d
s=this.c+1
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r,q=this.d
if(q.c>2){q=q.d
s=this.c+2
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=127
return r},
sv(a){var s,r,q=this.d
if(q.c>3){q=q.d
s=this.c+3
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gae(){return this.gq()/127},
sae(a){this.sq(a*127)},
gaa(){return this.gB()/127},
saa(a){this.sB(a*127)},
gad(){return this.gA()/127},
sad(a){this.sA(a*127)},
gah(){return this.gv()/127},
sah(a){this.sv(a*127)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.dw){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.jo.prototype={
C(){var s=this,r=s.a
if(r.gb8()+1>s.d){r.a3(s.b,r.gb_()+1)
return r.gb_()<=s.e}return r.C()},
gJ(){return this.a},
$iK:1}
A.dx.prototype={
O(){var s=this
return new A.dx(s.a,s.b,s.c,s.d,s.e,s.f)},
gn(a){var s=this.f,r=s.f
r=r==null?null:r.b
return r==null?s.c:r},
gU(){return this.f.f},
gH(){return this.f.gH()},
gP(){return B.y},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.f
r=b*s.e
q.e=r
s=a*s.c
q.c=r+B.a.k(s,3)
q.d=s&7},
gJ(){return this},
C(){var s,r=this,q=++r.a,p=r.f
if(q===p.a){r.a=0
q=++r.b
r.d=0;++r.c
r.e=r.e+p.e
return q<p.b}s=p.c
if(p.f!=null||s===1){if(++r.d>7){r.d=0;++r.c}}else{q*=s
r.d=q&7
r.c=r.e+B.a.k(q,3)}q=r.c
p=p.d
p===$&&A.c()
return q<p.byteLength},
ey(a){var s,r,q=this.c,p=7-(this.d+a)
if(p<0){p+=8;++q}s=this.f.d
s===$&&A.c()
r=s.length
if(q>=r)return 0
if(!(q>=0))return A.a(s,q)
return B.a.X(s[q],p)&1},
bk(a){var s=this.f,r=s.f
if(r==null)s=s.c>a?this.ey(a):0
else s=r.b9(this.ey(0),a)
return s},
aD(a,b){var s,r,q,p,o,n,m=this.f
if(a>=m.c)return
s=this.c
r=7-(this.d+a)
if(r<0){++s
r+=8}q=m.d
q===$&&A.c()
if(!(s>=0&&s<q.length))return A.a(q,s)
p=q[s]
o=B.a.M(B.c.j(b),0,1)
if(!(r>=0&&r<8))return A.a(B.cg,r)
n=B.cg[r]
q=B.a.L(o,r)
m=m.d
m.$flags&2&&A.b(m)
if(!(s<m.length))return A.a(m,s)
m[s]=(p&n|q)>>>0},
i(a,b){return this.bk(b)},
h(a,b,c){return this.aD(b,c)},
gY(){return this.ey(0)},
sY(a){this.aD(0,a)},
gq(){return this.bk(0)},
sq(a){this.aD(0,a)},
gB(){return this.bk(1)},
sB(a){this.aD(1,a)},
gA(){return this.bk(2)},
sA(a){this.aD(2,a)},
gv(){var s=this.f
return s.f==null&&s.c<4?s.gH():this.bk(3)},
sv(a){this.aD(3,a)},
gae(){return this.bk(0)/this.f.gH()},
sae(a){this.aD(0,a*this.f.gH())},
gaa(){return this.bk(1)/this.f.gH()},
saa(a){this.aD(1,a*this.f.gH())},
gad(){return this.bk(2)/this.f.gH()},
sad(a){this.aD(2,a*this.f.gH())},
gah(){return this.gv()/this.f.gH()},
sah(a){this.aD(3,a*this.f.gH())},
gaq(){return A.aj(this)},
ak(a){var s=this
s.aD(0,a.gq())
s.aD(1,a.gB())
s.aD(2,a.gA())
s.aD(3,a.gv())},
aC(a,b,c){var s=this,r=s.f.c
if(r>0){s.aD(0,a)
if(r>1){s.aD(1,b)
if(r>2)s.aD(2,c)}}},
an(a,b,c,d){var s=this,r=s.f.c
if(r>0){s.aD(0,a)
if(r>1){s.aD(1,b)
if(r>2){s.aD(2,c)
if(r>3)s.aD(3,d)}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p=this
if(b==null)return!1
if(b instanceof A.dx){s=A.v(p,A.l(p).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=p.f
r=s.f
q=r!=null?r.b:s.c
s=J.P(b)
if(s.gn(b)!==q)return!1
if(p.bk(0)!==s.i(b,0))return!1
if(q>1){if(p.bk(1)!==s.i(b,1))return!1
if(q>2){if(p.bk(2)!==s.i(b,2))return!1
if(q>3)if(p.bk(3)!==s.i(b,3))return!1}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.f}}
A.dy.prototype={
O(){var s=this
return new A.dy(s.a,s.b,s.c,s.d)},
gn(a){var s=this.d,r=s.e
r=r==null?null:r.b
return r==null?s.c:r},
gU(){return this.d.e},
gH(){return this.d.gH()},
gP(){return B.o},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c
s+=q.e==null?q.c:1
r.c=s
return s<q.d.length},
bw(a){var s,r=this.d,q=r.e
if(q!=null){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=q.b9(r[s],a)
r=s}else if(a<r.c){r=r.d
q=this.c+a
if(!(q>=0&&q<r.length))return A.a(r,q)
q=r[q]
r=q}else r=0
return r},
i(a,b){return this.bw(b)},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d,q=r.e
if(q==null)if(r.c>0){r=r.d
q=this.c
if(!(q>=0&&q<r.length))return A.a(r,q)
q=r[q]
r=q}else r=0
else{r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=q.b2(r[s])
r=s}return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>1){q=q.d
p=r.c+1
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=0}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.b1(q[s])
q=s}return q},
sB(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>1){r=r.d
q=this.c+1
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gA(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>2){q=q.d
p=r.c+2
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=0}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.b0(q[s])
q=s}return q},
sA(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>2){r=r.d
q=this.c+2
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gv(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c+1
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>3){q=q.d
p=r.c+3
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=q.gH()}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.ba(q[s])
q=s}return q},
sv(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c+1
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>3){r=r.d
q=this.c+3
s=B.c.j(a)
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gae(){return this.gq()/this.d.gH()},
sae(a){this.sq(a*this.d.gH())},
gaa(){return this.gB()/this.d.gH()},
saa(a){this.sB(a*this.d.gH())},
gad(){return this.gA()/this.d.gH()},
sad(a){this.sA(a*this.d.gH())},
gah(){return this.gv()/this.d.gH()},
sah(a){this.sv(a*this.d.gH())},
gaq(){return this.d.c===2?this.gq():A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p=this
if(b==null)return!1
if(b instanceof A.dy){s=A.v(p,A.l(p).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=p.d
r=s.e
q=r!=null?r.b:s.c
s=J.P(b)
if(s.gn(b)!==q)return!1
if(p.bw(0)!==s.i(b,0))return!1
if(q>1){if(p.bw(1)!==s.i(b,1))return!1
if(q>2){if(p.bw(2)!==s.i(b,2))return!1
if(q>3)if(p.bw(3)!==s.i(b,3))return!1}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.dz.prototype={
O(){var s=this
return new A.dz(s.a,s.b,s.c,s.d,s.e,s.f)},
gn(a){var s=this.f,r=s.f
r=r==null?null:r.b
return r==null?s.c:r},
gU(){return this.f.f},
gH(){return this.f.gH()},
gP(){return B.B},
ghw(){var s=this.f
return s.f!=null?2:s.c<<1>>>0},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q,p=this
p.a=a
p.b=b
s=p.ghw()
r=b*p.f.e
p.e=r
q=a*s
p.c=r+B.a.k(q,3)
p.d=q&7},
gJ(){return this},
C(){var s=this,r=++s.a,q=s.f
if(r===q.a){s.a=0
r=++s.b
s.d=0;++s.c
s.e=s.e+q.e
return r<q.b}if(q.f!=null||q.c===1){if((s.d+=2)>7){s.d=0;++s.c}}else{r*=s.ghw()
s.d=r&7
s.c=s.e+B.a.k(r,3)}r=s.c
q=q.d
q===$&&A.c()
return r<q.length},
ez(a){var s,r=this.c,q=6-(this.d+(a<<1>>>0))
if(q<0){q+=8;++r}s=this.f.d
s===$&&A.c()
if(!(r>=0&&r<s.length))return A.a(s,r)
return B.a.X(s[r],q)&3},
bl(a){var s=this.f,r=s.f
if(r==null)s=s.c>a?this.ez(a):0
else s=r.b9(this.ez(0),a)
return s},
aE(a,b){var s,r,q,p,o,n,m=this.f
if(a>=m.c)return
s=this.c
r=6-(this.d+(a<<1>>>0))
if(r<0){++s
r+=8}q=m.d
q===$&&A.c()
if(!(s>=0&&s<q.length))return A.a(q,s)
p=q[s]
o=B.a.M(B.c.j(b),0,3)
q=B.a.k(r,1)
if(!(q<4))return A.a(B.bX,q)
n=B.bX[q]
q=B.a.L(o,r)
m=m.d
m.$flags&2&&A.b(m)
if(!(s<m.length))return A.a(m,s)
m[s]=(p&n|q)>>>0},
i(a,b){return this.bl(b)},
h(a,b,c){return this.aE(b,c)},
gY(){return this.ez(0)},
sY(a){this.aE(0,a)},
gq(){return this.bl(0)},
sq(a){this.aE(0,a)},
gB(){return this.bl(1)},
sB(a){this.aE(1,a)},
gA(){return this.bl(2)},
sA(a){this.aE(2,a)},
gv(){var s=this.f
return s.f==null&&s.c<4?s.gH():this.bl(3)},
sv(a){this.aE(3,a)},
gae(){return this.bl(0)/this.f.gH()},
sae(a){this.aE(0,a*this.f.gH())},
gaa(){return this.bl(1)/this.f.gH()},
saa(a){this.aE(1,a*this.f.gH())},
gad(){return this.bl(2)/this.f.gH()},
sad(a){this.aE(2,a*this.f.gH())},
gah(){return this.gv()/this.f.gH()},
sah(a){this.aE(3,a*this.f.gH())},
gaq(){return A.aj(this)},
ak(a){var s=this
s.aE(0,a.gq())
s.aE(1,a.gB())
s.aE(2,a.gA())
s.aE(3,a.gv())},
aC(a,b,c){var s=this,r=s.f.c
if(r>0){s.aE(0,a)
if(r>1){s.aE(1,b)
if(r>2)s.aE(2,c)}}},
an(a,b,c,d){var s=this,r=s.f.c
if(r>0){s.aE(0,a)
if(r>1){s.aE(1,b)
if(r>2){s.aE(2,c)
if(r>3)s.aE(3,d)}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p=this
if(b==null)return!1
if(b instanceof A.dz){s=A.v(p,A.l(p).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=p.f
r=s.f
q=r!=null?r.b:s.c
s=J.P(b)
if(s.gn(b)!==q)return!1
if(p.bl(0)!==s.i(b,0))return!1
if(q>1){if(p.bl(1)!==s.i(b,1))return!1
if(q>2){if(p.bl(2)!==s.i(b,2))return!1
if(q>3)if(p.bl(3)!==s.i(b,3))return!1}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.f}}
A.dA.prototype={
O(){var s=this
return new A.dA(s.a,s.b,s.c,s.d)},
gn(a){return this.d.c},
gU(){return null},
gH(){return 4294967295},
gP(){return B.I},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c+q.c
r.c=s
return s<q.d.length},
i(a,b){var s,r=this.d
if(b<r.c){r=r.d
s=this.c+b
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(c)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){return this.gq()},
sY(a){this.sq(a)},
gq(){var s,r=this.d
if(r.c>0){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this.d
if(r.c>1){r=r.d
s=this.c+1
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sB(a){var s,r,q=this.d
if(q.c>1){q=q.d
s=this.c+1
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gA(){var s,r=this.d
if(r.c>2){r=r.d
s=this.c+2
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=0
return r},
sA(a){var s,r,q=this.d
if(q.c>2){q=q.d
s=this.c+2
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gv(){var s,r=this.d
if(r.c>3){r=r.d
s=this.c+3
if(!(s>=0&&s<r.length))return A.a(r,s)
s=r[s]
r=s}else r=4294967295
return r},
sv(a){var s,r,q=this.d
if(q.c>3){q=q.d
s=this.c+3
r=B.c.j(a)
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gae(){return this.gq()/4294967295},
sae(a){this.sq(a*4294967295)},
gaa(){return this.gB()/4294967295},
saa(a){this.sB(a*4294967295)},
gad(){return this.gA()/4294967295},
sad(a){this.sA(a*4294967295)},
gah(){return this.gv()/4294967295},
sah(a){this.sv(a*4294967295)},
gaq(){return A.aj(this)},
ak(a){var s=this
s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p,o,n=this
if(b==null)return!1
if(b instanceof A.dA){s=A.v(n,A.l(n).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=J.P(b)
r=n.d
q=r.c
if(s.gn(b)!==q)return!1
r=r.d
p=n.c
o=r.length
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,0))return!1
if(q>1){p=n.c+1
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,1))return!1
if(q>2){p=n.c+2
if(!(p>=0&&p<o))return A.a(r,p)
if(r[p]!==s.i(b,2))return!1
if(q>3){q=n.c+3
if(!(q>=0&&q<o))return A.a(r,q)
if(r[q]!==s.i(b,3))return!1}}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.dB.prototype={
O(){var s=this
return new A.dB(s.a,s.b,s.c,s.d,s.e)},
gn(a){var s=this.e,r=s.f
r=r==null?null:r.b
return r==null?s.c:r},
gU(){return this.e.f},
gH(){return this.e.gH()},
gP(){return B.C},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q,p=this
p.a=a
p.b=b
s=p.e
r=s.c*4
q=s.e
if(r===4)s=b*q+B.a.k(a,1)
else if(r===8)s=b*s.a+a
else{s=b*q
s=r===16?s+(a<<1>>>0):s+B.a.k(a*r,3)}p.c=s
s=a*r
p.d=r>7?s&4:s&7},
gJ(){return this},
C(){var s,r,q,p=this,o=p.e
if(++p.a===o.a){p.a=0
s=++p.b
p.d=0
p.c=s*o.e
return s<o.b}r=o.c
s=o.f!=null||r===1
q=p.d
if(s){s=q+4
p.d=s
if(s>7){p.d=0;++p.c}}else{s=p.d=q+(r<<2>>>0)
while(s>7){s-=8
p.d=s;++p.c}}s=p.c
o=o.d
o===$&&A.c()
return s<o.length},
ep(a){var s,r=this.c,q=4-(this.d+(a<<2>>>0))
if(q<0){q+=8;++r}s=this.e.d
s===$&&A.c()
if(!(r>=0&&r<s.length))return A.a(s,r)
return B.a.X(s[r],q)&15},
bm(a){var s=this.e,r=s.f
if(r==null)s=s.c>a?this.ep(a):0
else s=r.b9(this.ep(0),a)
return s},
aF(a,b){var s,r,q,p,o,n,m=this.e
if(a>=m.c)return
s=this.c
r=4-(this.d+(a<<2>>>0))
if(r<0){r+=8;++s}q=m.d
q===$&&A.c()
if(!(s>=0&&s<q.length))return A.a(q,s)
p=q[s]
o=B.a.M(B.c.j(b),0,15)
n=r===4?15:240
q=B.a.L(o,r)
m=m.d
m.$flags&2&&A.b(m)
if(!(s<m.length))return A.a(m,s)
m[s]=(p&n|q)>>>0},
i(a,b){return this.bm(b)},
h(a,b,c){return this.aF(b,c)},
gY(){return this.ep(0)},
sY(a){this.aF(0,a)},
gq(){return this.bm(0)},
sq(a){this.aF(0,a)},
gB(){return this.bm(1)},
sB(a){this.aF(1,a)},
gA(){return this.bm(2)},
sA(a){this.aF(2,a)},
gv(){var s=this.e
return s.f==null&&s.c<4?s.gH():this.bm(3)},
sv(a){this.aF(3,a)},
gae(){return this.bm(0)/this.e.gH()},
sae(a){this.aF(0,a*this.e.gH())},
gaa(){return this.bm(1)/this.e.gH()},
saa(a){this.aF(1,a*this.e.gH())},
gad(){return this.bm(2)/this.e.gH()},
sad(a){this.aF(2,a*this.e.gH())},
gah(){return this.gv()/this.e.gH()},
sah(a){this.aF(3,a*this.e.gH())},
gaq(){return A.aj(this)},
ak(a){var s=this
s.aF(0,a.gq())
s.aF(1,a.gB())
s.aF(2,a.gA())
s.aF(3,a.gv())},
aC(a,b,c){var s=this,r=s.e.c
if(r>0){s.aF(0,a)
if(r>1){s.aF(1,b)
if(r>2)s.aF(2,c)}}},
an(a,b,c,d){var s=this,r=s.e.c
if(r>0){s.aF(0,a)
if(r>1){s.aF(1,b)
if(r>2){s.aF(2,c)
if(r>3)s.aF(3,d)}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p=this
if(b==null)return!1
if(b instanceof A.dB){s=A.v(p,A.l(p).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){q=p.e.c
s=J.P(b)
if(s.gn(b)!==q)return!1
if(p.bm(0)!==s.i(b,0))return!1
if(q>1){if(p.bm(1)!==s.i(b,1))return!1
if(q>2){if(p.bm(2)!==s.i(b,2))return!1
if(q>3)if(p.bm(3)!==s.i(b,3))return!1}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.e}}
A.dC.prototype={
O(){var s=this
return new A.dC(s.a,s.b,s.c,s.d)},
gn(a){var s=this.d,r=s.e
r=r==null?null:r.b
return r==null?s.c:r},
gU(){return this.d.e},
gH(){return this.d.gH()},
gP(){return B.f},
gb8(){return this.a},
gb_(){return this.b},
a3(a,b){var s,r,q=this
q.a=a
q.b=b
s=q.d
r=s.c
q.c=b*s.a*r+a*r},
gJ(){return this},
C(){var s,r=this,q=r.d
if(++r.a===q.a){r.a=0
if(++r.b===q.b)return!1}s=r.c
s+=q.e==null?q.c:1
r.c=s
return s<q.d.length},
bw(a){var s,r=this.d,q=r.e
if(q!=null){r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=q.b9(r[s],a)
r=s}else if(a<r.c){r=r.d
q=this.c+a
if(!(q>=0&&q<r.length))return A.a(r,q)
q=r[q]
r=q}else r=0
return r},
i(a,b){return this.bw(b)},
h(a,b,c){var s,r,q=this.d
if(b<q.c){q=q.d
s=this.c+b
r=B.c.j(B.c.M(c,0,255))
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gY(){var s=this.d.d,r=this.c
if(!(r>=0&&r<s.length))return A.a(s,r)
return s[r]},
sY(a){var s=this.d.d,r=this.c,q=B.c.j(B.c.M(a,0,255))
s.$flags&2&&A.b(s)
if(!(r>=0&&r<s.length))return A.a(s,r)
s[r]=q},
gq(){var s,r=this.d,q=r.e
if(q==null)if(r.c>0){r=r.d
q=this.c
if(!(q>=0&&q<r.length))return A.a(r,q)
q=r[q]
r=q}else r=0
else{r=r.d
s=this.c
if(!(s>=0&&s<r.length))return A.a(r,s)
s=q.b2(r[s])
r=s}return r},
sq(a){var s,r,q=this.d
if(q.c>0){q=q.d
s=this.c
r=B.c.j(B.c.M(a,0,255))
q.$flags&2&&A.b(q)
if(!(s>=0&&s<q.length))return A.a(q,s)
q[s]=r}},
gB(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>1){q=q.d
p=r.c+1
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=0}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.b1(q[s])
q=s}return q},
sB(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>1){r=r.d
q=this.c+1
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gA(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>2){q=q.d
p=r.c+2
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=0}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.b0(q[s])
q=s}return q},
sA(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>2){r=r.d
q=this.c+2
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gv(){var s,r=this,q=r.d,p=q.e
if(p==null){p=q.c
if(p===2){q=q.d
p=r.c+1
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else if(p>3){q=q.d
p=r.c+3
if(!(p>=0&&p<q.length))return A.a(q,p)
p=q[p]
q=p}else q=255}else{q=q.d
s=r.c
if(!(s>=0&&s<q.length))return A.a(q,s)
s=p.ba(q[s])
q=s}return q},
sv(a){var s,r=this.d,q=r.c
if(q===2){r=r.d
q=this.c+1
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}else if(q>3){r=r.d
q=this.c+3
s=B.c.j(B.c.M(a,0,255))
r.$flags&2&&A.b(r)
if(!(q>=0&&q<r.length))return A.a(r,q)
r[q]=s}},
gae(){return this.gq()/this.d.gH()},
sae(a){this.sq(a*this.d.gH())},
gaa(){return this.gB()/this.d.gH()},
saa(a){this.sB(a*this.d.gH())},
gad(){return this.gA()/this.d.gH()},
sad(a){this.sA(a*this.d.gH())},
gah(){return this.gv()/this.d.gH()},
sah(a){this.sv(a*this.d.gH())},
gaq(){return this.d.c===2?this.gq():A.aj(this)},
ak(a){var s=this
if(s.d.e!=null)s.sY(a.gY())
else{s.sq(a.gq())
s.sB(a.gB())
s.sA(a.gA())
s.sv(a.gv())}},
aC(a,b,c){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){n=s+2
s=B.a.j(c)
if(!(n<q))return A.a(o,n)
o[n]=s}}}},
an(a,b,c,d){var s,r,q,p,o=this.d,n=o.c
if(n>0){o=o.d
s=this.c
r=B.a.j(a)
o.$flags&2&&A.b(o)
q=o.length
if(!(s>=0&&s<q))return A.a(o,s)
o[s]=r
if(n>1){r=s+1
p=B.a.j(b)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>2){r=s+2
p=B.a.j(c)
if(!(r<q))return A.a(o,r)
o[r]=p
if(n>3){n=s+3
s=B.a.j(d)
if(!(n<q))return A.a(o,n)
o[n]=s}}}}},
gG(a){return new A.a_(this)},
S(a,b){var s,r,q,p=this
if(b==null)return!1
if(b instanceof A.dC){s=A.v(p,A.l(p).l("f.E"))
s=A.n(s)
r=A.v(b,A.l(b).l("f.E"))
return s===A.n(r)}if(t.L.b(b)){s=p.d
r=s.e
q=r!=null?r.b:s.c
s=J.P(b)
if(s.gn(b)!==q)return!1
if(p.bw(0)!==s.i(b,0))return!1
if(q>1){if(p.bw(1)!==s.i(b,1))return!1
if(q>2){if(p.bw(2)!==s.i(b,2))return!1
if(q>3)if(p.bw(3)!==s.i(b,3))return!1}}return!0}return!1},
gI(a){var s=A.v(this,A.l(this).l("f.E"))
return A.n(s)},
$iK:1,
$iL:1,
$iz:1,
gbg(){return this.d}}
A.ap.prototype={
O(){return new A.ap()},
gbg(){return $.rK()},
gb8(){return 0},
gb_(){return 0},
gn(a){return 0},
gH(){return 0},
gP(){return B.f},
gU(){return null},
i(a,b){return 0},
h(a,b,c){},
gY(){return 0},
sY(a){},
gq(){return 0},
sq(a){},
gB(){return 0},
sB(a){},
gA(){return 0},
sA(a){},
gv(){return 0},
sv(a){},
gae(){return 0},
sae(a){},
gaa(){return 0},
saa(a){},
gad(){return 0},
sad(a){},
gah(){return 0},
sah(a){},
gaq(){return 0},
ak(a){},
aC(a,b,c){},
an(a,b,c,d){},
a3(a,b){},
gJ(){return this},
C(){return!1},
S(a,b){if(b==null)return!1
return b instanceof A.ap},
gI(a){return 0},
gG(a){return new A.a_(this)},
$iK:1,
$iL:1,
$iz:1}
A.lg.prototype={
D(a){return"ImageException: "+this.a}}
A.ay.prototype={
gn(a){return this.c-this.d},
h(a,b,c){J.J(this.a,this.d+b,c)
return c},
bq(a,b,c,d){var s=this.a,r=J.aM(s),q=this.d+a
if(c instanceof A.ay)r.a1(s,q,q+b,c.a,c.d+d)
else r.a1(s,q,q+b,t.L.a(c),d)},
c7(a,b,c){return this.bq(a,b,c,0)},
m_(a,b,c){var s=this.a,r=this.d+a
J.bQ(s,r,r+b,c)},
eb(a,b,c){var s=this,r=c!=null?s.b+c:s.d
return A.B(s.a,s.e,a,r+b)},
az(a){return this.eb(a,0,null)},
ca(a,b){return this.eb(a,0,b)},
dn(a,b){return this.eb(a,b,null)},
K(){return J.e(this.a,this.d++)},
ai(a){var s=this.az(a)
this.d=this.d+(s.c-s.d)
return s},
am(a){var s,r,q,p,o,n=this
if(a==null){s=A.i([],t.t)
for(r=n.c;q=n.d,q<r;){p=n.a
n.d=q+1
o=J.e(p,q)
if(o===0)return A.eE(s,0,null)
B.b.t(s,o)}throw A.d(A.r("EOF reached without finding string terminator (length: "+A.y(a)+")"))}return A.eE(n.ai(a).a2(),0,null)},
da(){return this.am(null)},
hY(a){var s,r,q,p,o=this,n=A.i([],t.t)
for(s=o.c;r=o.d,r<s;){q=o.a
o.d=r+1
p=J.e(q,r)
B.b.t(n,p)
if(p===10||n.length>=a)return A.eE(n,0,null)}return A.eE(n,0,null)},
mb(){return this.hY(256)},
mc(){var s,r,q,p,o=this,n=A.i([],t.t)
for(s=o.c;r=o.d,r<s;){q=o.a
o.d=r+1
p=J.e(q,r)
if(p===0){t.L.a(n)
return new A.eV(!0).dv(n,0,null,!0)}B.b.t(n,p)}return B.a3.hC(n,!0)},
p(){var s=this,r=J.e(s.a,s.d++)&255,q=J.e(s.a,s.d++)&255
if(s.e)return r<<8|q
return q<<8|r},
bs(){var s=this,r=J.e(s.a,s.d++)&255,q=J.e(s.a,s.d++)&255,p=J.e(s.a,s.d++)&255
if(s.e)return p|q<<8|r<<16
return r|q<<8|p<<16},
m(){var s=this,r=J.e(s.a,s.d++)&255,q=J.e(s.a,s.d++)&255,p=J.e(s.a,s.d++)&255,o=J.e(s.a,s.d++)&255
if(s.e)return(r<<24|q<<16|p<<8|o)>>>0
return(o<<24|p<<16|q<<8|r)>>>0},
e0(){return A.yT(this.f_())},
f_(){var s=this,r=J.e(s.a,s.d++)&255,q=J.e(s.a,s.d++)&255,p=J.e(s.a,s.d++)&255,o=J.e(s.a,s.d++)&255,n=J.e(s.a,s.d++)&255,m=J.e(s.a,s.d++)&255,l=J.e(s.a,s.d++)&255,k=J.e(s.a,s.d++)&255
if(s.e)return(B.a.N(r,56)|B.a.N(q,48)|B.a.N(p,40)|B.a.N(o,32)|n<<24|m<<16|l<<8|k)>>>0
return(B.a.N(k,56)|B.a.N(l,48)|B.a.N(m,40)|B.a.N(n,32)|o<<24|p<<16|q<<8|r)>>>0},
dc(a,b,c){var s,r=this,q=r.a
if(t.D.b(q))return r.i0(b,c)
s=r.b+r.d+b
return J.o9(q,s,c<=0?r.c:s+c)},
i0(a,b){var s,r=this,q=b==null?r.c-r.d-a:b,p=r.a
if(t.D.b(p))return J.U(B.d.gu(p),p.byteOffset+r.d+a,q)
s=r.d+a
s=J.o9(p,s,s+q)
return new Uint8Array(A.A(s))},
a2(){return this.i0(0,null)},
dd(){var s=this.a
if(t.D.b(s))return J.aD(B.d.gu(s),s.byteOffset+this.d,null)
return J.aD(B.d.gu(this.a2()),0,null)},
su(a,b){this.a=t.L.a(b)}}
A.lH.prototype={
af(a){var s,r,q=this,p=q.a,o=q.c,n=o.length
if(p===n){s=n===0?8192:n*2
r=new Uint8Array(n+s)
B.d.ao(r,0,n,o)
q.c=r
p=r}else p=o
o=q.a++
p.$flags&2&&A.b(p)
if(!(o>=0&&o<p.length))return A.a(p,o)
p[o]=a&255},
ib(a){this.af(a&255)
this.af(B.a.k(a,8)&255)},
c8(a){var s=this
s.af(a&255)
s.af(a>>>8&255)
s.af(a>>>16&255)
s.af(a>>>24&255)},
gn(a){return this.a}}
A.eA.prototype={
j(a){var s=this.b
return s===0?0:B.a.T(this.a,s)},
S(a,b){if(b==null)return!1
return b instanceof A.eA&&this.a===b.a&&this.b===b.b},
gI(a){return A.lG(this.a,this.b,B.N,B.N)},
D(a){return""+this.a+"/"+this.b}}
A.o1.prototype={
$2(a,b){var s,r,q,p,o=new DataView(new ArrayBuffer(8)),n=b.length
o.setUint32(0,n,!0)
s=B.bo.bp(a)
for(r=s.length,q=0;q<4;++q){if(!(q<r))return A.a(s,q)
o.setUint8(4+q,s[q])}r=this.a
r.t(0,J.ak(B.aG.gu(o)))
r.t(0,b)
p=B.a.E(n,8)
if(p!==0)r.t(0,new Uint8Array(8-p))},
$S:46}
A.o2.prototype={
$2(a,b){var s=t.ev
s.a(a)
s.a(b)
return B.n.aJ(a.a.co(),b.a.co())},
$S:47}
A.ij.prototype={
S(a,b){var s,r,q
if(b==null)return!1
if(!(b instanceof A.ij))return!1
for(s=this.a,r=b.a,q=0;q<16;++q)if(s[q]!==r[q])return!1
return!0},
gI(a){return A.n(this.a)},
D(a){return"DocumentId("+A.pf(this.a)+")"}}
A.X.prototype={
co(){var s=new Uint8Array(8),r=J.pv(B.d.gu(s),0,null)
r.$flags&2&&A.b(r,11)
r.setUint32(0,this.a,!1)
r.setUint32(4,this.b,!1)
return A.pf(s)},
S(a,b){if(b==null)return!1
return b instanceof A.X&&b.a===this.a&&b.b===this.b},
gI(a){return A.lG(this.a,this.b,B.N,B.N)},
D(a){return"LocalId("+this.co()+")"}}
A.lc.prototype={
bh(){return new A.X(this.a,this.b++)}}
A.kP.prototype={
D(a){return"FsceneEncodeException: "+this.a}}
A.nJ.prototype={
$1(a){var s=this.a.i(0,a)
if(s==null)s="id"
return s+":"+a.co()},
$S:73}
A.nF.prototype={
$1(a){return A.ws(t.J.a(a),this.a)},
$S:49}
A.nG.prototype={
$1(a){return A.wq(t.h.a(a),this.a)},
$S:50}
A.nH.prototype={
$1(a){return A.wt(t.E.a(a),this.a)},
$S:51}
A.nI.prototype={
$1(a){return A.wm(t.M.a(a),this.a)},
$S:52}
A.n5.prototype={
$2(a,b){var s=this.a.l("Z<X,0>")
s.a(a)
s.a(b)
return B.n.aJ(a.a.co(),b.a.co())},
$S(){return this.a.l("h(Z<X,0>,Z<X,0>)")}}
A.i2.prototype={
S(a,b){if(b==null)return!1
return b instanceof A.i2&&b.a===this.a},
gI(a){return B.n.gI(this.a)},
D(a){return"AssetRef("+this.a+")"}}
A.av.prototype={}
A.dZ.prototype={}
A.em.prototype={}
A.Q.prototype={}
A.eD.prototype={}
A.dK.prototype={}
A.eH.prototype={}
A.cU.prototype={}
A.bK.prototype={}
A.fX.prototype={}
A.cu.prototype={}
A.cv.prototype={}
A.lX.prototype={
cB(a,b){A.xO(b,t.J,"T","addResource")
b.a(a)
this.x.h(0,a.a,a)
return a}}
A.hm.prototype={}
A.fK.prototype={}
A.hn.prototype={}
A.fd.prototype={}
A.et.prototype={}
A.i6.prototype={}
A.cb.prototype={}
A.cY.prototype={}
A.lE.prototype={}
A.cF.prototype={}
A.dm.prototype={}
A.eB.prototype={}
A.dX.prototype={
a4(){return"AnimationProperty."+this.b}}
A.i_.prototype={}
A.dY.prototype={}
A.dq.prototype={
a4(){return"PayloadEncoding."+this.b}}
A.aJ.prototype={
gn(a){return this.r}}
A.lZ.prototype={}
A.j8.prototype={
D(a){return"[0] "+this.c2(0).D(0)+"\n[1] "+this.c2(1).D(0)+"\n[2] "+this.c2(2).D(0)+"\n"},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.j8){s=this.a
r=s[0]
q=b.a
s=r===q[0]&&s[1]===q[1]&&s[2]===q[2]&&s[3]===q[3]&&s[4]===q[4]&&s[5]===q[5]&&s[6]===q[6]&&s[7]===q[7]&&s[8]===q[8]}else s=!1
return s},
gI(a){return A.n(this.a)},
c2(a){var s,r=new Float32Array(3),q=this.a
if(!(a<9))return A.a(q,a)
r[0]=q[a]
s=3+a
if(!(s<9))return A.a(q,s)
r[1]=q[s]
s=6+a
if(!(s<9))return A.a(q,s)
r[2]=q[s]
return new A.R(r)}}
A.aI.prototype={
f4(a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p){var s=this.a
s.$flags&2&&A.b(s)
s[15]=p
s[14]=o
s[13]=n
s[12]=m
s[11]=l
s[10]=k
s[9]=j
s[8]=i
s[7]=h
s[6]=g
s[5]=f
s[4]=e
s[3]=d
s[2]=c
s[1]=b
s[0]=a},
bb(a){var s=a.a,r=this.a,q=s[15]
r.$flags&2&&A.b(r)
r[15]=q
r[14]=s[14]
r[13]=s[13]
r[12]=s[12]
r[11]=s[11]
r[10]=s[10]
r[9]=s[9]
r[8]=s[8]
r[7]=s[7]
r[6]=s[6]
r[5]=s[5]
r[4]=s[4]
r[3]=s[3]
r[2]=s[2]
r[1]=s[1]
r[0]=s[0]},
D(a){var s=this
return"[0] "+s.c2(0).D(0)+"\n[1] "+s.c2(1).D(0)+"\n[2] "+s.c2(2).D(0)+"\n[3] "+s.c2(3).D(0)+"\n"},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.aI){s=this.a
r=s[0]
q=b.a
s=r===q[0]&&s[1]===q[1]&&s[2]===q[2]&&s[3]===q[3]&&s[4]===q[4]&&s[5]===q[5]&&s[6]===q[6]&&s[7]===q[7]&&s[8]===q[8]&&s[9]===q[9]&&s[10]===q[10]&&s[11]===q[11]&&s[12]===q[12]&&s[13]===q[13]&&s[14]===q[14]&&s[15]===q[15]}else s=!1
return s},
gI(a){return A.n(this.a)},
c2(a){var s,r=new Float32Array(4),q=this.a
if(!(a<16))return A.a(q,a)
r[0]=q[a]
s=4+a
if(!(s<16))return A.a(q,s)
r[1]=q[s]
s=8+a
if(!(s<16))return A.a(q,s)
r[2]=q[s]
s=12+a
if(!(s<16))return A.a(q,s)
r[3]=q[s]
return new A.jU(r)},
im(a,b,c,d){var s=this.a,r=s[0]
s.$flags&2&&A.b(s)
s[0]=r*a
s[1]=s[1]*a
s[2]=s[2]*a
s[3]=s[3]*a
s[4]=s[4]*b
s[5]=s[5]*b
s[6]=s[6]*b
s[7]=s[7]*b
s[8]=s[8]*c
s[9]=s[9]*c
s[10]=s[10]*c
s[11]=s[11]*c
s[12]=s[12]*d
s[13]=s[13]*d
s[14]=s[14]*d
s[15]=s[15]*d},
hS(b5){var s=this.a,r=s[0],q=s[4],p=s[8],o=s[12],n=s[1],m=s[5],l=s[9],k=s[13],j=s[2],i=s[6],h=s[10],g=s[14],f=s[3],e=s[7],d=s[11],c=s[15],b=b5.a,a=b[0],a0=b[4],a1=b[8],a2=b[12],a3=b[1],a4=b[5],a5=b[9],a6=b[13],a7=b[2],a8=b[6],a9=b[10],b0=b[14],b1=b[3],b2=b[7],b3=b[11],b4=b[15]
s.$flags&2&&A.b(s)
s[0]=r*a+q*a3+p*a7+o*b1
s[4]=r*a0+q*a4+p*a8+o*b2
s[8]=r*a1+q*a5+p*a9+o*b3
s[12]=r*a2+q*a6+p*b0+o*b4
s[1]=n*a+m*a3+l*a7+k*b1
s[5]=n*a0+m*a4+l*a8+k*b2
s[9]=n*a1+m*a5+l*a9+k*b3
s[13]=n*a2+m*a6+l*b0+k*b4
s[2]=j*a+i*a3+h*a7+g*b1
s[6]=j*a0+i*a4+h*a8+g*b2
s[10]=j*a1+i*a5+h*a9+g*b3
s[14]=j*a2+i*a6+h*b0+g*b4
s[3]=f*a+e*a3+d*a7+c*b1
s[7]=f*a0+e*a4+d*a8+c*b2
s[11]=f*a1+e*a5+d*a9+c*b3
s[15]=f*a2+e*a6+d*b0+c*b4},
mm(a){var s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c=new A.R(new Float32Array(3))
c.bb(a)
s=c.a
r=this.a
q=r[0]
p=s[0]
o=r[4]
n=s[1]
m=r[8]
l=s[2]
k=r[12]
j=r[1]
i=r[5]
h=r[9]
g=r[13]
f=r[2]
e=r[6]
d=r[10]
r=r[14]
s.$flags&2&&A.b(s)
s[0]=q*p+o*n+m*l+k
s[1]=j*p+i*n+h*l+g
s[2]=f*p+e*n+d*l+r
return c}}
A.bU.prototype={
e8(a,b,c,d){var s=this.a
s.$flags&2&&A.b(s)
s[0]=a
s[1]=b
s[2]=c
s[3]=d},
m1(){var s,r,q,p=Math.sqrt(this.gd4())
if(p===0)return 0
s=1/p
r=this.a
q=r[0]
r.$flags&2&&A.b(r)
r[0]=q*s
r[1]=r[1]*s
r[2]=r[2]*s
r[3]=r[3]*s
return p},
gd4(){var s=this.a,r=s[0],q=s[1],p=s[2],o=s[3]
return r*r+q*q+p*p+o*o},
gn(a){var s=this.a,r=s[0],q=s[1],p=s[2],o=s[3]
return Math.sqrt(r*r+q*q+p*p+o*o)},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.bU){s=this.a
r=s[3]
q=b.a
s=r===q[3]&&s[2]===q[2]&&s[1]===q[1]&&s[0]===q[0]}else s=!1
return s},
gI(a){return A.n(this.a)},
D(a){var s=this.a
return A.y(s[0])+", "+A.y(s[1])+", "+A.y(s[2])+" @ "+A.y(s[3])}}
A.eI.prototype={
f5(a,b){var s=this.a
s.$flags&2&&A.b(s)
s[1]=b
s[0]=a},
D(a){var s=this.a
return"["+A.y(s[0])+","+A.y(s[1])+"]"},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.eI){s=this.a
r=s[1]
q=b.a
s=r===q[1]&&s[0]===q[0]}else s=!1
return s},
gI(a){return A.n(this.a)},
gn(a){var s=this.a,r=s[1]
s=s[0]
return Math.sqrt(r*r+s*s)}}
A.R.prototype={
bc(a,b,c){var s=this.a
s.$flags&2&&A.b(s)
s[2]=c
s[1]=b
s[0]=a},
bb(a){var s=a.a,r=this.a,q=s[2]
r.$flags&2&&A.b(r)
r[2]=q
r[1]=s[1]
r[0]=s[0]},
D(a){var s=this.a
return"["+A.y(s[0])+","+A.y(s[1])+","+A.y(s[2])+"]"},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.R){s=this.a
r=s[2]
q=b.a
s=r===q[2]&&s[1]===q[1]&&s[0]===q[0]}else s=!1
return s},
gI(a){return A.n(this.a)},
gn(a){var s=this.a,r=s[2],q=s[1]
s=s[0]
return Math.sqrt(r*r+q*q+s*s)},
gd4(){var s=this.a,r=s[2],q=s[1]
s=s[0]
return r*r+q*q+s*s}}
A.jU.prototype={
D(a){var s=this.a
return"["+A.y(s[0])+","+A.y(s[1])+","+A.y(s[2])+","+A.y(s[3])+"]"},
S(a,b){var s,r,q
if(b==null)return!1
if(b instanceof A.jU){s=this.a
r=s[3]
q=b.a
s=r===q[3]&&s[2]===q[2]&&s[1]===q[1]&&s[0]===q[0]}else s=!1
return s},
gI(a){return A.n(this.a)},
gn(a){var s=this.a,r=s[3],q=s[2],p=s[1]
s=s[0]
return Math.sqrt(r*r+q*q+p*p+s*s)}};(function aliases(){var s=J.ct.prototype
s.iw=s.D
s=A.x.prototype
s.fa=s.a1
s=A.cj.prototype
s.fc=s.dW
s=A.bI.prototype
s.fb=s.d_})();(function installTearOffs(){var s=hunkHelpers._static_2,r=hunkHelpers._static_1,q=hunkHelpers.installInstanceTearOff,p=hunkHelpers._instance_2u,o=hunkHelpers.installStaticTearOff
s(J,"wI","u0",53)
r(A,"xT","wf",15)
r(A,"pg","x1",54)
r(A,"yF","xf",55)
r(A,"yB","xa",56)
r(A,"yH","xh",57)
r(A,"yE","xe",58)
r(A,"yD","xd",59)
r(A,"yw","x3",60)
r(A,"yz","x8",61)
r(A,"yy","x7",62)
r(A,"yC","xc",63)
r(A,"yJ","xj",64)
r(A,"yA","x9",65)
r(A,"yG","xg",66)
r(A,"yI","xi",67)
r(A,"yx","x5",68)
q(A.al.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.c4.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.dg.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.cq.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.dc.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.cr.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.df.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.dd.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.de.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
q(A.ea.prototype,"gbR",1,0,null,["$1","$0"],["a9","j"],2,0,0)
var n
p(n=A.j0.prototype,"gju","jv",4)
p(n,"gjz","jA",4)
p(n,"gjB","jC",4)
p(n,"gjn","jo",4)
p(n,"gjp","jq",4)
r(A,"z3","uJ",0)
r(A,"yX","uB",0)
r(A,"yV","uz",0)
r(A,"z1","uH",0)
r(A,"z2","uI",0)
r(A,"z0","uG",0)
r(A,"z_","uF",0)
r(A,"yZ","uE",0)
r(A,"z5","uL",0)
r(A,"z4","uK",0)
r(A,"yY","uC",0)
r(A,"yW","uA",0)
r(A,"zg","uW",0)
r(A,"ze","uU",0)
r(A,"z6","uM",0)
r(A,"z8","uO",0)
r(A,"z7","uN",0)
r(A,"z9","uP",0)
r(A,"zh","uX",0)
r(A,"zf","uV",0)
r(A,"za","uQ",0)
r(A,"zb","uR",0)
r(A,"zc","uS",0)
r(A,"zd","uT",0)
p(A.hs.prototype,"gkH","kI",20)
p(A.iS.prototype,"glN","lO",20)
o(A,"pl",3,null,["$3"],["uY"],1,0)
o(A,"zi",3,null,["$3"],["uZ"],1,0)
o(A,"zn",3,null,["$3"],["v3"],1,0)
o(A,"zo",3,null,["$3"],["v4"],1,0)
o(A,"zp",3,null,["$3"],["v5"],1,0)
o(A,"zq",3,null,["$3"],["v6"],1,0)
o(A,"zr",3,null,["$3"],["v7"],1,0)
o(A,"zs",3,null,["$3"],["v8"],1,0)
o(A,"zt",3,null,["$3"],["v9"],1,0)
o(A,"zu",3,null,["$3"],["va"],1,0)
o(A,"zj",3,null,["$3"],["v_"],1,0)
o(A,"zk",3,null,["$3"],["v0"],1,0)
o(A,"zl",3,null,["$3"],["v1"],1,0)
o(A,"zm",3,null,["$3"],["v2"],1,0)
q(A.c6.prototype,"giq",0,5,null,["$5"],["a5"],3,0,0)
r(A,"xN","wS",71)
r(A,"y8","wr",72)
o(A,"zw",6,null,["$6"],["vh"],7,0)
o(A,"zx",6,null,["$6"],["vi"],7,0)
o(A,"zv",6,null,["$6"],["vg"],7,0)})();(function inheritance(){var s=hunkHelpers.mixin,r=hunkHelpers.inherit,q=hunkHelpers.inheritMany
r(A.E,null)
q(A.E,[A.om,J.iJ,A.hg,J.cP,A.k_,A.eN,A.f,A.f1,A.Y,A.cl,A.a0,A.x,A.lY,A.an,A.fJ,A.hy,A.hh,A.fj,A.aa,A.bW,A.b_,A.e0,A.dL,A.cE,A.m4,A.lF,A.lu,A.a3,A.c8,A.dk,A.jZ,A.mO,A.bL,A.k4,A.ke,A.hQ,A.k8,A.hE,A.ig,A.cS,A.mG,A.mR,A.eV,A.ah,A.mx,A.jm,A.hi,A.my,A.o,A.iI,A.Z,A.fY,A.cd,A.mI,A.mD,A.mq,A.la,A.mp,A.kG,A.bv,A.mC,A.mK,A.li,A.mo,A.iH,A.jn,A.er,A.lU,A.m6,A.bY,A.dO,A.kb,A.j7,A.i3,A.cj,A.ik,A.lO,A.ky,A.eu,A.kx,A.ff,A.jb,A.cm,A.jW,A.kd,A.il,A.fL,A.kJ,A.kI,A.lD,A.bI,A.dD,A.cD,A.lW,A.lC,A.fM,A.jj,A.kR,A.kc,A.k5,A.lK,A.lJ,A.kY,A.d5,A.d1,A.d7,A.d4,A.d3,A.kZ,A.e7,A.c2,A.kS,A.bp,A.l7,A.d_,A.d2,A.l_,A.l0,A.l1,A.l2,A.l3,A.l4,A.l5,A.l6,A.l8,A.fq,A.l9,A.d9,A.d0,A.d6,A.d8,A.cZ,A.e4,A.e5,A.e6,A.hj,A.eM,A.hC,A.iq,A.kK,A.mv,A.j4,A.lq,A.fI,A.lr,A.j5,A.cw,A.mz,A.k2,A.mr,A.k3,A.mB,A.a_,A.c5,A.k1,A.ir,A.bS,A.al,A.kB,A.bZ,A.kF,A.V,A.is,A.c1,A.it,A.iu,A.iv,A.fk,A.hJ,A.fn,A.fo,A.fp,A.iD,A.iE,A.ic,A.cp,A.ll,A.cs,A.lm,A.eP,A.j_,A.ln,A.j0,A.hb,A.jr,A.bT,A.ex,A.lP,A.dE,A.jv,A.jw,A.jz,A.jD,A.ey,A.dF,A.he,A.bs,A.hl,A.m1,A.jJ,A.m3,A.jK,A.jL,A.ly,A.m9,A.hr,A.ma,A.mf,A.mi,A.mk,A.hq,A.mj,A.mb,A.ch,A.ht,A.jT,A.hu,A.hv,A.hs,A.jR,A.mg,A.jS,A.mm,A.hw,A.ix,A.iy,A.fs,A.fr,A.ft,A.iA,A.eL,A.c3,A.br,A.jo,A.lg,A.ay,A.lH,A.eA,A.ij,A.X,A.lc,A.kP,A.i2,A.av,A.lX,A.hm,A.fd,A.et,A.i6,A.cb,A.lE,A.eB,A.i_,A.dY,A.aJ,A.lZ,A.j8,A.aI,A.bU,A.eI,A.R,A.jU])
q(J.iJ,[J.iX,J.fE,J.fF,J.eo,J.ep,J.en,J.di])
q(J.fF,[J.ct,J.m,A.cy,A.fT])
q(J.ct,[J.jp,J.eF,J.c7])
r(J.iV,A.hg)
r(J.lk,J.m)
q(J.en,[J.fD,J.iY])
q(A.f,[A.cI,A.F,A.dl,A.hx,A.cc,A.hD,A.eT,A.f2,A.f3,A.f4,A.f5,A.f6,A.f7,A.f8,A.f9,A.fa,A.fb,A.fc,A.c0,A.c6,A.aG,A.dr,A.ds,A.dt,A.du,A.dv,A.dw,A.dx,A.dy,A.dz,A.dA,A.dB,A.dC,A.ap])
q(A.cI,[A.cQ,A.hV])
r(A.hB,A.cQ)
r(A.hA,A.hV)
r(A.c_,A.hA)
q(A.Y,[A.cR,A.bE,A.k6])
q(A.cl,[A.ia,A.kC,A.i9,A.jI,A.nV,A.nX,A.lz,A.mu,A.nz,A.nb,A.ny,A.nw,A.mW,A.mX,A.mZ,A.nB,A.m7,A.nC,A.n2,A.n3,A.n0,A.n1,A.n6,A.nh,A.n9,A.nm,A.nl,A.ni,A.nj,A.ns,A.nf,A.ng,A.nc,A.nd,A.ne,A.kV,A.kT,A.kA,A.kO,A.nL,A.nM,A.nN,A.nO,A.nP,A.nQ,A.nR,A.lN,A.nJ,A.nF,A.nG,A.nH,A.nI])
q(A.ia,[A.kD,A.nW,A.lw,A.lA,A.mH,A.mt,A.n7,A.n8,A.nU,A.kL,A.ld,A.le,A.lf,A.ml,A.o1,A.o2,A.n5])
q(A.a0,[A.eq,A.ho,A.j1,A.jN,A.jE,A.k0,A.fH,A.i0,A.bA,A.hp,A.jM,A.eC,A.ie])
r(A.eG,A.x)
r(A.bC,A.eG)
q(A.F,[A.a9,A.fi,A.bF,A.lv,A.aX])
q(A.a9,[A.hk,A.af,A.hf,A.k7])
r(A.fh,A.dl)
r(A.e2,A.cc)
q(A.b_,[A.bM,A.eQ])
q(A.bM,[A.ae,A.eR,A.hK,A.dP,A.eS,A.hL])
r(A.hM,A.eQ)
q(A.e0,[A.cV,A.b4])
q(A.cE,[A.fe,A.hO])
r(A.e1,A.fe)
r(A.fZ,A.ho)
q(A.jI,[A.jH,A.e_])
r(A.fG,A.bE)
r(A.cx,A.cy)
q(A.fT,[A.fN,A.az])
q(A.az,[A.hF,A.hH])
r(A.hG,A.hF)
r(A.cz,A.hG)
r(A.hI,A.hH)
r(A.bg,A.hI)
q(A.cz,[A.fO,A.fP])
q(A.bg,[A.fQ,A.fR,A.fS,A.fU,A.fV,A.fW,A.dn])
r(A.eU,A.k0)
r(A.dM,A.hO)
q(A.i9,[A.mQ,A.mP,A.nx,A.n4,A.nv,A.nk,A.kW,A.kU,A.nr,A.nZ,A.nn])
q(A.ig,[A.mM,A.mL,A.lp,A.lo,A.m8,A.jQ])
r(A.kw,A.mM)
q(A.cS,[A.io,A.j2])
r(A.j3,A.fH)
r(A.mF,A.mG)
q(A.io,[A.j6,A.jP])
r(A.lt,A.mL)
q(A.bA,[A.ca,A.iG])
r(A.mA,A.mq)
r(A.mT,A.mp)
q(A.mx,[A.eO,A.i7,A.kX,A.bq,A.be,A.hP,A.dj,A.cf,A.kE,A.bB,A.aW,A.i4,A.aF,A.aE,A.e3,A.cW,A.bD,A.e8,A.ew,A.ha,A.cA,A.cB,A.bJ,A.aZ,A.dH,A.aq,A.bu,A.dI,A.eK,A.iB,A.iw,A.dX,A.dq])
r(A.fz,A.iH)
r(A.ev,A.jn)
r(A.hN,A.cj)
q(A.hN,[A.ka,A.k9])
q(A.ff,[A.ih,A.ja])
q(A.il,[A.im,A.jF])
r(A.jc,A.fL)
q(A.bI,[A.je,A.fg])
q(A.je,[A.jh,A.jg,A.jd,A.ji,A.jf])
q(A.dD,[A.jV,A.dp])
q(A.dp,[A.jl,A.jk])
q(A.fM,[A.ii,A.j9])
r(A.jO,A.o)
q(A.c0,[A.ib,A.cT])
r(A.cn,A.c5)
q(A.al,[A.c4,A.db,A.dg,A.cq,A.dc,A.cr,A.df,A.dd,A.de,A.eb,A.e9,A.ec,A.ea])
q(A.kF,[A.i5,A.kN,A.kQ,A.lb,A.iZ,A.jq,A.lM,A.lQ,A.lV,A.m0,A.m2,A.mn])
r(A.kH,A.i5)
r(A.iK,A.c1)
q(A.iK,[A.fA,A.iM,A.iN,A.iO,A.fB])
r(A.iL,A.fk)
r(A.iP,A.fo)
r(A.iC,A.bZ)
q(A.cp,[A.da,A.fu])
r(A.iQ,A.hb)
r(A.iR,A.jr)
r(A.cC,A.V)
q(A.bT,[A.jt,A.ju,A.jx,A.jy,A.jB,A.jC])
q(A.ex,[A.hd,A.jA])
q(A.jD,[A.ez,A.aY])
r(A.iS,A.hs)
r(A.iT,A.hw)
r(A.fC,A.eL)
q(A.aG,[A.ed,A.ee,A.fv,A.fw,A.fx,A.fy,A.ef,A.eg,A.eh,A.ei,A.ej,A.ek])
q(A.br,[A.h_,A.h0,A.h1,A.h2,A.h3,A.h4,A.h5,A.h6,A.bG])
q(A.av,[A.dZ,A.em,A.Q,A.eD,A.dK,A.eH,A.cU,A.bK,A.fX,A.cu,A.cv])
q(A.hm,[A.fK,A.hn])
q(A.cb,[A.cY,A.cF,A.dm])
s(A.eG,A.bW)
s(A.hV,A.x)
s(A.hF,A.x)
s(A.hG,A.aa)
s(A.hH,A.x)
s(A.hI,A.aa)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{h:"int",H:"double",q:"num",p:"String",a6:"bool",fY:"Null",w:"List",E:"Object",G:"Map",ac:"JSObject"},mangledNames:{},types:["~(ay)","h(h,bV,h)","h([h])","~(h,h,q,q,q)","~(cs,w<h>)","H(q)","h(h)","~(h,h,h,h,h,aA)","~(E?,E?)","@()","h(h,h)","p(p)","w<h>()","~(h)","~(h,H)","@(@)","h()","a6(G<p,h>)","0&()","~(p,bS)","~(h,a6)","w<+(X,X)>(a6)","@(p)","h(q)","X(h?)","e7(@)","~(@,@)","e4(@)","e5(@)","@(@,p)","~(co,h,h)","a6(bq)","~(co)","a6(be)","~(fq?,cf)","aA(h,h)","aA()","w<av>()","~(h,al)","w<dO>()","~(q,q,q,q)","bV(h)","aI(h)","co(h)","a6(p)","h(aA)","~(p,aA)","h(Z<X,aJ>,Z<X,aJ>)","a6(bp)","E(cb)","G<p,@>(et)","G<p,@>(eB)","G<p,@>(dY)","h(@,@)","~(ac)","d5(G<p,E?>)","d1(G<p,E?>)","d7(G<p,E?>)","d4(G<p,E?>)","d3(G<p,E?>)","c2(G<p,E?>)","bp(G<p,E?>)","d_(G<p,E?>)","d2(G<p,E?>)","d9(G<p,E?>)","d0(G<p,E?>)","d6(G<p,E?>)","d8(G<p,E?>)","cZ(G<p,E?>)","~(e6)","H(h)","a6(E?)","G<p,@>(aJ)","p(X)"],interceptorsByTag:null,leafTags:null,arrayRti:Symbol("$ti"),rttc:{"2;":(a,b)=>c=>c instanceof A.ae&&a.b(c.a)&&b.b(c.b),"2;bufferData,doc":(a,b)=>c=>c instanceof A.eR&&a.b(c.a)&&b.b(c.b),"2;height,width":(a,b)=>c=>c instanceof A.hK&&a.b(c.a)&&b.b(c.b),"2;image,srgb":(a,b)=>c=>c instanceof A.dP&&a.b(c.a)&&b.b(c.b),"2;inputEnd,outputEnd":(a,b)=>c=>c instanceof A.eS&&a.b(c.a)&&b.b(c.b),"2;size,table":(a,b)=>c=>c instanceof A.hL&&a.b(c.a)&&b.b(c.b),"3;height,rgba,width":(a,b,c)=>d=>d instanceof A.hM&&a.b(d.a)&&b.b(d.b)&&c.b(d.c)}}
A.vG(v.typeUniverse,JSON.parse('{"c7":"ct","jp":"ct","eF":"ct","zI":"cy","iX":{"a6":[],"T":[]},"fE":{"T":[]},"fF":{"ac":[]},"ct":{"ac":[]},"m":{"w":["1"],"F":["1"],"ac":[],"f":["1"],"aH":["1"]},"iV":{"hg":[]},"lk":{"m":["1"],"w":["1"],"F":["1"],"ac":[],"f":["1"],"aH":["1"]},"cP":{"K":["1"]},"en":{"H":[],"q":[],"bo":["q"]},"fD":{"H":[],"h":[],"q":[],"bo":["q"],"T":[]},"iY":{"H":[],"q":[],"bo":["q"],"T":[]},"di":{"p":[],"bo":["p"],"ql":[],"aH":["@"],"T":[]},"cI":{"f":["2"]},"f1":{"K":["2"]},"cQ":{"cI":["1","2"],"f":["2"],"f.E":"2"},"hB":{"cQ":["1","2"],"cI":["1","2"],"F":["2"],"f":["2"],"f.E":"2"},"hA":{"x":["2"],"w":["2"],"cI":["1","2"],"F":["2"],"f":["2"]},"c_":{"hA":["1","2"],"x":["2"],"w":["2"],"cI":["1","2"],"F":["2"],"f":["2"],"x.E":"2","f.E":"2"},"cR":{"Y":["3","4"],"G":["3","4"],"Y.K":"3","Y.V":"4"},"eq":{"a0":[]},"bC":{"x":["h"],"bW":["h"],"w":["h"],"F":["h"],"f":["h"],"x.E":"h","bW.E":"h"},"F":{"f":["1"]},"a9":{"F":["1"],"f":["1"]},"hk":{"a9":["1"],"F":["1"],"f":["1"],"a9.E":"1","f.E":"1"},"an":{"K":["1"]},"dl":{"f":["2"],"f.E":"2"},"fh":{"dl":["1","2"],"F":["2"],"f":["2"],"f.E":"2"},"fJ":{"K":["2"]},"af":{"a9":["2"],"F":["2"],"f":["2"],"a9.E":"2","f.E":"2"},"hx":{"f":["1"],"f.E":"1"},"hy":{"K":["1"]},"cc":{"f":["1"],"f.E":"1"},"e2":{"cc":["1"],"F":["1"],"f":["1"],"f.E":"1"},"hh":{"K":["1"]},"fi":{"F":["1"],"f":["1"],"f.E":"1"},"fj":{"K":["1"]},"eG":{"x":["1"],"bW":["1"],"w":["1"],"F":["1"],"f":["1"]},"hf":{"a9":["1"],"F":["1"],"f":["1"],"a9.E":"1","f.E":"1"},"ae":{"bM":[],"b_":[]},"eR":{"bM":[],"b_":[]},"hK":{"bM":[],"b_":[]},"dP":{"bM":[],"b_":[]},"eS":{"bM":[],"b_":[]},"hL":{"bM":[],"b_":[]},"hM":{"eQ":[],"b_":[]},"e0":{"G":["1","2"]},"cV":{"e0":["1","2"],"G":["1","2"]},"hD":{"f":["1"],"f.E":"1"},"dL":{"K":["1"]},"b4":{"e0":["1","2"],"G":["1","2"]},"fe":{"cE":["1"],"jG":["1"],"F":["1"],"f":["1"]},"e1":{"fe":["1"],"cE":["1"],"jG":["1"],"F":["1"],"f":["1"]},"fZ":{"a0":[]},"j1":{"a0":[]},"jN":{"a0":[]},"cl":{"cX":[]},"i9":{"cX":[]},"ia":{"cX":[]},"jI":{"cX":[]},"jH":{"cX":[]},"e_":{"cX":[]},"jE":{"a0":[]},"bE":{"Y":["1","2"],"oo":["1","2"],"G":["1","2"],"Y.K":"1","Y.V":"2"},"bF":{"F":["1"],"f":["1"],"f.E":"1"},"a3":{"K":["1"]},"lv":{"F":["1"],"f":["1"],"f.E":"1"},"c8":{"K":["1"]},"aX":{"F":["Z<1,2>"],"f":["Z<1,2>"],"f.E":"Z<1,2>"},"dk":{"K":["Z<1,2>"]},"fG":{"bE":["1","2"],"Y":["1","2"],"oo":["1","2"],"G":["1","2"],"Y.K":"1","Y.V":"2"},"bM":{"b_":[]},"eQ":{"b_":[]},"cx":{"cy":[],"ac":[],"T":[]},"cy":{"ac":[],"T":[]},"fT":{"ac":[],"ag":[]},"fN":{"oa":[],"ac":[],"ag":[],"T":[]},"az":{"bf":["1"],"ac":[],"ag":[],"aH":["1"]},"cz":{"x":["H"],"az":["H"],"w":["H"],"bf":["H"],"F":["H"],"ac":[],"ag":[],"aH":["H"],"f":["H"],"aa":["H"]},"bg":{"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"]},"fO":{"cz":[],"co":[],"x":["H"],"az":["H"],"w":["H"],"bf":["H"],"F":["H"],"ac":[],"ag":[],"aH":["H"],"f":["H"],"aa":["H"],"T":[],"x.E":"H","aa.E":"H"},"fP":{"cz":[],"of":[],"x":["H"],"az":["H"],"w":["H"],"bf":["H"],"F":["H"],"ac":[],"ag":[],"aH":["H"],"f":["H"],"aa":["H"],"T":[],"x.E":"H","aa.E":"H"},"fQ":{"bg":[],"lj":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"fR":{"bg":[],"el":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"fS":{"bg":[],"oj":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"fU":{"bg":[],"oP":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"fV":{"bg":[],"bV":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"fW":{"bg":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"dn":{"bg":[],"aA":[],"x":["h"],"az":["h"],"w":["h"],"bf":["h"],"F":["h"],"ac":[],"ag":[],"aH":["h"],"f":["h"],"aa":["h"],"T":[],"x.E":"h","aa.E":"h"},"k0":{"a0":[]},"eU":{"a0":[]},"hQ":{"K":["1"]},"eT":{"f":["1"],"f.E":"1"},"dM":{"cE":["1"],"qa":["1"],"jG":["1"],"F":["1"],"f":["1"]},"hE":{"K":["1"]},"x":{"w":["1"],"F":["1"],"f":["1"]},"Y":{"G":["1","2"]},"cE":{"jG":["1"],"F":["1"],"f":["1"]},"hO":{"cE":["1"],"jG":["1"],"F":["1"],"f":["1"]},"k6":{"Y":["p","@"],"G":["p","@"],"Y.K":"p","Y.V":"@"},"k7":{"a9":["p"],"F":["p"],"f":["p"],"a9.E":"p","f.E":"p"},"io":{"cS":["p","w<h>"]},"fH":{"a0":[]},"j3":{"a0":[]},"j2":{"cS":["E?","p"]},"j6":{"cS":["p","w<h>"]},"jP":{"cS":["p","w<h>"]},"kz":{"bo":["kz"]},"H":{"q":[],"bo":["q"]},"h":{"q":[],"bo":["q"]},"w":{"F":["1"],"f":["1"]},"q":{"bo":["q"]},"p":{"bo":["p"],"ql":[]},"ah":{"kz":[],"bo":["kz"]},"i0":{"a0":[]},"ho":{"a0":[]},"bA":{"a0":[]},"ca":{"a0":[]},"iG":{"ca":[],"a0":[]},"hp":{"a0":[]},"jM":{"a0":[]},"eC":{"a0":[]},"ie":{"a0":[]},"jm":{"a0":[]},"hi":{"a0":[]},"iI":{"a0":[]},"cd":{"us":[]},"fz":{"iH":[]},"ev":{"jn":[]},"j7":{"oC":[]},"hN":{"cj":[]},"ka":{"cj":[]},"k9":{"cj":[]},"ih":{"ff":[]},"ja":{"ff":[]},"im":{"ob":[]},"jc":{"fL":[]},"il":{"ob":[]},"jF":{"ob":[]},"je":{"bI":[]},"jh":{"bI":[]},"jg":{"bI":[]},"jd":{"bI":[]},"ji":{"bI":[]},"jf":{"bI":[]},"fg":{"bI":[]},"jV":{"dD":[]},"dp":{"dD":[]},"jl":{"dp":[],"dD":[]},"jk":{"dp":[],"dD":[]},"ii":{"fM":[]},"j9":{"fM":[]},"jj":{"oC":[]},"jO":{"o":[]},"j5":{"o":[]},"a_":{"K":["q"]},"f2":{"L":[],"f":["q"],"f.E":"q"},"f3":{"L":[],"f":["q"],"f.E":"q"},"f4":{"L":[],"f":["q"],"f.E":"q"},"f5":{"L":[],"f":["q"],"f.E":"q"},"f6":{"L":[],"f":["q"],"f.E":"q"},"f7":{"L":[],"f":["q"],"f.E":"q"},"f8":{"L":[],"f":["q"],"f.E":"q"},"f9":{"L":[],"f":["q"],"f.E":"q"},"fa":{"L":[],"f":["q"],"f.E":"q"},"fb":{"L":[],"f":["q"],"f.E":"q"},"fc":{"L":[],"f":["q"],"f.E":"q"},"c0":{"L":[],"f":["q"],"f.E":"q"},"ib":{"L":[],"f":["q"],"f.E":"q"},"cT":{"L":[],"f":["q"],"f.E":"q"},"cn":{"c5":[]},"c4":{"al":[]},"db":{"al":[]},"dg":{"al":[]},"cq":{"al":[]},"dc":{"al":[]},"cr":{"al":[]},"df":{"al":[]},"dd":{"al":[]},"de":{"al":[]},"eb":{"al":[]},"e9":{"al":[]},"ec":{"al":[]},"ea":{"al":[]},"bZ":{"V":[]},"fA":{"c1":[]},"iK":{"c1":[]},"iv":{"V":[]},"iL":{"fk":[]},"iM":{"c1":[]},"iN":{"c1":[]},"iO":{"c1":[]},"fB":{"c1":[]},"iP":{"fo":[]},"fp":{"V":[]},"iD":{"V":[]},"iC":{"bZ":[],"V":[]},"da":{"cp":[]},"fu":{"cp":[]},"iQ":{"hb":[]},"jr":{"V":[]},"iR":{"V":[]},"cC":{"V":[]},"jt":{"bT":[]},"ju":{"bT":[]},"jx":{"bT":[]},"jy":{"bT":[]},"jB":{"bT":[]},"jC":{"bT":[]},"hd":{"ex":[]},"jA":{"ex":[]},"jv":{"V":[]},"ey":{"V":[]},"dF":{"V":[]},"he":{"V":[]},"hl":{"V":[]},"jL":{"V":[]},"iT":{"hw":[]},"eL":{"V":[]},"fC":{"eL":[],"V":[]},"c6":{"f":["z"],"f.E":"z"},"aG":{"f":["z"]},"ed":{"aG":[],"f":["z"],"f.E":"z"},"ee":{"aG":[],"f":["z"],"f.E":"z"},"fv":{"aG":[],"f":["z"],"f.E":"z"},"fw":{"aG":[],"f":["z"],"f.E":"z"},"fx":{"aG":[],"f":["z"],"f.E":"z"},"fy":{"aG":[],"f":["z"],"f.E":"z"},"ef":{"aG":[],"f":["z"],"f.E":"z"},"eg":{"aG":[],"f":["z"],"f.E":"z"},"eh":{"aG":[],"f":["z"],"f.E":"z"},"ei":{"aG":[],"f":["z"],"f.E":"z"},"ej":{"aG":[],"f":["z"],"f.E":"z"},"ek":{"aG":[],"f":["z"],"f.E":"z"},"h_":{"br":[]},"h0":{"br":[]},"h1":{"br":[]},"h2":{"br":[]},"h3":{"br":[]},"h4":{"br":[]},"h5":{"br":[]},"h6":{"br":[]},"bG":{"br":[]},"dr":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"ds":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dt":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"du":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dv":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dw":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"jo":{"K":["z"]},"dx":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dy":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dz":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dA":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dB":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dC":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"ap":{"z":[],"L":[],"f":["q"],"K":["z"],"f.E":"q"},"dZ":{"av":[]},"em":{"av":[]},"Q":{"av":[]},"eD":{"av":[]},"dK":{"av":[]},"eH":{"av":[]},"cU":{"av":[]},"bK":{"av":[]},"fX":{"av":[]},"cu":{"av":[]},"cv":{"av":[]},"cY":{"cb":[]},"cF":{"cb":[]},"dm":{"cb":[]},"fK":{"hm":[]},"hn":{"hm":[]},"oa":{"ag":[]},"oj":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"aA":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"uw":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"lj":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"oP":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"el":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"bV":{"w":["h"],"F":["h"],"ag":[],"f":["h"]},"co":{"w":["H"],"F":["H"],"ag":[],"f":["H"]},"of":{"w":["H"],"F":["H"],"ag":[],"f":["H"]},"z":{"L":[],"K":["z"],"f":["q"]}}'))
A.vF(v.typeUniverse,JSON.parse('{"eG":1,"hV":2,"az":1,"hO":1,"ig":2,"jD":1}'))
var u={c:"max must be in range 0 < max \u2264 2^32, was "}
var t=(function rtii(){var s=A.O
return{bK:s("bY"),M:s("dY"),G:s("L"),bP:s("bo<@>"),W:s("e1<p>"),O:s("F<@>"),fz:s("a0"),iW:s("is"),ho:s("iu"),lW:s("o"),_:s("cX"),c:s("b4<aW,h>"),fH:s("cY"),d:s("c2"),lz:s("be"),hp:s("cZ"),gb:s("e4"),hI:s("e5"),p6:s("d_"),B:s("bp"),gS:s("bq"),lN:s("d0"),eY:s("d1"),dJ:s("d2"),fn:s("d3"),nW:s("e7"),dc:s("d4"),mL:s("d5"),bw:s("d6"),iU:s("d7"),nP:s("d8"),kp:s("d9"),co:s("fr"),a6:s("ix"),lq:s("iy"),lJ:s("fs"),aw:s("iE"),P:s("bS"),r:s("al"),w:s("aG"),e:s("el"),id:s("f<H>"),e7:s("f<@>"),fm:s("f<h>"),iw:s("m<i_>"),nO:s("m<i3>"),an:s("m<ic>"),aH:s("m<fd>"),mM:s("m<ik>"),n5:s("m<iq>"),a_:s("m<it>"),lv:s("m<fk>"),lM:s("m<fo>"),g7:s("m<bp>"),dA:s("m<e6>"),nK:s("m<fr>"),Q:s("m<c6>"),aQ:s("m<el>"),ns:s("m<cs>"),aX:s("m<j4>"),iy:s("m<fI>"),hc:s("m<w<w<w<h>>>>"),o:s("m<w<w<h>>>"),S:s("m<w<h>>"),oI:s("m<X>"),bV:s("m<G<p,@>>"),li:s("m<G<p,h>>"),e2:s("m<G<p,p?>>"),gq:s("m<aI>"),F:s("m<cw>"),mk:s("m<cx>"),hf:s("m<E>"),fi:s("m<hb>"),A:s("m<av>"),mS:s("m<dE>"),na:s("m<bT>"),k9:s("m<jz>"),jj:s("m<cD>"),aa:s("m<+(X,X)>"),i5:s("m<zM>"),s:s("m<p>"),fZ:s("m<jK>"),gF:s("m<bV>"),a:s("m<aA>"),by:s("m<ch>"),ip:s("m<jS>"),oB:s("m<R>"),x:s("m<hw>"),bR:s("m<jW>"),n0:s("m<k1>"),kv:s("m<eP>"),o0:s("m<dO>"),fC:s("m<cj>"),g2:s("m<kd>"),n:s("m<H>"),C:s("m<@>"),t:s("m<h>"),oe:s("m<bY?>"),gU:s("m<j_?>"),o6:s("m<X?>"),mD:s("m<bV?>"),e5:s("m<aA?>"),R:s("m<~(ay)>"),l_:s("aH<@>"),u:s("fE"),m:s("ac"),dY:s("c7"),dX:s("bf<@>"),fg:s("cs"),kn:s("w<el>"),dT:s("w<w<el>>"),cc:s("w<w<ch>>"),ez:s("w<E>"),k1:s("w<av>"),cf:s("w<dE>"),o3:s("w<+(X,X)>"),ac:s("w<hq>"),jz:s("w<ch>"),jt:s("w<ht>"),as:s("w<hu>"),f4:s("w<hv>"),a1:s("w<dO>"),q:s("w<H>"),j:s("w<@>"),L:s("w<h>"),aq:s("w<bY?>"),hQ:s("w<cp?>"),kb:s("w<ch?>"),a3:s("w<hJ?>"),dW:s("w<h?>"),mU:s("X"),ev:s("Z<X,aJ>"),lK:s("G<p,E>"),je:s("G<p,p>"),dV:s("G<p,h>"),I:s("G<@,@>"),f:s("G<p,E?>"),l:s("dm"),md:s("aI"),eb:s("cx"),dQ:s("cz"),aj:s("bg"),dO:s("az<@>"),hD:s("dn"),h:s("et"),bj:s("dp"),b:s("fY"),K:s("E"),U:s("aJ"),mK:s("z"),Z:s("av"),dS:s("dE"),ok:s("jw"),dM:s("hd"),mi:s("ex"),fF:s("ey"),gH:s("dF"),b0:s("ca"),k:s("eA"),lZ:s("zL"),aK:s("+()"),iu:s("+(h,a6)"),J:s("cb"),hF:s("hf<p>"),E:s("eB"),N:s("p"),eB:s("cf"),os:s("cF"),e8:s("jJ"),aJ:s("T"),mC:s("bV"),D:s("aA"),cx:s("eF"),aO:s("hq"),f_:s("ht"),h2:s("hu"),ij:s("hv"),cF:s("hx<p>"),kg:s("ah"),nA:s("hJ"),e6:s("kb"),y:s("a6"),dB:s("a6(p)"),i:s("H"),z:s("@"),p:s("h"),gK:s("pO<fY>?"),er:s("cp?"),jH:s("lj?"),cV:s("ac?"),cU:s("w<bp>?"),g:s("w<@>?"),T:s("w<h>?"),iM:s("w<cp?>?"),gy:s("w<h?>?"),lG:s("G<p,p>?"),Y:s("G<@,@>?"),X:s("E?"),jv:s("p?"),nh:s("aA?"),nX:s("hr?"),fA:s("ch?"),nk:s("jT?"),V:s("k8?"),fU:s("a6?"),jX:s("H?"),v:s("h?"),jh:s("q?"),ec:s("~(h,a6)?"),H:s("q"),mX:s("~(cs,w<h>)"),lc:s("~(p,@)"),kX:s("~(h,a6)"),jO:s("~(q,q,q,q)")}})();(function constants(){var s=hunkHelpers.makeConstList
B.ff=J.iJ.prototype
B.b=J.m.prototype
B.a=J.fD.prototype
B.c=J.en.prototype
B.n=J.di.prototype
B.fg=J.c7.prototype
B.fh=J.fF.prototype
B.o9=A.cx.prototype
B.aG=A.fN.prototype
B.u=A.fO.prototype
B.a2=A.fP.prototype
B.ac=A.fQ.prototype
B.m=A.fR.prototype
B.ad=A.fS.prototype
B.r=A.fU.prototype
B.l=A.fV.prototype
B.d=A.dn.prototype
B.cV=J.jp.prototype
B.bl=J.eF.prototype
B.dg=new A.dX(0,"translation")
B.bn=new A.dX(1,"rotation")
B.dh=new A.dX(2,"scale")
B.aK=new A.dX(3,"weights")
B.bo=new A.kw(127)
B.aj=new A.i4(0,"direct")
B.aL=new A.i4(1,"alpha")
B.bp=new A.aE(0,"none")
B.aM=new A.aE(3,"bitfields")
B.aN=new A.aE(6,"alphaBitfields")
B.bq=new A.dZ(!1)
B.T=new A.i7(0,"littleEndian")
B.ak=new A.i7(1,"bigEndian")
B.du=new A.fj(A.O("fj<0&>"))
B.aO=new A.iI()
B.br=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.dv=function() {
  var toStringFunction = Object.prototype.toString;
  function getTag(o) {
    var s = toStringFunction.call(o);
    return s.substring(8, s.length - 1);
  }
  function getUnknownTag(object, tag) {
    if (/^HTML[A-Z].*Element$/.test(tag)) {
      var name = toStringFunction.call(object);
      if (name == "[object Object]") return null;
      return "HTMLElement";
    }
  }
  function getUnknownTagGenericBrowser(object, tag) {
    if (object instanceof HTMLElement) return "HTMLElement";
    return getUnknownTag(object, tag);
  }
  function prototypeForTag(tag) {
    if (typeof window == "undefined") return null;
    if (typeof window[tag] == "undefined") return null;
    var constructor = window[tag];
    if (typeof constructor != "function") return null;
    return constructor.prototype;
  }
  function discriminator(tag) { return null; }
  var isBrowser = typeof HTMLElement == "function";
  return {
    getTag: getTag,
    getUnknownTag: isBrowser ? getUnknownTagGenericBrowser : getUnknownTag,
    prototypeForTag: prototypeForTag,
    discriminator: discriminator };
}
B.dA=function(getTagFallback) {
  return function(hooks) {
    if (typeof navigator != "object") return hooks;
    var userAgent = navigator.userAgent;
    if (typeof userAgent != "string") return hooks;
    if (userAgent.indexOf("DumpRenderTree") >= 0) return hooks;
    if (userAgent.indexOf("Chrome") >= 0) {
      function confirm(p) {
        return typeof window == "object" && window[p] && window[p].name == p;
      }
      if (confirm("Window") && confirm("HTMLElement")) return hooks;
    }
    hooks.getTag = getTagFallback;
  };
}
B.dw=function(hooks) {
  if (typeof dartExperimentalFixupGetTag != "function") return hooks;
  hooks.getTag = dartExperimentalFixupGetTag(hooks.getTag);
}
B.dz=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Firefox") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "GeoGeolocation": "Geolocation",
    "Location": "!Location",
    "WorkerMessageEvent": "MessageEvent",
    "XMLDocument": "!Document"};
  function getTagFirefox(o) {
    var tag = getTag(o);
    return quickMap[tag] || tag;
  }
  hooks.getTag = getTagFirefox;
}
B.dy=function(hooks) {
  if (typeof navigator != "object") return hooks;
  var userAgent = navigator.userAgent;
  if (typeof userAgent != "string") return hooks;
  if (userAgent.indexOf("Trident/") == -1) return hooks;
  var getTag = hooks.getTag;
  var quickMap = {
    "BeforeUnloadEvent": "Event",
    "DataTransfer": "Clipboard",
    "HTMLDDElement": "HTMLElement",
    "HTMLDTElement": "HTMLElement",
    "HTMLPhraseElement": "HTMLElement",
    "Position": "Geoposition"
  };
  function getTagIE(o) {
    var tag = getTag(o);
    var newTag = quickMap[tag];
    if (newTag) return newTag;
    if (tag == "Object") {
      if (window.DataView && (o instanceof window.DataView)) return "DataView";
    }
    return tag;
  }
  function prototypeForTagIE(tag) {
    var constructor = window[tag];
    if (constructor == null) return null;
    return constructor.prototype;
  }
  hooks.getTag = getTagIE;
  hooks.prototypeForTag = prototypeForTagIE;
}
B.dx=function(hooks) {
  var getTag = hooks.getTag;
  var prototypeForTag = hooks.prototypeForTag;
  function getTagFixed(o) {
    var tag = getTag(o);
    if (tag == "Document") {
      if (!!o.xmlVersion) return "!Document";
      return "!HTMLDocument";
    }
    return tag;
  }
  function prototypeForTagFixed(tag) {
    if (tag == "Document") return null;
    return prototypeForTag(tag);
  }
  hooks.getTag = getTagFixed;
  hooks.prototypeForTag = prototypeForTagFixed;
}
B.bs=function(hooks) { return hooks; }

B.aP=new A.j2()
B.bt=new A.j6()
B.dB=new A.jm()
B.N=new A.lY()
B.a3=new A.jP()
B.a4=new A.m8()
B.O=new A.mo()
B.dC=new A.mA()
B.dD=new A.mT()
B.a5=new A.bB(0,"rgba")
B.a6=new A.bB(1,"bgra")
B.al=new A.bB(2,"abgr")
B.a7=new A.bB(3,"argb")
B.aQ=new A.bB(4,"rgb")
B.am=new A.bB(5,"bgr")
B.bu=new A.bB(6,"grayAlpha")
B.bv=new A.bB(7,"red")
B.bw=new A.kE(4,"luminance")
B.dE=new A.cW(0,"red")
B.dF=new A.cW(1,"green")
B.dG=new A.cW(2,"blue")
B.dH=new A.cW(3,"alpha")
B.dI=new A.cW(4,"other")
B.bx=new A.e3(0,"uint")
B.aR=new A.e3(1,"half")
B.aS=new A.e3(2,"float")
B.by=new A.bD(0,"none")
B.bz=new A.o("Zstandard: truncated Huffman weights",null,null)
B.dQ=new A.o("Invalid ETC1S code-length code count",null,null)
B.dR=new A.o("Zstandard: corrupt FSE distribution",null,null)
B.dS=new A.o("Zstandard: truncated compressed block",null,null)
B.aT=new A.o("Invalid UASTC partition pattern",null,null)
B.dT=new A.o("GLB chunk extends past end of file",null,null)
B.dU=new A.o("Zstandard: literal overrun",null,null)
B.dV=new A.o("BasisLZ slice models are empty",null,null)
B.dW=new A.o("BasisLZ upper prediction at row 0",null,null)
B.dX=new A.o("Zstandard: reserved block type",null,null)
B.dY=new A.o("ETC1S repeat of a zero code size",null,null)
B.dZ=new A.o("Zstandard: missing bitstream sentinel",null,null)
B.e_=new A.o("BasisLZ codebook index out of range",null,null)
B.e0=new A.o("ETC1S code size run overflows",null,null)
B.e1=new A.o("ETC1S repeat code with no prior size",null,null)
B.e2=new A.o("Zstandard: repeat mode with no previous table",null,null)
B.bA=new A.o("Draco buffer view is out of range",null,null)
B.aU=new A.o("Zstandard: output overflow",null,null)
B.e3=new A.o("Zstandard: empty Huffman table",null,null)
B.e4=new A.o("ETC1S VLC run is too long",null,null)
B.e5=new A.o("Zstandard: jump table overflow",null,null)
B.e6=new A.o("BasisLZ global data is too short",null,null)
B.e7=new A.o("Draco compressed primitive has no indices",null,null)
B.e8=new A.o("Zstandard: truncated block header",null,null)
B.e9=new A.o("BasisLZ left prediction at column 0",null,null)
B.ea=new A.o("Zstandard: treeless literals with no previous table",null,null)
B.eb=new A.o("Zstandard: truncated RLE block",null,null)
B.ec=new A.o("Invalid UASTC block mode",null,null)
B.ed=new A.o("ETC1S Huffman code size out of range",null,null)
B.ee=new A.o("Zstandard: FSE table spread mismatch",null,null)
B.ef=new A.o("Zstandard: frame content size mismatch",null,null)
B.eg=new A.o("BasisLZ selector history index out of range",null,null)
B.eh=new A.o("BasisLZ slice overflows its mip level",null,null)
B.ei=new A.o("BasisLZ image index out of range",null,null)
B.ej=new A.o("Zstandard: misaligned RLE table byte",null,null)
B.ek=new A.o("Zstandard: truncated raw block",null,null)
B.el=new A.o("GLB contains multiple BIN chunks",null,null)
B.em=new A.o("BasisLZ global data sections overflow",null,null)
B.en=new A.o("Zstandard: Huffman table underfilled",null,null)
B.eo=new A.o("GLB too short to contain a header",null,null)
B.ep=new A.o("BasisLZ global data is empty",null,null)
B.eq=new A.o("Zstandard: truncated input",null,null)
B.er=new A.o("Zstandard: bad literal stream split",null,null)
B.es=new A.o("Truncated GLB chunk header",null,null)
B.et=new A.o("LZ back-reference before start of output",null,null)
B.eu=new A.o("Invalid ETC1S Huffman code",null,null)
B.bB=new A.o("Zstandard: too many Huffman weights",null,null)
B.ev=new A.o("Zstandard: truncated RLE literals",null,null)
B.ew=new A.o("Zstandard: sequence bitstream too short",null,null)
B.ex=new A.o("BasisLZ hybrid selector codebooks are unsupported",null,null)
B.ey=new A.o("Zstandard: zero repeat offset",null,null)
B.ez=new A.o("UASTC payload is too small for image size",null,null)
B.eA=new A.o("ETC1S code sizes overflow the table",null,null)
B.aV=new A.o("EXT_meshopt_compression stream reads past the end of its data",null,null)
B.eB=new A.o("BasisLZ diagonal prediction at edge",null,null)
B.eC=new A.o("BasisLZ selector history buffer is empty",null,null)
B.eD=new A.o("Zstandard: FSE symbol out of range",null,null)
B.eE=new A.o("Zstandard: content size exceeds 2^53",null,null)
B.eF=new A.o("Zstandard: FSE accuracy log too large",null,null)
B.eG=new A.o("Zstandard: bad frame magic",null,null)
B.eH=new A.o("Zstandard: truncated Huffman description",null,null)
B.eI=new A.o("Zstandard: Huffman stream exhausted",null,null)
B.bC=new A.o("Zstandard: sequence bitstream exhausted",null,null)
B.eJ=new A.o("Zstandard: Huffman code longer than 11 bits",null,null)
B.eK=new A.o("Zstandard: truncated frame header",null,null)
B.eL=new A.o("Mesh primitive is missing POSITION attribute",null,null)
B.eM=new A.o("Zstandard: invalid Huffman weight sum",null,null)
B.eN=new A.o("ETC1S Huffman code sizes are not valid",null,null)
B.eO=new A.o("Zstandard: match offset before output",null,null)
B.eP=new A.o("BasisLZ selector model is empty",null,null)
B.eQ=new A.o("Zstandard: reserved descriptor bits set",null,null)
B.eR=new A.o("GLB is missing the required JSON chunk",null,null)
B.eS=new A.o("Zstandard: missing sequences section",null,null)
B.eT=new A.o("GLB contains multiple JSON chunks",null,null)
B.eU=new A.o("BasisLZ endpoint models are empty",null,null)
B.eV=new A.o("Zstandard: empty bitstream",null,null)
B.eW=new A.o("ETC1S Huffman codes are ambiguous",null,null)
B.eX=new A.o("Zstandard: truncated literals section",null,null)
B.eY=new A.o("Zstandard: dictionaries are unsupported",null,null)
B.eZ=new A.o("ETC1S Huffman table is too large",null,null)
B.f_=new A.o("BasisLZ global selector codebooks are unsupported",null,null)
B.f0=new A.o("Zstandard: Huffman stream not fully consumed",null,null)
B.f1=new A.o("Zstandard: truncated raw literals",null,null)
B.f2=new A.o("BasisLZ selector run is too long",null,null)
B.f3=new A.o("Zstandard: RLE symbol out of range",null,null)
B.f4=new A.o("Zstandard: truncated jump table",null,null)
B.f5=new A.o("Primitive is not Draco compressed",null,null)
B.f6=new A.o("Zstandard: reserved sequence mode bits",null,null)
B.y=new A.aW(0,"uint1")
B.B=new A.aW(1,"uint2")
B.H=new A.aW(10,"float32")
B.P=new A.aW(11,"float64")
B.C=new A.aW(2,"uint4")
B.f=new A.aW(3,"uint8")
B.o=new A.aW(4,"uint16")
B.I=new A.aW(5,"uint32")
B.Q=new A.aW(6,"int8")
B.R=new A.aW(7,"int16")
B.S=new A.aW(8,"int32")
B.E=new A.aW(9,"float16")
B.bD=new A.iw(1,"page")
B.i=new A.iw(2,"sequence")
B.bE=new A.be("SCALAR",1,0,"scalar")
B.bF=new A.be("VEC4",4,3,"vec4")
B.bG=new A.bq(5120,1,0,"byte_")
B.bH=new A.bq(5121,1,1,"unsignedByte")
B.bI=new A.bq(5122,2,2,"short")
B.aW=new A.bq(5123,2,3,"unsignedShort")
B.an=new A.bq(5125,4,4,"unsignedInt")
B.bJ=new A.bq(5126,4,5,"float")
B.F=new A.kX(1,"bakeNative")
B.ao=new A.iB(0,"none")
B.fc=new A.iB(1,"deflate")
B.bK=new A.e8(2,"cur")
B.e=new A.aF(0,"none")
B.bL=new A.aF(1,"byte")
B.bM=new A.aF(10,"sRational")
B.bN=new A.aF(11,"single")
B.bO=new A.aF(12,"double")
B.bP=new A.aF(13,"ifd")
B.k=new A.aF(2,"ascii")
B.j=new A.aF(3,"short")
B.q=new A.aF(4,"long")
B.w=new A.aF(5,"rational")
B.bQ=new A.aF(6,"sByte")
B.U=new A.aF(7,"undefined")
B.bR=new A.aF(8,"sShort")
B.bS=new A.aF(9,"sLong")
B.fi=new A.lo(null)
B.fj=new A.lp(null)
B.aX=new A.dj(0,0,"none")
B.bT=new A.dj(1,1,"basisLz")
B.fm=new A.lt(!1,255)
B.fn=s([0,0],t.n)
B.bU=s([0,0,0],t.n)
B.X=s([0,2,8],t.t)
B.fw=s([0,4,2,1],t.t)
B.fd=new A.e8(0,"invalid")
B.fe=new A.e8(1,"ico")
B.fC=s([B.fd,B.fe,B.bK],A.O("m<e8>"))
B.b0=s([1,1,2,3,2,1,1,2,0,2,1,1,1,1,1,1,2,1,1],t.t)
B.fS=s([1,1],t.n)
B.b1=s([1,1,1],t.n)
B.fU=s([1,1,1,1],t.n)
B.b2=s([0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],t.t)
B.bX=s([252,243,207,63],t.t)
B.bY=s([3,3,3,3,3,3,3,3,4,4,4,4,4,4,4,2,2,2,3],t.t)
B.oe=new A.ew(0,"none")
B.cY=new A.ew(1,"background")
B.cZ=new A.ew(2,"previous")
B.bZ=s([B.oe,B.cY,B.cZ],A.O("m<ew>"))
B.ap=s([292,260,226,226],t.t)
B.h3=s([0,1,2,3,4,5,6,7,8,10,12,14,16,20,24,28,32,40,48,56,64,80,96,112,128,160,192,224,0],t.t)
B.c_=s([2,3,7],t.t)
B.aq=s([3226,6412,200,168,38,38,134,134,100,100,100,100,68,68,68,68],t.t)
B.h9=s([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,3,7],t.t)
B.hb=s([1,1,1,1,2,2,3,3,4,6,7,8,9,10,11,12,13,14,15,16],t.t)
B.ho=s([3,3,11],t.t)
B.ba=s([128,128,128,128,128,128,128,128,128,128,128],t.t)
B.c6=s([B.ba,B.ba,B.ba],t.S)
B.io=s([253,136,254,255,228,219,128,128,128,128,128],t.t)
B.jB=s([189,129,242,255,227,213,255,219,128,128,128],t.t)
B.jG=s([106,126,227,252,214,209,255,255,128,128,128],t.t)
B.lo=s([B.io,B.jB,B.jG],t.S)
B.lw=s([1,98,248,255,236,226,255,255,128,128,128],t.t)
B.hu=s([181,133,238,254,221,234,255,154,128,128,128],t.t)
B.hs=s([78,134,202,247,198,180,255,219,128,128,128],t.t)
B.m3=s([B.lw,B.hu,B.hs],t.S)
B.ii=s([1,185,249,255,243,255,128,128,128,128,128],t.t)
B.lt=s([184,150,247,255,236,224,128,128,128,128,128],t.t)
B.ne=s([77,110,216,255,236,230,128,128,128,128,128],t.t)
B.kR=s([B.ii,B.lt,B.ne],t.S)
B.kZ=s([1,101,251,255,241,255,128,128,128,128,128],t.t)
B.il=s([170,139,241,252,236,209,255,255,128,128,128],t.t)
B.l5=s([37,116,196,243,228,255,255,255,128,128,128],t.t)
B.i_=s([B.kZ,B.il,B.l5],t.S)
B.jX=s([1,204,254,255,245,255,128,128,128,128,128],t.t)
B.nB=s([207,160,250,255,238,128,128,128,128,128,128],t.t)
B.nA=s([102,103,231,255,211,171,128,128,128,128,128],t.t)
B.iS=s([B.jX,B.nB,B.nA],t.S)
B.hP=s([1,152,252,255,240,255,128,128,128,128,128],t.t)
B.nG=s([177,135,243,255,234,225,128,128,128,128,128],t.t)
B.kK=s([80,129,211,255,194,224,128,128,128,128,128],t.t)
B.ln=s([B.hP,B.nG,B.kK],t.S)
B.ca=s([1,1,255,128,128,128,128,128,128,128,128],t.t)
B.lN=s([246,1,255,128,128,128,128,128,128,128,128],t.t)
B.kr=s([255,128,128,128,128,128,128,128,128,128,128],t.t)
B.nV=s([B.ca,B.lN,B.kr],t.S)
B.iL=s([B.c6,B.lo,B.m3,B.kR,B.i_,B.iS,B.ln,B.nV],t.o)
B.ng=s([198,35,237,223,193,187,162,160,145,155,62],t.t)
B.im=s([131,45,198,221,172,176,220,157,252,221,1],t.t)
B.nf=s([68,47,146,208,149,167,221,162,255,223,128],t.t)
B.k8=s([B.ng,B.im,B.nf],t.S)
B.m5=s([1,149,241,255,221,224,255,255,128,128,128],t.t)
B.mq=s([184,141,234,253,222,220,255,199,128,128,128],t.t)
B.km=s([81,99,181,242,176,190,249,202,255,255,128],t.t)
B.n1=s([B.m5,B.mq,B.km],t.S)
B.mO=s([1,129,232,253,214,197,242,196,255,255,128],t.t)
B.nw=s([99,121,210,250,201,198,255,202,128,128,128],t.t)
B.lp=s([23,91,163,242,170,187,247,210,255,255,128],t.t)
B.kv=s([B.mO,B.nw,B.lp],t.S)
B.jb=s([1,200,246,255,234,255,128,128,128,128,128],t.t)
B.mC=s([109,178,241,255,231,245,255,255,128,128,128],t.t)
B.h2=s([44,130,201,253,205,192,255,255,128,128,128],t.t)
B.n6=s([B.jb,B.mC,B.h2],t.S)
B.hI=s([1,132,239,251,219,209,255,165,128,128,128],t.t)
B.fD=s([94,136,225,251,218,190,255,255,128,128,128],t.t)
B.mS=s([22,100,174,245,186,161,255,199,128,128,128],t.t)
B.kX=s([B.hI,B.fD,B.mS],t.S)
B.mp=s([1,182,249,255,232,235,128,128,128,128,128],t.t)
B.lg=s([124,143,241,255,227,234,128,128,128,128,128],t.t)
B.jw=s([35,77,181,251,193,211,255,205,128,128,128],t.t)
B.jJ=s([B.mp,B.lg,B.jw],t.S)
B.nW=s([1,157,247,255,236,231,255,255,128,128,128],t.t)
B.iK=s([121,141,235,255,225,227,255,255,128,128,128],t.t)
B.mL=s([45,99,188,251,195,217,255,224,128,128,128],t.t)
B.hY=s([B.nW,B.iK,B.mL],t.S)
B.fE=s([1,1,251,255,213,255,128,128,128,128,128],t.t)
B.hc=s([203,1,248,255,255,128,128,128,128,128,128],t.t)
B.mr=s([137,1,177,255,224,255,128,128,128,128,128],t.t)
B.hQ=s([B.fE,B.hc,B.mr],t.S)
B.mf=s([B.k8,B.n1,B.kv,B.n6,B.kX,B.jJ,B.hY,B.hQ],t.o)
B.iY=s([253,9,248,251,207,208,255,192,128,128,128],t.t)
B.lO=s([175,13,224,243,193,185,249,198,255,255,128],t.t)
B.nT=s([73,17,171,221,161,179,236,167,255,234,128],t.t)
B.lE=s([B.iY,B.lO,B.nT],t.S)
B.mb=s([1,95,247,253,212,183,255,255,128,128,128],t.t)
B.kD=s([239,90,244,250,211,209,255,255,128,128,128],t.t)
B.nd=s([155,77,195,248,188,195,255,255,128,128,128],t.t)
B.mo=s([B.mb,B.kD,B.nd],t.S)
B.jZ=s([1,24,239,251,218,219,255,205,128,128,128],t.t)
B.lX=s([201,51,219,255,196,186,128,128,128,128,128],t.t)
B.kC=s([69,46,190,239,201,218,255,228,128,128,128],t.t)
B.m7=s([B.jZ,B.lX,B.kC],t.S)
B.jE=s([1,191,251,255,255,128,128,128,128,128,128],t.t)
B.l3=s([223,165,249,255,213,255,128,128,128,128,128],t.t)
B.lv=s([141,124,248,255,255,128,128,128,128,128,128],t.t)
B.mM=s([B.jE,B.l3,B.lv],t.S)
B.kb=s([1,16,248,255,255,128,128,128,128,128,128],t.t)
B.iI=s([190,36,230,255,236,255,128,128,128,128,128],t.t)
B.ip=s([149,1,255,128,128,128,128,128,128,128,128],t.t)
B.hJ=s([B.kb,B.iI,B.ip],t.S)
B.lr=s([1,226,255,128,128,128,128,128,128,128,128],t.t)
B.lH=s([247,192,255,128,128,128,128,128,128,128,128],t.t)
B.nc=s([240,128,255,128,128,128,128,128,128,128,128],t.t)
B.he=s([B.lr,B.lH,B.nc],t.S)
B.n5=s([1,134,252,255,255,128,128,128,128,128,128],t.t)
B.lf=s([213,62,250,255,255,128,128,128,128,128,128],t.t)
B.nE=s([55,93,255,128,128,128,128,128,128,128,128],t.t)
B.lq=s([B.n5,B.lf,B.nE],t.S)
B.ic=s([B.lE,B.mo,B.m7,B.mM,B.hJ,B.he,B.lq,B.c6],t.o)
B.lh=s([202,24,213,235,186,191,220,160,240,175,255],t.t)
B.ik=s([126,38,182,232,169,184,228,174,255,187,128],t.t)
B.hM=s([61,46,138,219,151,178,240,170,255,216,128],t.t)
B.mk=s([B.lh,B.ik,B.hM],t.S)
B.kJ=s([1,112,230,250,199,191,247,159,255,255,128],t.t)
B.hX=s([166,109,228,252,211,215,255,174,128,128,128],t.t)
B.l0=s([39,77,162,232,172,180,245,178,255,255,128],t.t)
B.mi=s([B.kJ,B.hX,B.l0],t.S)
B.kL=s([1,52,220,246,198,199,249,220,255,255,128],t.t)
B.iQ=s([124,74,191,243,183,193,250,221,255,255,128],t.t)
B.jv=s([24,71,130,219,154,170,243,182,255,255,128],t.t)
B.mg=s([B.kL,B.iQ,B.jv],t.S)
B.jt=s([1,182,225,249,219,240,255,224,128,128,128],t.t)
B.nD=s([149,150,226,252,216,205,255,171,128,128,128],t.t)
B.o1=s([28,108,170,242,183,194,254,223,255,255,128],t.t)
B.nr=s([B.jt,B.nD,B.o1],t.S)
B.o2=s([1,81,230,252,204,203,255,192,128,128,128],t.t)
B.mz=s([123,102,209,247,188,196,255,233,128,128,128],t.t)
B.na=s([20,95,153,243,164,173,255,203,128,128,128],t.t)
B.mA=s([B.o2,B.mz,B.na],t.S)
B.ki=s([1,222,248,255,216,213,128,128,128,128,128],t.t)
B.le=s([168,175,246,252,235,205,255,255,128,128,128],t.t)
B.jy=s([47,116,215,255,211,212,255,255,128,128,128],t.t)
B.iC=s([B.ki,B.le,B.jy],t.S)
B.kg=s([1,121,236,253,212,214,255,255,128,128,128],t.t)
B.kM=s([141,84,213,252,201,202,255,219,128,128,128],t.t)
B.lC=s([42,80,160,240,162,185,255,205,128,128,128],t.t)
B.jN=s([B.kg,B.kM,B.lC],t.S)
B.nK=s([244,1,255,128,128,128,128,128,128,128,128],t.t)
B.fB=s([238,1,255,128,128,128,128,128,128,128,128],t.t)
B.lI=s([B.ca,B.nK,B.fB],t.S)
B.h_=s([B.mk,B.mi,B.mg,B.nr,B.mA,B.iC,B.jN,B.lI],t.o)
B.hK=s([B.iL,B.mf,B.ic,B.h_],t.hc)
B.c2=s([511,1023,2047,4095],t.t)
B.fk=new A.dj(2,2,"zstandard")
B.fl=new A.dj(3,3,"zlib")
B.hZ=s([B.aX,B.bT,B.fk,B.fl],A.O("m<dj>"))
B.c3=s([63,207,243,252],t.t)
B.ia=s([70,83,67,66],t.t)
B.iu=s([8,8,4,2],t.t)
B.fO=s([173,148,140],t.t)
B.fP=s([176,155,140,135],t.t)
B.fM=s([180,157,141,134,130],t.t)
B.ha=s([254,254,243,230,196,177,153,140,133,130,129],t.t)
B.c5=s([B.fO,B.fP,B.fM,B.ha],t.S)
B.ix=s([0,1,2,3,4,6,8,12,16,24,32,48,64,96,128,192,256,384,512,768,1024,1536,2048,3072,4096,6144,8192,12288,16384,24576],t.t)
B.iF=s([5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5],t.t)
B.c7=s([0,1,3,7,15,31,63,127,255,511,1023,2047,4095],t.t)
B.at=s([0,1,2,3,4,4,5,5,6,6,6,6,7,7,7,7,8,8,8,8,8,8,8,8,9,9,9,9,9,9,9,9,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,0,0,16,17,18,18,19,19,20,20,20,20,21,21,21,21,22,22,22,22,22,22,22,22,23,23,23,23,23,23,23,23,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29],t.t)
B.mN=s([0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0],t.t)
B.jk=s([0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0],t.t)
B.iv=s([1,1,0,0,1,1,0,0,1,0,0,0,0,0,0,0],t.t)
B.iE=s([0,0,0,0,0,0,0,1,0,0,1,1,0,0,1,1],t.t)
B.hg=s([1,1,1,1,1,1,1,1,0,0,0,0,1,1,1,1],t.t)
B.h1=s([0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0],t.t)
B.jT=s([0,0,0,1,0,0,1,1,1,1,1,1,1,1,1,1],t.t)
B.j3=s([0,1,1,1,0,0,1,1,0,0,1,1,0,0,1,1],t.t)
B.mw=s([1,1,0,0,0,0,0,0,0,0,1,1,1,1,0,0],t.t)
B.jO=s([0,1,1,1,0,1,1,1,0,0,0,0,0,0,0,0],t.t)
B.nl=s([0,0,0,0,0,0,0,0,1,1,1,0,1,1,1,0],t.t)
B.j6=s([1,1,0,0,0,0,0,0,0,0,0,0,1,1,0,0],t.t)
B.l2=s([0,1,1,1,0,0,1,1,0,0,0,0,0,0,0,0],t.t)
B.jH=s([0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1],t.t)
B.iZ=s([1,1,1,1,1,1,1,1,1,1,1,1,0,1,1,0],t.t)
B.nv=s([1,1,0,0,1,1,0,0,1,1,0,0,1,0,0,0],t.t)
B.nU=s([1,1,1,1,1,1,1,1,1,0,0,0,1,0,0,0],t.t)
B.lL=s([0,0,1,1,0,1,1,0,1,1,0,0,1,0,0,0],t.t)
B.lZ=s([1,1,1,1,0,1,1,1,0,0,0,0,0,0,0,0],t.t)
B.iU=s([B.mN,B.jk,B.iv,B.iE,B.hg,B.h1,B.jT,B.j3,B.mw,B.jO,B.nl,B.j6,B.l2,B.jH,B.iZ,B.nv,B.nU,B.lL,B.lZ],t.S)
B.lV=s([],t.t)
B.fx=s([0,64],t.t)
B.ft=s([0,21,43,64],t.t)
B.n_=s([0,9,18,27,37,46,55,64],t.t)
B.iO=s([0,4,8,12,17,21,25,29,35,39,43,47,52,56,60,64],t.t)
B.kh=s([0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64],t.t)
B.c8=s([B.lV,B.fx,B.ft,B.n_,B.iO,B.kh],t.S)
B.b5=s([171,75,84,88,32,50,48,187,13,10,26,10],t.t)
B.au=s([0,1,1,2,4,8,1,1,2,4,8,4,8,4],t.t)
B.c9=s([2954,2956,2958,2962,2970,2986,3018,3082,3212,3468,3980,5004],t.t)
B.fv=s([0,2,4,8],t.t)
B.fr=s([0,1,2,4],t.t)
B.fW=s([1,2,4,8],t.t)
B.cb=s([B.fv,B.fr,B.fW],t.S)
B.cc=s([280,256,256,256,40],t.t)
B.av=s([62,62,30,30,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,588,588,588,588,588,588,588,588,1680,1680,20499,22547,24595,26643,1776,1776,1808,1808,-24557,-22509,-20461,-18413,1904,1904,1936,1936,-16365,-14317,782,782,782,782,814,814,814,814,-12269,-10221,10257,10257,12305,12305,14353,14353,16403,18451,1712,1712,1744,1744,28691,30739,-32749,-30701,-28653,-26605,2061,2061,2061,2061,2061,2061,2061,2061,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,750,750,750,750,1616,1616,1648,1648,1424,1424,1456,1456,1488,1488,1520,1520,1840,1840,1872,1872,1968,1968,8209,8209,524,524,524,524,524,524,524,524,556,556,556,556,556,556,556,556,1552,1552,1584,1584,2000,2000,2032,2032,976,976,1008,1008,1040,1040,1072,1072,1296,1296,1328,1328,718,718,718,718,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,490,490,490,490,490,490,490,490,490,490,490,490,490,490,490,490,4113,4113,6161,6161,848,848,880,880,912,912,944,944,622,622,622,622,654,654,654,654,1104,1104,1136,1136,1168,1168,1200,1200,1232,1232,1264,1264,686,686,686,686,1360,1360,1392,1392,12,12,12,12,12,12,12,12,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390],t.t)
B.b6=s([4,5,6,7,8,9,10,10,11,12,13,14,15,16,17,17,18,19,20,20,21,21,22,22,23,23,24,25,25,26,27,28,29,30,31,32,33,34,35,36,37,37,38,39,40,41,42,43,44,45,46,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,76,77,78,79,80,81,82,83,84,85,86,87,88,89,91,93,95,96,98,100,101,102,104,106,108,110,112,114,116,118,122,124,126,128,130,132,134,136,138,140,143,145,148,151,154,157],t.t)
B.cd=s([24,7,23,25,40,6,39,41,22,26,38,42,56,5,55,57,21,27,54,58,37,43,72,4,71,73,20,28,53,59,70,74,36,44,88,69,75,52,60,3,87,89,19,29,86,90,35,45,68,76,85,91,51,61,104,2,103,105,18,30,102,106,34,46,84,92,67,77,101,107,50,62,120,1,119,121,83,93,17,31,100,108,66,78,118,122,33,47,117,123,49,63,99,109,82,94,0,116,124,65,79,16,32,98,110,48,115,125,81,95,64,114,126,97,111,80,113,127,96,112],t.t)
B.ce=s([1,1,1,1,1,1,2,1,0,1,1,2,1,2,1,1,1,2,1],t.t)
B.b7=s([4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,119,122,125,128,131,134,137,140,143,146,149,152,155,158,161,164,167,170,173,177,181,185,189,193,197,201,205,209,213,217,221,225,229,234,239,245,249,254,259,264,269,274,279,284],t.t)
B.b8=s([0,1,2,3,4,5,6,7,8,8,9,9,10,10,11,11,12,12,12,12,13,13,13,13,14,14,14,14,15,15,15,15,16,16,16,16,16,16,16,16,17,17,17,17,17,17,17,17,18,18,18,18,18,18,18,18,19,19,19,19,19,19,19,19,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,23,23,23,23,23,23,23,23,23,23,23,23,23,23,23,23,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,28],t.t)
B.cf=s([B.bx,B.aR,B.aS],A.O("m<e3>"))
B.fa=new A.be("VEC2",2,1,"vec2")
B.fb=new A.be("VEC3",3,2,"vec3")
B.f7=new A.be("MAT2",4,4,"mat2")
B.f8=new A.be("MAT3",9,5,"mat3")
B.f9=new A.be("MAT4",16,6,"mat4")
B.jq=s([B.bE,B.fa,B.fb,B.bF,B.f7,B.f8,B.f9],A.O("m<be>"))
B.aa=s([0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13],t.t)
B.jA=s([1,1,1,1,1,1,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,-1,-1,-1,-1,-1],t.t)
B.kN=s([0,0,0,0,0,0,0,0,1,1,2,2,1,1,2,2],t.t)
B.ml=s([1,1,1,1,1,1,1,1,0,0,0,0,2,2,2,2],t.t)
B.lk=s([1,1,1,1,0,0,0,0,0,0,0,0,2,2,2,2],t.t)
B.jM=s([1,1,1,1,2,2,2,2,0,0,0,0,0,0,0,0],t.t)
B.k_=s([1,1,2,0,1,1,2,0,1,1,2,0,1,1,2,0],t.t)
B.np=s([0,1,1,2,0,1,1,2,0,1,1,2,0,1,1,2],t.t)
B.nL=s([0,2,1,1,0,2,1,1,0,2,1,1,0,2,1,1],t.t)
B.n9=s([2,0,0,0,2,0,0,0,2,1,1,1,2,1,1,1],t.t)
B.kk=s([2,0,1,2,2,0,1,2,2,0,1,2,2,0,1,2],t.t)
B.ny=s([1,1,1,1,0,0,0,0,2,2,2,2,1,1,1,1],t.t)
B.lb=s([0,0,2,2,0,0,1,1,0,0,1,1,0,0,2,2],t.t)
B.jL=s([B.kN,B.ml,B.lk,B.jM,B.k_,B.np,B.nL,B.n9,B.kk,B.ny,B.lb],t.S)
B.cg=s([254,253,251,247,239,223,191,127],t.t)
B.aw=s([12,8,140,8,76,8,204,8,44,8,172,8,108,8,236,8,28,8,156,8,92,8,220,8,60,8,188,8,124,8,252,8,2,8,130,8,66,8,194,8,34,8,162,8,98,8,226,8,18,8,146,8,82,8,210,8,50,8,178,8,114,8,242,8,10,8,138,8,74,8,202,8,42,8,170,8,106,8,234,8,26,8,154,8,90,8,218,8,58,8,186,8,122,8,250,8,6,8,134,8,70,8,198,8,38,8,166,8,102,8,230,8,22,8,150,8,86,8,214,8,54,8,182,8,118,8,246,8,14,8,142,8,78,8,206,8,46,8,174,8,110,8,238,8,30,8,158,8,94,8,222,8,62,8,190,8,126,8,254,8,1,8,129,8,65,8,193,8,33,8,161,8,97,8,225,8,17,8,145,8,81,8,209,8,49,8,177,8,113,8,241,8,9,8,137,8,73,8,201,8,41,8,169,8,105,8,233,8,25,8,153,8,89,8,217,8,57,8,185,8,121,8,249,8,5,8,133,8,69,8,197,8,37,8,165,8,101,8,229,8,21,8,149,8,85,8,213,8,53,8,181,8,117,8,245,8,13,8,141,8,77,8,205,8,45,8,173,8,109,8,237,8,29,8,157,8,93,8,221,8,61,8,189,8,125,8,253,8,19,9,275,9,147,9,403,9,83,9,339,9,211,9,467,9,51,9,307,9,179,9,435,9,115,9,371,9,243,9,499,9,11,9,267,9,139,9,395,9,75,9,331,9,203,9,459,9,43,9,299,9,171,9,427,9,107,9,363,9,235,9,491,9,27,9,283,9,155,9,411,9,91,9,347,9,219,9,475,9,59,9,315,9,187,9,443,9,123,9,379,9,251,9,507,9,7,9,263,9,135,9,391,9,71,9,327,9,199,9,455,9,39,9,295,9,167,9,423,9,103,9,359,9,231,9,487,9,23,9,279,9,151,9,407,9,87,9,343,9,215,9,471,9,55,9,311,9,183,9,439,9,119,9,375,9,247,9,503,9,15,9,271,9,143,9,399,9,79,9,335,9,207,9,463,9,47,9,303,9,175,9,431,9,111,9,367,9,239,9,495,9,31,9,287,9,159,9,415,9,95,9,351,9,223,9,479,9,63,9,319,9,191,9,447,9,127,9,383,9,255,9,511,9,0,7,64,7,32,7,96,7,16,7,80,7,48,7,112,7,8,7,72,7,40,7,104,7,24,7,88,7,56,7,120,7,4,7,68,7,36,7,100,7,20,7,84,7,52,7,116,7,3,8,131,8,67,8,195,8,35,8,163,8,99,8,227,8],t.t)
B.b9=s([A.za(),A.z2(),A.zh(),A.zf(),A.zc(),A.zb(),A.zd()],t.R)
B.ch=s([0,5,16,5,8,5,24,5,4,5,20,5,12,5,28,5,2,5,18,5,10,5,26,5,6,5,22,5,14,5,30,5,1,5,17,5,9,5,25,5,5,5,21,5,13,5,29,5,3,5,19,5,11,5,27,5,7,5,23,5],t.t)
B.bi=new A.aq(0,"whiteIsZero")
B.oP=new A.aq(1,"blackIsZero")
B.oW=new A.aq(2,"rgb")
B.bk=new A.aq(3,"palette")
B.oX=new A.aq(4,"transparencyMask")
B.dc=new A.aq(5,"cmyk")
B.oY=new A.aq(6,"yCbCr")
B.oZ=new A.aq(7,"reserved7")
B.p_=new A.aq(8,"cieLab")
B.p0=new A.aq(9,"iccLab")
B.oQ=new A.aq(10,"ituLab")
B.oR=new A.aq(11,"logL")
B.oS=new A.aq(12,"logLuv")
B.oT=new A.aq(13,"colorFilterArray")
B.oU=new A.aq(14,"linearRaw")
B.oV=new A.aq(15,"depth")
B.bj=new A.aq(16,"unknown")
B.cj=s([B.bi,B.oP,B.oW,B.bk,B.oX,B.dc,B.oY,B.oZ,B.p_,B.p0,B.oQ,B.oR,B.oS,B.oT,B.oU,B.oV,B.bj],A.O("m<aq>"))
B.kt=s([0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1],t.t)
B.ko=s([0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1],t.t)
B.mQ=s([1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0],t.t)
B.mn=s([0,0,0,1,0,0,1,1,0,0,1,1,0,1,1,1],t.t)
B.jl=s([1,1,1,1,1,1,1,0,1,1,1,0,1,1,0,0],t.t)
B.n3=s([0,0,1,1,0,1,1,1,0,1,1,1,1,1,1,1],t.t)
B.lu=s([1,1,1,0,1,1,0,0,1,0,0,0,0,0,0,0],t.t)
B.nu=s([1,1,1,1,1,1,1,0,1,1,0,0,1,0,0,0],t.t)
B.kf=s([0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,1],t.t)
B.m_=s([1,1,0,0,1,0,0,0,0,0,0,0,0,0,0,0],t.t)
B.kO=s([0,0,0,0,0,0,0,1,0,1,1,1,1,1,1,1],t.t)
B.nY=s([1,1,1,1,1,1,1,1,1,1,1,0,1,0,0,0],t.t)
B.ma=s([1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0],t.t)
B.nZ=s([1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0],t.t)
B.nO=s([0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1],t.t)
B.nx=s([1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,0],t.t)
B.lK=s([1,0,0,0,1,1,1,0,1,1,1,1,1,1,1,1],t.t)
B.m9=s([1,1,1,1,1,1,1,1,0,1,1,1,0,0,0,1],t.t)
B.i0=s([0,1,1,1,0,0,1,1,0,0,0,1,0,0,0,0],t.t)
B.iT=s([0,0,1,1,0,0,0,1,0,0,0,0,0,0,0,0],t.t)
B.kw=s([0,0,0,0,1,0,0,0,1,1,0,0,1,1,1,0],t.t)
B.nR=s([1,1,1,1,1,1,1,1,0,1,1,1,0,0,1,1],t.t)
B.nn=s([1,0,0,0,1,1,0,0,1,1,0,0,1,1,1,0],t.t)
B.hi=s([0,0,1,1,0,0,0,1,0,0,0,1,0,0,0,0],t.t)
B.hL=s([1,1,1,1,0,1,1,1,0,1,1,1,0,0,1,1],t.t)
B.m4=s([0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0],t.t)
B.nQ=s([1,1,1,1,0,0,0,0,0,0,0,0,1,1,1,1],t.t)
B.jz=s([1,0,1,0,1,0,1,0,1,0,1,0,1,0,1,0],t.t)
B.jg=s([1,1,1,1,0,0,0,0,1,1,1,1,0,0,0,0],t.t)
B.mh=s([1,0,0,1,0,0,1,1,0,1,1,0,1,1,0,0],t.t)
B.k2=s([B.kt,B.ko,B.mQ,B.mn,B.jl,B.n3,B.lu,B.nu,B.kf,B.m_,B.kO,B.nY,B.ma,B.nZ,B.nO,B.nx,B.lK,B.m9,B.i0,B.iT,B.kw,B.nR,B.nn,B.hi,B.hL,B.m4,B.nQ,B.jz,B.jg,B.mh],t.S)
B.k5=s([B.bG,B.bH,B.bI,B.aW,B.an,B.bJ],A.O("m<bq>"))
B.aZ=s([0,4],t.t)
B.W=s([0,2],t.t)
B.a9=s([2,0],t.t)
B.b_=s([0,7],t.t)
B.as=s([8,0],t.t)
B.V=s([0,1],t.t)
B.aY=s([0,3],t.t)
B.fz=s([0,8],t.t)
B.bW=s([12,0],t.t)
B.iz=s([9,0],t.t)
B.ar=s([4,0],t.t)
B.ka=s([B.aZ,B.W,B.a9,B.b_,B.as,B.V,B.aY,B.V,B.a9,B.V,B.fz,B.a9,B.V,B.b_,B.bW,B.a9,B.iz,B.W,B.ar],t.S)
B.cW=new A.ha(0,"source")
B.cX=new A.ha(1,"over")
B.cl=s([B.cW,B.cX],A.O("m<ha>"))
B.cm=s([35,37,39,41,43,47,51,59,67,83,99,131,259,515,1027,2051,4099,8195,16387,32771,65539],t.t)
B.oH=new A.dH(0,"invalid")
B.da=new A.dH(1,"uint")
B.h=new A.dH(2,"int")
B.af=new A.dH(3,"float")
B.cn=s([B.oH,B.da,B.h,B.af],A.O("m<dH>"))
B.co=s([16,18,20,22,24,28,32,40,48,64,128,256,512,1024,2048,4096,8192,16384,32768,65536],t.t)
B.cp=s([17,18,0,1,2,3,4,5,16,6,7,8,9,10,11,12,13,14,15],t.t)
B.ax=s([-0.0,1,-1,2,-2,3,4,6,-3,5,-4,-5,-6,7,-7,8,-8,-9],t.t)
B.cq=s([B.e,B.bL,B.k,B.j,B.q,B.w,B.bQ,B.U,B.bR,B.bS,B.bM,B.bN,B.bO,B.bP],A.O("m<aF>"))
B.fA=s([0,8,10],t.t)
B.ir=s([8,0,12],t.t)
B.hB=s([4,0,12],t.t)
B.is=s([8,0,4],t.t)
B.hl=s([3,0,2],t.t)
B.fs=s([0,1,3],t.t)
B.fu=s([0,2,1],t.t)
B.fY=s([1,9,0],t.t)
B.fV=s([1,2,0],t.t)
B.hD=s([4,0,8],t.t)
B.fy=s([0,6,2],t.t)
B.ku=s([B.fA,B.ir,B.hB,B.is,B.hl,B.fs,B.fu,B.fY,B.fV,B.hD,B.fy],t.S)
B.kB=s([0,1,4,8,5,2,3,6,9,12,13,10,7,11,14,15],t.t)
B.dJ=new A.bD(1,"rle")
B.dK=new A.bD(2,"zips")
B.dL=new A.bD(3,"zip")
B.dM=new A.bD(4,"piz")
B.dN=new A.bD(5,"pxr24")
B.dO=new A.bD(6,"b44")
B.dP=new A.bD(7,"b44a")
B.cr=s([B.by,B.dJ,B.dK,B.dL,B.dM,B.dN,B.dO,B.dP],A.O("m<bD>"))
B.lz=s([231,120,48,89,115,113,120,152,112],t.t)
B.h0=s([152,179,64,126,170,118,46,70,95],t.t)
B.kA=s([175,69,143,80,85,82,72,155,103],t.t)
B.hx=s([56,58,10,171,218,189,17,13,152],t.t)
B.l_=s([114,26,17,163,44,195,21,10,173],t.t)
B.ld=s([121,24,80,195,26,62,44,64,85],t.t)
B.kW=s([144,71,10,38,171,213,144,34,26],t.t)
B.mU=s([170,46,55,19,136,160,33,206,71],t.t)
B.jc=s([63,20,8,114,114,208,12,9,226],t.t)
B.jY=s([81,40,11,96,182,84,29,16,36],t.t)
B.fF=s([B.lz,B.h0,B.kA,B.hx,B.l_,B.ld,B.kW,B.mU,B.jc,B.jY],t.S)
B.iH=s([134,183,89,137,98,101,106,165,148],t.t)
B.mt=s([72,187,100,130,157,111,32,75,80],t.t)
B.ll=s([66,102,167,99,74,62,40,234,128],t.t)
B.hd=s([41,53,9,178,241,141,26,8,107],t.t)
B.jU=s([74,43,26,146,73,166,49,23,157],t.t)
B.jn=s([65,38,105,160,51,52,31,115,128],t.t)
B.jr=s([104,79,12,27,217,255,87,17,7],t.t)
B.ky=s([87,68,71,44,114,51,15,186,23],t.t)
B.mj=s([47,41,14,110,182,183,21,17,194],t.t)
B.lM=s([66,45,25,102,197,189,23,18,22],t.t)
B.nb=s([B.iH,B.mt,B.ll,B.hd,B.jU,B.jn,B.jr,B.ky,B.mj,B.lM],t.S)
B.ly=s([88,88,147,150,42,46,45,196,205],t.t)
B.l1=s([43,97,183,117,85,38,35,179,61],t.t)
B.jx=s([39,53,200,87,26,21,43,232,171],t.t)
B.kq=s([56,34,51,104,114,102,29,93,77],t.t)
B.kS=s([39,28,85,171,58,165,90,98,64],t.t)
B.jh=s([34,22,116,206,23,34,43,166,73],t.t)
B.fG=s([107,54,32,26,51,1,81,43,31],t.t)
B.mY=s([68,25,106,22,64,171,36,225,114],t.t)
B.iG=s([34,19,21,102,132,188,16,76,124],t.t)
B.nm=s([62,18,78,95,85,57,50,48,51],t.t)
B.iW=s([B.ly,B.l1,B.jx,B.kq,B.kS,B.jh,B.fG,B.mY,B.iG,B.nm],t.S)
B.kP=s([193,101,35,159,215,111,89,46,111],t.t)
B.ib=s([60,148,31,172,219,228,21,18,111],t.t)
B.hH=s([112,113,77,85,179,255,38,120,114],t.t)
B.nh=s([40,42,1,196,245,209,10,25,109],t.t)
B.kd=s([88,43,29,140,166,213,37,43,154],t.t)
B.jj=s([61,63,30,155,67,45,68,1,209],t.t)
B.jF=s([100,80,8,43,154,1,51,26,71],t.t)
B.hh=s([142,78,78,16,255,128,34,197,171],t.t)
B.kI=s([41,40,5,102,211,183,4,1,221],t.t)
B.j2=s([51,50,17,168,209,192,23,25,82],t.t)
B.iV=s([B.kP,B.ib,B.hH,B.nh,B.kd,B.jj,B.jF,B.hh,B.kI,B.j2],t.S)
B.ju=s([138,31,36,171,27,166,38,44,229],t.t)
B.iR=s([67,87,58,169,82,115,26,59,179],t.t)
B.m2=s([63,59,90,180,59,166,93,73,154],t.t)
B.n7=s([40,40,21,116,143,209,34,39,175],t.t)
B.hr=s([47,15,16,183,34,223,49,45,183],t.t)
B.ij=s([46,17,33,183,6,98,15,32,183],t.t)
B.o3=s([57,46,22,24,128,1,54,17,37],t.t)
B.jI=s([65,32,73,115,28,128,23,128,205],t.t)
B.lj=s([40,3,9,115,51,192,18,6,223],t.t)
B.jR=s([87,37,9,115,59,77,64,21,47],t.t)
B.kH=s([B.ju,B.iR,B.m2,B.n7,B.hr,B.ij,B.o3,B.jI,B.lj,B.jR],t.S)
B.nJ=s([104,55,44,218,9,54,53,130,226],t.t)
B.hW=s([64,90,70,205,40,41,23,26,57],t.t)
B.m1=s([54,57,112,184,5,41,38,166,213],t.t)
B.ji=s([30,34,26,133,152,116,10,32,134],t.t)
B.lF=s([39,19,53,221,26,114,32,73,255],t.t)
B.j0=s([31,9,65,234,2,15,1,118,73],t.t)
B.kG=s([75,32,12,51,192,255,160,43,51],t.t)
B.jm=s([88,31,35,67,102,85,55,186,85],t.t)
B.k4=s([56,21,23,111,59,205,45,37,192],t.t)
B.k6=s([55,38,70,124,73,102,1,34,98],t.t)
B.nP=s([B.nJ,B.hW,B.m1,B.ji,B.lF,B.j0,B.kG,B.jm,B.k4,B.k6],t.S)
B.k3=s([125,98,42,88,104,85,117,175,82],t.t)
B.jp=s([95,84,53,89,128,100,113,101,45],t.t)
B.l6=s([75,79,123,47,51,128,81,171,1],t.t)
B.hR=s([57,17,5,71,102,57,53,41,49],t.t)
B.lW=s([38,33,13,121,57,73,26,1,85],t.t)
B.nC=s([41,10,67,138,77,110,90,47,114],t.t)
B.kE=s([115,21,2,10,102,255,166,23,6],t.t)
B.iJ=s([101,29,16,10,85,128,101,196,26],t.t)
B.jD=s([57,18,10,102,102,213,34,20,43],t.t)
B.kc=s([117,20,15,36,163,128,68,1,26],t.t)
B.kx=s([B.k3,B.jp,B.l6,B.hR,B.lW,B.nC,B.kE,B.iJ,B.jD,B.kc],t.S)
B.jP=s([102,61,71,37,34,53,31,243,192],t.t)
B.nz=s([69,60,71,38,73,119,28,222,37],t.t)
B.jS=s([68,45,128,34,1,47,11,245,171],t.t)
B.fL=s([62,17,19,70,146,85,55,62,70],t.t)
B.o_=s([37,43,37,154,100,163,85,160,1],t.t)
B.ns=s([63,9,92,136,28,64,32,201,85],t.t)
B.mx=s([75,15,9,9,64,255,184,119,16],t.t)
B.iP=s([86,6,28,5,64,255,25,248,1],t.t)
B.lJ=s([56,8,17,132,137,255,55,116,128],t.t)
B.hN=s([58,15,20,82,135,57,26,121,40],t.t)
B.kV=s([B.jP,B.nz,B.jS,B.fL,B.o_,B.ns,B.mx,B.iP,B.lJ,B.hN],t.S)
B.la=s([164,50,31,137,154,133,25,35,218],t.t)
B.iN=s([51,103,44,131,131,123,31,6,158],t.t)
B.nq=s([86,40,64,135,148,224,45,183,128],t.t)
B.kz=s([22,26,17,131,240,154,14,1,209],t.t)
B.ig=s([45,16,21,91,64,222,7,1,197],t.t)
B.n8=s([56,21,39,155,60,138,23,102,213],t.t)
B.nN=s([83,12,13,54,192,255,68,47,28],t.t)
B.lm=s([85,26,85,85,128,128,32,146,171],t.t)
B.ks=s([18,11,7,63,144,171,4,4,246],t.t)
B.iX=s([35,27,10,146,174,171,12,26,128],t.t)
B.kj=s([B.la,B.iN,B.nq,B.kz,B.ig,B.n8,B.nN,B.lm,B.ks,B.iX],t.S)
B.me=s([190,80,35,99,180,80,126,54,45],t.t)
B.mT=s([85,126,47,87,176,51,41,20,32],t.t)
B.lY=s([101,75,128,139,118,146,116,128,85],t.t)
B.ms=s([56,41,15,176,236,85,37,9,62],t.t)
B.hO=s([71,30,17,119,118,255,17,18,138],t.t)
B.kU=s([101,38,60,138,55,70,43,26,142],t.t)
B.kn=s([146,36,19,30,171,255,97,27,20],t.t)
B.lx=s([138,45,61,62,219,1,81,188,64],t.t)
B.ni=s([32,41,20,117,151,142,20,21,163],t.t)
B.mV=s([112,19,12,61,195,128,48,4,24],t.t)
B.m6=s([B.me,B.mT,B.lY,B.ms,B.hO,B.kU,B.kn,B.lx,B.ni,B.mV],t.S)
B.cs=s([B.fF,B.nb,B.iW,B.iV,B.kH,B.nP,B.kx,B.kV,B.kj,B.m6],t.o)
B.aH=new A.aZ(0,"none")
B.L=new A.aZ(1,"palette")
B.d9=new A.aZ(2,"rgb")
B.oB=new A.aZ(3,"gray")
B.oC=new A.aZ(4,"reserved4")
B.oD=new A.aZ(5,"reserved5")
B.oE=new A.aZ(6,"reserved6")
B.oF=new A.aZ(7,"reserved7")
B.oG=new A.aZ(8,"reserved8")
B.M=new A.aZ(9,"paletteRle")
B.d8=new A.aZ(10,"rgbRle")
B.oA=new A.aZ(11,"grayRle")
B.ct=s([B.aH,B.L,B.d9,B.oB,B.oC,B.oD,B.oE,B.oF,B.oG,B.M,B.d8,B.oA],A.O("m<aZ>"))
B.l4=s([0,1,1,1,0],t.t)
B.cu=s([A.yV(),A.z1(),A.z3(),A.yX(),A.z_(),A.z5(),A.yZ(),A.z4(),A.yW(),A.yY()],t.R)
B.l7=s([1,1,1,1,2,2,3,3,4,4,5,7,8,9,10,11,12,13,14,15,16],t.t)
B.b4=s([8,0,8,0],t.t)
B.hV=s([5,3,5,3],t.t)
B.hp=s([3,5,3,5],t.t)
B.bV=s([0,8,0,8],t.t)
B.c1=s([4,4,4,4],t.t)
B.hG=s([4,4,0,0],t.t)
B.cv=s([B.b4,B.hV,B.hp,B.bV,B.b4,B.c1,B.hG,B.bV],t.S)
B.ls=s([0,1,3,5,7],t.t)
B.ay=s([80,88,23,71,30,30,62,62,4,4,4,4,4,4,4,4,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41],t.t)
B.Y=s([0,1,4,5,16,17,20,21,64,65,68,69,80,81,84,85,256,257,260,261,272,273,276,277,320,321,324,325,336,337,340,341,1024,1025,1028,1029,1040,1041,1044,1045,1088,1089,1092,1093,1104,1105,1108,1109,1280,1281,1284,1285,1296,1297,1300,1301,1344,1345,1348,1349,1360,1361,1364,1365,4096,4097,4100,4101,4112,4113,4116,4117,4160,4161,4164,4165,4176,4177,4180,4181,4352,4353,4356,4357,4368,4369,4372,4373,4416,4417,4420,4421,4432,4433,4436,4437,5120,5121,5124,5125,5136,5137,5140,5141,5184,5185,5188,5189,5200,5201,5204,5205,5376,5377,5380,5381,5392,5393,5396,5397,5440,5441,5444,5445,5456,5457,5460,5461,16384,16385,16388,16389,16400,16401,16404,16405,16448,16449,16452,16453,16464,16465,16468,16469,16640,16641,16644,16645,16656,16657,16660,16661,16704,16705,16708,16709,16720,16721,16724,16725,17408,17409,17412,17413,17424,17425,17428,17429,17472,17473,17476,17477,17488,17489,17492,17493,17664,17665,17668,17669,17680,17681,17684,17685,17728,17729,17732,17733,17744,17745,17748,17749,20480,20481,20484,20485,20496,20497,20500,20501,20544,20545,20548,20549,20560,20561,20564,20565,20736,20737,20740,20741,20752,20753,20756,20757,20800,20801,20804,20805,20816,20817,20820,20821,21504,21505,21508,21509,21520,21521,21524,21525,21568,21569,21572,21573,21584,21585,21588,21589,21760,21761,21764,21765,21776,21777,21780,21781,21824,21825,21828,21829,21840,21841,21844,21845],t.t)
B.cw=s([127,127,191,127,159,191,223,127,143,159,175,191,207,223,239,127,135,143,151,159,167,175,183,191,199,207,215,223,231,239,247,127,131,135,139,143,147,151,155,159,163,167,171,175,179,183,187,191,195,199,203,207,211,215,219,223,227,231,235,239,243,247,251,127,129,131,133,135,137,139,141,143,145,147,149,151,153,155,157,159,161,163,165,167,169,171,173,175,177,179,181,183,185,187,189,191,193,195,197,199,201,203,205,207,209,211,213,215,217,219,221,223,225,227,229,231,233,235,237,239,241,243,245,247,249,251,253,127],t.t)
B.az=s([7,6,6,5,5,5,5,4,4,4,4,4,4,4,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0],t.t)
B.cx=s([4,2,3,2,2,3,2,2,0,2,4,2,3,1,2,4,2,2,5],t.t)
B.J=s([28679,28679,31752,-32759,-31735,-30711,-29687,-28663,29703,29703,30727,30727,-27639,-26615,-25591,-24567],t.t)
B.aA=s([6430,6400,6400,6400,3225,3225,3225,3225,944,944,944,944,976,976,976,976,1456,1456,1456,1456,1488,1488,1488,1488,718,718,718,718,718,718,718,718,750,750,750,750,750,750,750,750,1520,1520,1520,1520,1552,1552,1552,1552,428,428,428,428,428,428,428,428,428,428,428,428,428,428,428,428,654,654,654,654,654,654,654,654,1072,1072,1072,1072,1104,1104,1104,1104,1136,1136,1136,1136,1168,1168,1168,1168,1200,1200,1200,1200,1232,1232,1232,1232,622,622,622,622,622,622,622,622,1008,1008,1008,1008,1040,1040,1040,1040,44,44,44,44,44,44,44,44,44,44,44,44,44,44,44,44,396,396,396,396,396,396,396,396,396,396,396,396,396,396,396,396,1712,1712,1712,1712,1744,1744,1744,1744,846,846,846,846,846,846,846,846,1264,1264,1264,1264,1296,1296,1296,1296,1328,1328,1328,1328,1360,1360,1360,1360,1392,1392,1392,1392,1424,1424,1424,1424,686,686,686,686,686,686,686,686,910,910,910,910,910,910,910,910,1968,1968,1968,1968,2000,2000,2000,2000,2032,2032,2032,2032,16,16,16,16,10257,10257,10257,10257,12305,12305,12305,12305,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,878,878,878,878,878,878,878,878,1904,1904,1904,1904,1936,1936,1936,1936,-18413,-18413,-16365,-16365,-14317,-14317,-10221,-10221,590,590,590,590,590,590,590,590,782,782,782,782,782,782,782,782,1584,1584,1584,1584,1616,1616,1616,1616,1648,1648,1648,1648,1680,1680,1680,1680,814,814,814,814,814,814,814,814,1776,1776,1776,1776,1808,1808,1808,1808,1840,1840,1840,1840,1872,1872,1872,1872,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,14353,14353,14353,14353,16401,16401,16401,16401,22547,22547,24595,24595,20497,20497,20497,20497,18449,18449,18449,18449,26643,26643,28691,28691,30739,30739,-32749,-32749,-30701,-30701,-28653,-28653,-26605,-26605,-24557,-24557,-22509,-22509,-20461,-20461,8207,8207,8207,8207,8207,8207,8207,8207,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,524,524,524,524,524,524,524,524,524,524,524,524,524,524,524,524,556,556,556,556,556,556,556,556,556,556,556,556,556,556,556,556,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,460,460,460,460,460,460,460,460,460,460,460,460,460,460,460,460,492,492,492,492,492,492,492,492,492,492,492,492,492,492,492,492,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232],t.t)
B.lP=s([11,0,10,3,11,15,12,7,11,18,10,5,11,14,12,9,11,0,10,4,11,16,12,8,11,18,10,6,11,2,12,13,11,0,10,3,11,17,12,7,11,18,10,5,11,14,12,9,11,0,10,4,11,1,12,8,11,18,10,6,11,2,12,13,11,0,10,3,11,19,12,7,11,18,10,5,11,14,12,9,11,0,10,4,11,16,12,8,11,18,10,6,11,2,12,13,11,0,10,3,11,17,12,7,11,18,10,5,11,14,12,9,11,0,10,4,11,1,12,8,11,18,10,6,11,2,12,13],t.t)
B.py=s([],A.O("m<c2>"))
B.pz=s([],A.O("m<cZ>"))
B.pA=s([],A.O("m<d_>"))
B.pn=s([],t.g7)
B.po=s([],A.O("m<d0>"))
B.lS=s([],A.O("m<d1>"))
B.pp=s([],t.dA)
B.pq=s([],A.O("m<d2>"))
B.pr=s([],A.O("m<d3>"))
B.ps=s([],A.O("m<d4>"))
B.pt=s([],A.O("m<d5>"))
B.pu=s([],A.O("m<d6>"))
B.pv=s([],A.O("m<d7>"))
B.pw=s([],A.O("m<d8>"))
B.px=s([],A.O("m<d9>"))
B.lR=s([],t.A)
B.cy=s([],t.s)
B.lT=s([],t.n)
B.lU=s([],A.O("m<0&>"))
B.x=s([],t.C)
B.lQ=s([],t.aa)
B.cz=s([17,18,19,20,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15,16],t.t)
B.mc=s([0,1,2,3,6,4,5,6,6,6,6,6,6,6,6,7,0],t.t)
B.of=new A.cA(0,"none")
B.og=new A.cA(1,"sub")
B.oh=new A.cA(2,"up")
B.oi=new A.cA(3,"average")
B.oj=new A.cA(4,"paeth")
B.aC=s([B.of,B.og,B.oh,B.oi,B.oj],A.O("m<cA>"))
B.mK=s([-8,-2,2,8],t.t)
B.mE=s([-17,-5,5,17],t.t)
B.mG=s([-29,-9,9,29],t.t)
B.mH=s([-42,-13,13,42],t.t)
B.mI=s([-60,-18,18,60],t.t)
B.mJ=s([-80,-24,24,80],t.t)
B.mD=s([-106,-33,33,106],t.t)
B.mF=s([-183,-47,47,183],t.t)
B.cA=s([B.mK,B.mE,B.mG,B.mH,B.mI,B.mJ,B.mD,B.mF],t.S)
B.G=s([0,1996959894,3993919788,2567524794,124634137,1886057615,3915621685,2657392035,249268274,2044508324,3772115230,2547177864,162941995,2125561021,3887607047,2428444049,498536548,1789927666,4089016648,2227061214,450548861,1843258603,4107580753,2211677639,325883990,1684777152,4251122042,2321926636,335633487,1661365465,4195302755,2366115317,997073096,1281953886,3579855332,2724688242,1006888145,1258607687,3524101629,2768942443,901097722,1119000684,3686517206,2898065728,853044451,1172266101,3705015759,2882616665,651767980,1373503546,3369554304,3218104598,565507253,1454621731,3485111705,3099436303,671266974,1594198024,3322730930,2970347812,795835527,1483230225,3244367275,3060149565,1994146192,31158534,2563907772,4023717930,1907459465,112637215,2680153253,3904427059,2013776290,251722036,2517215374,3775830040,2137656763,141376813,2439277719,3865271297,1802195444,476864866,2238001368,4066508878,1812370925,453092731,2181625025,4111451223,1706088902,314042704,2344532202,4240017532,1658658271,366619977,2362670323,4224994405,1303535960,984961486,2747007092,3569037538,1256170817,1037604311,2765210733,3554079995,1131014506,879679996,2909243462,3663771856,1141124467,855842277,2852801631,3708648649,1342533948,654459306,3188396048,3373015174,1466479909,544179635,3110523913,3462522015,1591671054,702138776,2966460450,3352799412,1504918807,783551873,3082640443,3233442989,3988292384,2596254646,62317068,1957810842,3939845945,2647816111,81470997,1943803523,3814918930,2489596804,225274430,2053790376,3826175755,2466906013,167816743,2097651377,4027552580,2265490386,503444072,1762050814,4150417245,2154129355,426522225,1852507879,4275313526,2312317920,282753626,1742555852,4189708143,2394877945,397917763,1622183637,3604390888,2714866558,953729732,1340076626,3518719985,2797360999,1068828381,1219638859,3624741850,2936675148,906185462,1090812512,3747672003,2825379669,829329135,1181335161,3412177804,3160834842,628085408,1382605366,3423369109,3138078467,570562233,1426400815,3317316542,2998733608,733239954,1555261956,3268935591,3050360625,752459403,1541320221,2607071920,3965973030,1969922972,40735498,2617837225,3943577151,1913087877,83908371,2512341634,3803740692,2075208622,213261112,2463272603,3855990285,2094854071,198958881,2262029012,4057260610,1759359992,534414190,2176718541,4139329115,1873836001,414664567,2282248934,4279200368,1711684554,285281116,2405801727,4167216745,1634467795,376229701,2685067896,3608007406,1308918612,956543938,2808555105,3495958263,1231636301,1047427035,2932959818,3654703836,1088359270,936918e3,2847714899,3736837829,1202900863,817233897,3183342108,3401237130,1404277552,615818150,3134207493,3453421203,1423857449,601450431,3009837614,3294710456,1567103746,711928724,3020668471,3272380065,1510334235,755167117],t.t)
B.D=s([0,1,3,7,15,31,63,127,255],t.t)
B.aD=s([16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],t.t)
B.my=s([4,3,2,2,2,2,2,2,2,2,2,2,2,1,1,1,2,2,2,2,2,2,2,2,2,3,2,1,1,1,1,1,-1,-1,-1,-1],t.t)
B.cB=s([19,20,8,7,12,20,18,12,0,8,13,13,19,20,20,20,20,20,11],t.t)
B.z=s([255,255,255,255,255,255,255,255,255,255,255],t.t)
B.a0=s([B.z,B.z,B.z],t.S)
B.kp=s([176,246,255,255,255,255,255,255,255,255,255],t.t)
B.nF=s([223,241,252,255,255,255,255,255,255,255,255],t.t)
B.iB=s([249,253,253,255,255,255,255,255,255,255,255],t.t)
B.kF=s([B.kp,B.nF,B.iB],t.S)
B.k0=s([255,244,252,255,255,255,255,255,255,255,255],t.t)
B.jK=s([234,254,254,255,255,255,255,255,255,255,255],t.t)
B.cG=s([253,255,255,255,255,255,255,255,255,255,255],t.t)
B.iM=s([B.k0,B.jK,B.cG],t.S)
B.no=s([255,246,254,255,255,255,255,255,255,255,255],t.t)
B.lG=s([239,253,254,255,255,255,255,255,255,255,255],t.t)
B.cC=s([254,255,254,255,255,255,255,255,255,255,255],t.t)
B.mu=s([B.no,B.lG,B.cC],t.S)
B.ci=s([255,248,254,255,255,255,255,255,255,255,255],t.t)
B.j8=s([251,255,254,255,255,255,255,255,255,255,255],t.t)
B.lc=s([B.ci,B.j8,B.z],t.S)
B.b3=s([255,253,254,255,255,255,255,255,255,255,255],t.t)
B.l9=s([251,254,254,255,255,255,255,255,255,255,255],t.t)
B.jf=s([B.b3,B.l9,B.cC],t.S)
B.hv=s([255,254,253,255,254,255,255,255,255,255,255],t.t)
B.jW=s([250,255,254,255,254,255,255,255,255,255,255],t.t)
B.aB=s([254,255,255,255,255,255,255,255,255,255,255],t.t)
B.ke=s([B.hv,B.jW,B.aB],t.S)
B.jC=s([B.a0,B.kF,B.iM,B.mu,B.lc,B.jf,B.ke,B.a0],t.o)
B.fZ=s([217,255,255,255,255,255,255,255,255,255,255],t.t)
B.kl=s([225,252,241,253,255,255,254,255,255,255,255],t.t)
B.m0=s([234,250,241,250,253,255,253,254,255,255,255],t.t)
B.mW=s([B.fZ,B.kl,B.m0],t.S)
B.bb=s([255,254,255,255,255,255,255,255,255,255,255],t.t)
B.iD=s([223,254,254,255,255,255,255,255,255,255,255],t.t)
B.ih=s([238,253,254,254,255,255,255,255,255,255,255],t.t)
B.lD=s([B.bb,B.iD,B.ih],t.S)
B.jQ=s([249,254,255,255,255,255,255,255,255,255,255],t.t)
B.nk=s([B.ci,B.jQ,B.z],t.S)
B.mZ=s([255,253,255,255,255,255,255,255,255,255,255],t.t)
B.l8=s([247,254,255,255,255,255,255,255,255,255,255],t.t)
B.kY=s([B.mZ,B.l8,B.z],t.S)
B.i9=s([252,255,255,255,255,255,255,255,255,255,255],t.t)
B.hf=s([B.b3,B.i9,B.z],t.S)
B.cJ=s([255,254,254,255,255,255,255,255,255,255,255],t.t)
B.ie=s([B.cJ,B.cG,B.z],t.S)
B.lB=s([255,254,253,255,255,255,255,255,255,255,255],t.t)
B.ck=s([250,255,255,255,255,255,255,255,255,255,255],t.t)
B.i8=s([B.lB,B.ck,B.aB],t.S)
B.hy=s([B.mW,B.lD,B.nk,B.kY,B.hf,B.ie,B.i8,B.a0],t.o)
B.m8=s([186,251,250,255,255,255,255,255,255,255,255],t.t)
B.j4=s([234,251,244,254,255,255,255,255,255,255,255],t.t)
B.mv=s([251,251,243,253,254,255,254,255,255,255,255],t.t)
B.jd=s([B.m8,B.j4,B.mv],t.S)
B.ja=s([236,253,254,255,255,255,255,255,255,255,255],t.t)
B.lA=s([251,253,253,254,254,255,255,255,255,255,255],t.t)
B.k7=s([B.b3,B.ja,B.lA],t.S)
B.md=s([254,254,254,255,255,255,255,255,255,255,255],t.t)
B.j5=s([B.cJ,B.md,B.z],t.S)
B.mB=s([254,254,255,255,255,255,255,255,255,255,255],t.t)
B.j9=s([B.bb,B.mB,B.aB],t.S)
B.cK=s([B.z,B.aB,B.z],t.S)
B.hw=s([B.jd,B.k7,B.j5,B.j9,B.cK,B.a0,B.a0,B.a0],t.o)
B.jV=s([248,255,255,255,255,255,255,255,255,255,255],t.t)
B.jo=s([250,254,252,254,255,255,255,255,255,255,255],t.t)
B.j1=s([248,254,249,253,255,255,255,255,255,255,255],t.t)
B.k9=s([B.jV,B.jo,B.j1],t.S)
B.ht=s([255,253,253,255,255,255,255,255,255,255,255],t.t)
B.n4=s([246,253,253,255,255,255,255,255,255,255,255],t.t)
B.je=s([252,254,251,254,254,255,255,255,255,255,255],t.t)
B.n2=s([B.ht,B.n4,B.je],t.S)
B.nX=s([255,254,252,255,255,255,255,255,255,255,255],t.t)
B.j_=s([248,254,253,255,255,255,255,255,255,255,255],t.t)
B.i7=s([253,255,254,254,255,255,255,255,255,255,255],t.t)
B.li=s([B.nX,B.j_,B.i7],t.S)
B.nM=s([255,251,254,255,255,255,255,255,255,255,255],t.t)
B.kQ=s([245,251,254,255,255,255,255,255,255,255,255],t.t)
B.kT=s([253,253,254,255,255,255,255,255,255,255,255],t.t)
B.iw=s([B.nM,B.kQ,B.kT],t.S)
B.iy=s([255,251,253,255,255,255,255,255,255,255,255],t.t)
B.k1=s([252,253,254,255,255,255,255,255,255,255,255],t.t)
B.mm=s([B.iy,B.k1,B.bb],t.S)
B.i1=s([255,252,255,255,255,255,255,255,255,255,255],t.t)
B.nI=s([249,255,254,255,255,255,255,255,255,255,255],t.t)
B.js=s([255,255,254,255,255,255,255,255,255,255,255],t.t)
B.fK=s([B.i1,B.nI,B.js],t.S)
B.o0=s([255,255,253,255,255,255,255,255,255,255,255],t.t)
B.j7=s([B.o0,B.ck,B.z],t.S)
B.i6=s([B.k9,B.n2,B.li,B.iw,B.mm,B.fK,B.j7,B.cK],t.o)
B.mP=s([B.jC,B.hy,B.hw,B.i6],t.hc)
B.mR=s([1,4,3,2,2,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,-1,-1,-1,-1,-1,-1,-1],t.t)
B.di=new A.aE(1,"rle8")
B.dn=new A.aE(2,"rle4")
B.dp=new A.aE(4,"jpeg")
B.dq=new A.aE(5,"png")
B.dr=new A.aE(7,"reserved7")
B.ds=new A.aE(8,"reserved8")
B.dt=new A.aE(9,"reserved9")
B.dj=new A.aE(10,"reserved10")
B.dk=new A.aE(11,"cmyk")
B.dl=new A.aE(12,"cmykRle8")
B.dm=new A.aE(13,"cmykRle4")
B.aE=s([B.bp,B.di,B.dn,B.aM,B.dp,B.dq,B.aN,B.dr,B.ds,B.dt,B.dj,B.dk,B.dl,B.dm],A.O("m<aE>"))
B.mX=s([15,15,15,15,15,15,15,15,0,23,17,17,17,23,23,23,23,23,15],t.t)
B.a8=s([1,0],t.t)
B.c4=s([7,0],t.t)
B.c0=s([3,0],t.t)
B.fp=s([0,11],t.t)
B.fH=s([11,0],t.t)
B.n0=s([B.W,B.aY,B.a8,B.aY,B.c4,B.W,B.c0,B.c4,B.fp,B.a9,B.b_,B.fH,B.c0,B.as,B.aZ,B.bW,B.a8,B.as,B.V,B.W,B.aZ,B.as,B.a8,B.W,B.ar,B.V,B.ar,B.a8,B.ar,B.a8],t.S)
B.Z=s([0,128,192,224,240,248,252,254,255],t.t)
B.cD=s([137,80,78,71,13,10,26,10],t.t)
B.ab=s([0,1,3,7,15,31,63,127,255,511,1023,2047,4095,8191,16383,32767,65535,131071,262143,524287,1048575,2097151,4194303,8388607,16777215,33554431,67108863,134217727,268435455,536870911,1073741823,2147483647,4294967295],t.t)
B.cE=s([3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],t.t)
B.cF=s([1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],t.t)
B.dd=new A.dI(0,"predictor")
B.pg=new A.dI(1,"crossColor")
B.ph=new A.dI(2,"subtractGreen")
B.de=new A.dI(3,"colorIndexing")
B.cH=s([B.dd,B.pg,B.ph,B.de],A.O("m<dI>"))
B.A=s([0,17,34,51,68,85,102,119,136,153,170,187,204,221,238,255],t.t)
B.nj=s([4,6,5,5,5,5,5,5,5,5,3,2,3,5,5,7,6,6,4],t.t)
B.nt=s([73,67,67,95,80,82,79,70,73,76,69,0],t.t)
B.cL=s([A.z6(),A.z0(),A.zg(),A.ze(),A.z8(),A.z7(),A.z9()],t.R)
B.cM=s([0,4,8,12,128,132,136,140,256,260,264,268,384,388,392,396],t.t)
B.cN=s([null,A.zw(),A.zx(),A.zv()],A.O("m<~(h,h,h,h,h,aA)?>"))
B.aF=s([0,36,72,109,145,182,218,255],t.t)
B.t=s([0,8,16,24,32,41,49,57,65,74,82,90,98,106,115,123,131,139,148,156,164,172,180,189,197,205,213,222,230,238,246,255],t.t)
B.nH=s([8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,8,8,8,8,8,8,8,8],t.t)
B.ok=new A.bJ(0,"bitmap")
B.d2=new A.bJ(1,"grayscale")
B.ol=new A.bJ(2,"indexed")
B.d3=new A.bJ(3,"rgb")
B.d4=new A.bJ(4,"cmyk")
B.om=new A.bJ(5,"multiChannel")
B.on=new A.bJ(6,"duoTone")
B.d5=new A.bJ(7,"lab")
B.cO=s([B.ok,B.d2,B.ol,B.d3,B.d4,B.om,B.on,B.d5],A.O("m<bJ>"))
B.fQ=s([1,0,0],t.t)
B.fq=s([0,1,0],t.t)
B.h4=s([2,0,0],t.t)
B.fo=s([0,0,1],t.t)
B.fT=s([1,1,0],t.t)
B.hj=s([3,0,0],t.t)
B.fR=s([1,0,1],t.t)
B.h6=s([2,1,0],t.t)
B.hz=s([4,0,0],t.t)
B.h5=s([2,0,1],t.t)
B.hm=s([3,1,0],t.t)
B.hS=s([5,0,0],t.t)
B.hk=s([3,0,1],t.t)
B.hF=s([4,1,0],t.t)
B.i2=s([6,0,0],t.t)
B.hA=s([4,0,1],t.t)
B.hU=s([5,1,0],t.t)
B.id=s([7,0,0],t.t)
B.hT=s([5,0,1],t.t)
B.i3=s([6,1,0],t.t)
B.iq=s([8,0,0],t.t)
B.a_=s([B.fQ,B.fq,B.h4,B.fo,B.fT,B.hj,B.fR,B.h6,B.hz,B.h5,B.hm,B.hS,B.hk,B.hF,B.i2,B.hA,B.hU,B.id,B.hT,B.i3,B.iq],t.S)
B.nS=s([0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0,0,0],t.t)
B.h8=s([2,6,2,6],t.t)
B.i4=s([6,2,6,2],t.t)
B.h7=s([2,2,6,6],t.t)
B.fX=s([1,3,3,9],t.t)
B.hC=s([4,0,12,0],t.t)
B.hn=s([3,1,9,3],t.t)
B.it=s([8,8,0,0],t.t)
B.hE=s([4,12,0,0],t.t)
B.fN=s([16,0,0,0],t.t)
B.fJ=s([12,4,0,0],t.t)
B.i5=s([6,6,2,2],t.t)
B.hq=s([3,9,1,3],t.t)
B.fI=s([12,0,4,0],t.t)
B.iA=s([9,3,3,1],t.t)
B.p=s([B.c1,B.h8,B.b4,B.i4,B.h7,B.fX,B.hC,B.hn,B.it,B.hE,B.fN,B.fJ,B.i5,B.hq,B.fI,B.iA],t.S)
B.a1=s([0,-128,64,-64,32,-96,96,-32,16,-112,80,-48,48,-80,112,-16,8,-120,72,-56,40,-88,104,-24,24,-104,88,-40,56,-72,120,-8,4,-124,68,-60,36,-92,100,-28,20,-108,84,-44,52,-76,116,-12,12,-116,76,-52,44,-84,108,-20,28,-100,92,-36,60,-68,124,-4,2,-126,66,-62,34,-94,98,-30,18,-110,82,-46,50,-78,114,-14,10,-118,74,-54,42,-86,106,-22,26,-102,90,-38,58,-70,122,-6,6,-122,70,-58,38,-90,102,-26,22,-106,86,-42,54,-74,118,-10,14,-114,78,-50,46,-82,110,-18,30,-98,94,-34,62,-66,126,-2,1,-127,65,-63,33,-95,97,-31,17,-111,81,-47,49,-79,113,-15,9,-119,73,-55,41,-87,105,-23,25,-103,89,-39,57,-71,121,-7,5,-123,69,-59,37,-91,101,-27,21,-107,85,-43,53,-75,117,-11,13,-115,77,-51,45,-83,109,-19,29,-99,93,-35,61,-67,125,-3,3,-125,67,-61,35,-93,99,-29,19,-109,83,-45,51,-77,115,-13,11,-117,75,-53,43,-85,107,-21,27,-101,91,-37,59,-69,123,-5,7,-121,71,-57,39,-89,103,-25,23,-105,87,-41,55,-73,119,-9,15,-113,79,-49,47,-81,111,-17,31,-97,95,-33,63,-65,127,-1],t.t)
B.v=new A.cf(1,"data")
B.K=new A.cf(0,"color")
B.bg=new A.cf(2,"normal")
B.cP=new A.b4([B.v,0,B.K,1,B.bg,2],A.O("b4<cf,h>"))
B.cQ=new A.b4([B.a5,4,B.a6,4,B.al,4,B.a7,4,B.aQ,3,B.am,3,B.bu,2,B.bv,1],A.O("b4<bB,h>"))
B.cR=new A.b4([34665,"exif",40965,"interop",34853,"gps"],A.O("b4<h,p>"))
B.oo=new A.ae("000000000",204)
B.oy=new A.ae("000000000",113)
B.oq=new A.ae("b000b0bb0",93)
B.op=new A.ae("b0000bb00",54)
B.os=new A.ae("cb000cbcb",44)
B.or=new A.ae("cb0000cbc",26)
B.ou=new A.ae("dcb000dcb",22)
B.ot=new A.ae("dcb0000dc",13)
B.ow=new A.ae("edcb000ed",11)
B.ov=new A.ae("edcb0000e",6)
B.ox=new A.ae("fedcb000f",5)
B.o4=new A.b4([4,B.oo,6,B.oy,7,B.oq,9,B.op,10,B.os,12,B.or,13,B.ou,15,B.ot,16,B.ow,18,B.ov,19,B.ox],A.O("b4<h,+(p,h)>"))
B.bc={}
B.pB=new A.cV(B.bc,[],A.O("cV<p,aA>"))
B.cS=new A.cV(B.bc,[],A.O("cV<p,h>"))
B.cT=new A.b4([B.y,1,B.B,3,B.C,15,B.f,255,B.o,65535,B.I,4294967295,B.Q,127,B.R,32767,B.S,2147483647,B.E,1,B.H,1,B.P,1],t.c)
B.o5=new A.b4([B.y,1,B.B,1,B.C,1,B.f,1,B.o,2,B.I,4,B.Q,1,B.R,2,B.S,4,B.E,2,B.H,4,B.P,8],t.c)
B.o6=new A.er("La conversi\xf3n ha devuelto un modelo vac\xedo")
B.o7=new A.er("El archivo no es un .glb v\xe1lido (no empieza por la cabecera glTF)")
B.o8=new A.er("El archivo est\xe1 vac\xedo")
B.ob=new A.dq(0,"vertexBuffer")
B.oc=new A.dq(1,"indexBuffer")
B.cU=new A.dq(2,"image")
B.od=new A.dq(3,"matrices")
B.bd=new A.dq(4,"floats")
B.ae=new A.cB(0,"invalid")
B.d_=new A.cB(1,"pbm")
B.d0=new A.cB(2,"pgm2")
B.be=new A.cB(3,"pgm5")
B.d1=new A.cB(4,"ppm3")
B.bf=new A.cB(5,"ppm6")
B.cI=s([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],t.t)
B.oz=new A.ae(B.cI,B.cI)
B.oa={KHR_lights_punctual:0,KHR_materials_variants:1,KHR_materials_anisotropy:2,KHR_materials_clearcoat:3,KHR_materials_diffuse_transmission:4,KHR_materials_dispersion:5,KHR_materials_emissive_strength:6,KHR_materials_ior:7,KHR_materials_iridescence:8,KHR_materials_sheen:9,KHR_materials_specular:10,KHR_materials_transmission:11,KHR_materials_volume:12,KHR_materials_unlit:13,KHR_texture_transform:14,EXT_meshopt_compression:15,KHR_mesh_quantization:16,KHR_draco_mesh_compression:17,KHR_texture_basisu:18,EXT_lights_image_based:19}
B.d6=new A.e1(B.oa,20,t.W)
B.d7=new A.e1(B.bc,0,t.W)
B.bh=new A.bu(0,"bilevel")
B.oI=new A.bu(1,"gray4bit")
B.oJ=new A.bu(2,"gray")
B.oK=new A.bu(3,"grayAlpha")
B.oL=new A.bu(4,"palette")
B.db=new A.bu(5,"rgb")
B.oM=new A.bu(6,"rgba")
B.oN=new A.bu(7,"yCbCrSub")
B.ag=new A.bu(8,"generic")
B.oO=new A.bu(9,"invalid")
B.p1=A.bx("zB")
B.p2=A.bx("oa")
B.p3=A.bx("co")
B.p4=A.bx("of")
B.p5=A.bx("lj")
B.p6=A.bx("el")
B.p7=A.bx("oj")
B.p8=A.bx("ac")
B.p9=A.bx("E")
B.pa=A.bx("oP")
B.pb=A.bx("bV")
B.pc=A.bx("uw")
B.pd=A.bx("aA")
B.pe=new A.jQ(!1)
B.pf=new A.jQ(!0)
B.ah=new A.eK(0,"undefined")
B.bm=new A.eK(1,"lossy")
B.aI=new A.eK(2,"lossless")
B.pi=new A.eK(3,"animated")
B.aJ=new A.eO(0,"none")
B.pj=new A.eO(1,"partial")
B.pk=new A.eO(2,"full")
B.ai=new A.eO(3,"finish")
B.pl=new A.hP(0,"rgba")
B.pm=new A.hP(1,"rgb")
B.df=new A.hP(2,"alpha")})();(function staticFields(){$.mE=null
$.bl=A.i([],t.hf)
$.qn=null
$.pG=null
$.pF=null
$.rw=null
$.ro=null
$.rA=null
$.nE=null
$.nY=null
$.ph=null
$.mJ=A.i([],A.O("m<w<E>?>"))
$.qF=null
$.qG=null
$.qH=null
$.qI=null
$.oU=A.mw("_lastQuoRemDigits")
$.oV=A.mw("_lastQuoRemUsed")
$.hz=A.mw("_lastRemUsed")
$.oW=A.mw("_lastRem_nsh")
$.bR=A.qL()
$.xE=A.C(t.p,t.D)
$.p6=null
$.qC=!1
$.vb=A.i([A.pl(),A.zi(),A.zn(),A.zo(),A.zp(),A.zq(),A.zr(),A.zs(),A.zt(),A.zu(),A.zj(),A.zk(),A.zl(),A.zm(),A.pl(),A.pl()],A.O("m<h(h,bV,h)>"))
$.a1=null
$.pM=A.qL()
$.qh=null
$.qf=null
$.qg=null})();(function lazyInitializers(){var s=hunkHelpers.lazyFinal,r=hunkHelpers.lazy
s($,"zD","rG",()=>A.nS("_$dart_dartClosure"))
s($,"zC","pm",()=>A.nS("_$dart_dartClosure_dartJSInterop"))
s($,"A8","hZ",()=>A.es(0))
s($,"Ay","t9",()=>A.i([new J.iV()],A.O("m<hg>")))
s($,"zN","rL",()=>A.cg(A.m5({
toString:function(){return"$receiver$"}})))
s($,"zO","rM",()=>A.cg(A.m5({$method$:null,
toString:function(){return"$receiver$"}})))
s($,"zP","rN",()=>A.cg(A.m5(null)))
s($,"zQ","rO",()=>A.cg(function(){var $argumentsExpr$="$arguments$"
try{null.$method$($argumentsExpr$)}catch(q){return q.message}}()))
s($,"zT","rR",()=>A.cg(A.m5(void 0)))
s($,"zU","rS",()=>A.cg(function(){var $argumentsExpr$="$arguments$"
try{(void 0).$method$($argumentsExpr$)}catch(q){return q.message}}()))
s($,"zS","rQ",()=>A.cg(A.qy(null)))
s($,"zR","rP",()=>A.cg(function(){try{null.$method$}catch(q){return q.message}}()))
s($,"zW","rU",()=>A.cg(A.qy(void 0)))
s($,"zV","rT",()=>A.cg(function(){try{(void 0).$method$}catch(q){return q.message}}()))
s($,"Ae","t2",()=>A.es(4096))
s($,"Ac","t0",()=>new A.mQ().$0())
s($,"Ad","t1",()=>new A.mP().$0())
s($,"A7","by",()=>A.jX(0))
s($,"A5","bP",()=>A.jX(1))
s($,"A6","pp",()=>A.jX(2))
s($,"A4","po",()=>$.bP().au(0))
s($,"A2","rW",()=>A.jX(1e4))
s($,"A3","rX",()=>A.es(8))
s($,"At","ko",()=>A.pk(B.p9))
s($,"zK","pn",()=>{var q=new A.mD(A.ua(8))
q.iU()
return q})
s($,"Ab","t_",()=>A.p0(B.aw,B.b2,257,286,15))
s($,"Aa","rZ",()=>A.p0(B.ch,B.aa,0,30,15))
s($,"A9","rY",()=>A.p0(null,B.h9,0,19,7))
s($,"zF","rI",()=>A.iz(B.nH))
s($,"zE","rH",()=>A.iz(B.iF))
s($,"As","kn",()=>A.qi(1))
s($,"zH","rJ",()=>{var q=$.bP()
return q.L(0,63).ac(0,q)})
s($,"Ax","dW",()=>new A.nn().$0())
s($,"Au","t6",()=>A.mV(B.my,6))
s($,"Av","t7",()=>A.mV(B.mR,6))
s($,"Aw","t8",()=>A.mV(B.jA,5))
s($,"AA","pt",()=>{var q=null,p="ISOSpeed"
return A.am([11,A.j("ProcessingSoftware",B.k,q),254,A.j("SubfileType",B.q,1),255,A.j("OldSubfileType",B.q,1),256,A.j("ImageWidth",B.q,1),257,A.j("ImageLength",B.q,1),258,A.j("BitsPerSample",B.j,1),259,A.j("Compression",B.j,1),262,A.j("PhotometricInterpretation",B.j,1),263,A.j("Thresholding",B.j,1),264,A.j("CellWidth",B.j,1),265,A.j("CellLength",B.j,1),266,A.j("FillOrder",B.j,1),269,A.j("DocumentName",B.k,q),270,A.j("ImageDescription",B.k,q),271,A.j("Make",B.k,q),272,A.j("Model",B.k,q),273,A.j("StripOffsets",B.q,q),274,A.j("Orientation",B.j,1),277,A.j("SamplesPerPixel",B.j,1),278,A.j("RowsPerStrip",B.q,1),279,A.j("StripByteCounts",B.q,1),280,A.j("MinSampleValue",B.j,1),281,A.j("MaxSampleValue",B.j,1),282,A.j("XResolution",B.w,1),283,A.j("YResolution",B.w,1),284,A.j("PlanarConfiguration",B.j,1),285,A.j("PageName",B.k,q),286,A.j("XPosition",B.w,1),287,A.j("YPosition",B.w,1),290,A.j("GrayResponseUnit",B.j,1),291,A.j("GrayResponseCurve",B.e,q),292,A.j("T4Options",B.e,q),293,A.j("T6Options",B.e,q),296,A.j("ResolutionUnit",B.j,1),297,A.j("PageNumber",B.j,2),300,A.j("ColorResponseUnit",B.e,q),301,A.j("TransferFunction",B.j,768),305,A.j("Software",B.k,q),306,A.j("DateTime",B.k,q),315,A.j("Artist",B.k,q),316,A.j("HostComputer",B.k,q),317,A.j("Predictor",B.j,1),318,A.j("WhitePoint",B.w,2),319,A.j("PrimaryChromaticities",B.w,6),320,A.j("ColorMap",B.j,q),321,A.j("HalftoneHints",B.j,2),322,A.j("TileWidth",B.q,1),323,A.j("TileLength",B.q,1),324,A.j("TileOffsets",B.q,q),325,A.j("TileByteCounts",B.e,q),326,A.j("BadFaxLines",B.e,q),327,A.j("CleanFaxData",B.e,q),328,A.j("ConsecutiveBadFaxLines",B.e,q),332,A.j("InkSet",B.e,q),333,A.j("InkNames",B.e,q),334,A.j("NumberofInks",B.e,q),336,A.j("DotRange",B.e,q),337,A.j("TargetPrinter",B.k,q),338,A.j("ExtraSamples",B.e,q),339,A.j("SampleFormat",B.j,1),340,A.j("SMinSampleValue",B.e,q),341,A.j("SMaxSampleValue",B.e,q),342,A.j("TransferRange",B.e,q),343,A.j("ClipPath",B.e,q),512,A.j("JPEGProc",B.e,q),513,A.j("JPEGInterchangeFormat",B.e,q),514,A.j("JPEGInterchangeFormatLength",B.e,q),529,A.j("YCbCrCoefficients",B.w,3),530,A.j("YCbCrSubSampling",B.j,1),531,A.j("YCbCrPositioning",B.j,1),532,A.j("ReferenceBlackWhite",B.w,6),700,A.j("ApplicationNotes",B.j,1),18246,A.j("Rating",B.j,1),33421,A.j("CFARepeatPatternDim",B.e,q),33422,A.j("CFAPattern",B.e,q),33423,A.j("BatteryLevel",B.e,q),33432,A.j("Copyright",B.k,q),33434,A.j("ExposureTime",B.w,1),33437,A.j("FNumber",B.w,q),33723,A.j("IPTC-NAA",B.q,1),34665,A.j("ExifOffset",B.e,q),34675,A.j("InterColorProfile",B.e,q),34850,A.j("ExposureProgram",B.j,1),34852,A.j("SpectralSensitivity",B.k,q),34853,A.j("GPSOffset",B.e,q),34855,A.j(p,B.q,1),34856,A.j("OECF",B.e,q),34864,A.j("SensitivityType",B.j,1),34866,A.j("RecommendedExposureIndex",B.q,1),34867,A.j(p,B.q,1),36864,A.j("ExifVersion",B.U,q),36867,A.j("DateTimeOriginal",B.k,q),36868,A.j("DateTimeDigitized",B.k,q),36880,A.j("OffsetTime",B.k,q),36881,A.j("OffsetTimeOriginal",B.k,q),36882,A.j("OffsetTimeDigitized",B.k,q),37121,A.j("ComponentsConfiguration",B.U,q),37122,A.j("CompressedBitsPerPixel",B.e,q),37377,A.j("ShutterSpeedValue",B.e,q),37378,A.j("ApertureValue",B.e,q),37379,A.j("BrightnessValue",B.e,q),37380,A.j("ExposureBiasValue",B.e,q),37381,A.j("MaxApertureValue",B.e,q),37382,A.j("SubjectDistance",B.e,q),37383,A.j("MeteringMode",B.e,q),37384,A.j("LightSource",B.e,q),37385,A.j("Flash",B.e,q),37386,A.j("FocalLength",B.e,q),37396,A.j("SubjectArea",B.e,q),37500,A.j("MakerNote",B.U,q),37510,A.j("UserComment",B.U,q),37520,A.j("SubSecTime",B.e,q),37521,A.j("SubSecTimeOriginal",B.e,q),37522,A.j("SubSecTimeDigitized",B.e,q),40091,A.j("XPTitle",B.e,q),40092,A.j("XPComment",B.e,q),40093,A.j("XPAuthor",B.e,q),40094,A.j("XPKeywords",B.e,q),40095,A.j("XPSubject",B.e,q),40960,A.j("FlashPixVersion",B.e,q),40961,A.j("ColorSpace",B.j,1),40962,A.j("ExifImageWidth",B.j,1),40963,A.j("ExifImageLength",B.j,1),40964,A.j("RelatedSoundFile",B.e,q),40965,A.j("InteroperabilityOffset",B.e,q),41483,A.j("FlashEnergy",B.e,q),41484,A.j("SpatialFrequencyResponse",B.e,q),41486,A.j("FocalPlaneXResolution",B.e,q),41487,A.j("FocalPlaneYResolution",B.e,q),41488,A.j("FocalPlaneResolutionUnit",B.e,q),41492,A.j("SubjectLocation",B.e,q),41493,A.j("ExposureIndex",B.e,q),41495,A.j("SensingMethod",B.e,q),41728,A.j("FileSource",B.e,q),41729,A.j("SceneType",B.e,q),41730,A.j("CVAPattern",B.e,q),41985,A.j("CustomRendered",B.e,q),41986,A.j("ExposureMode",B.e,q),41987,A.j("WhiteBalance",B.e,q),41988,A.j("DigitalZoomRatio",B.e,q),41989,A.j("FocalLengthIn35mmFilm",B.e,q),41990,A.j("SceneCaptureType",B.e,q),41991,A.j("GainControl",B.e,q),41992,A.j("Contrast",B.e,q),41993,A.j("Saturation",B.e,q),41994,A.j("Sharpness",B.e,q),41995,A.j("DeviceSettingDescription",B.e,q),41996,A.j("SubjectDistanceRange",B.e,q),42016,A.j("ImageUniqueID",B.e,q),42032,A.j("CameraOwnerName",B.k,q),42033,A.j("BodySerialNumber",B.k,q),42034,A.j("LensSpecification",B.e,q),42035,A.j("LensMake",B.k,q),42036,A.j("LensModel",B.k,q),42037,A.j("LensSerialNumber",B.k,q),42240,A.j("Gamma",B.w,1),50341,A.j("PrintIM",B.e,q),59932,A.j("Padding",B.e,q),59933,A.j("OffsetSchema",B.e,q),65e3,A.j("OwnerName",B.k,q),65001,A.j("SerialNumber",B.k,q)],t.p,A.O("ir"))})
s($,"zG","kl",()=>A.ot(A.i([0,1,8,16,9,2,3,10,17,24,32,25,18,11,4,5,12,19,26,33,40,48,41,34,27,20,13,6,7,14,21,28,35,42,49,56,57,50,43,36,29,22,15,23,30,37,44,51,58,59,52,45,38,31,39,46,53,60,61,54,47,55,62,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63],t.t)))
r($,"zX","km",()=>A.es(511))
r($,"zY","o3",()=>A.es(511))
r($,"A_","o4",()=>A.qj(2041))
r($,"A0","o5",()=>A.qj(225))
r($,"zZ","bd",()=>A.es(766))
s($,"AB","pu",()=>A.ot(B.mc))
s($,"AC","ta",()=>A.ot(B.kB))
s($,"A1","rV",()=>A.tt(0,0,0,0))
s($,"zJ","rK",()=>A.q1(0,0,0))
s($,"Aq","aS",()=>A.es(1))
s($,"Ar","b3",()=>A.tY(B.d.gu($.aS()),0,null))
s($,"Aj","aR",()=>A.uh(1))
s($,"Ak","b2",()=>A.tW(B.r.gu($.aR()),0,null))
s($,"Al","W",()=>A.uj(1))
s($,"An","ao",()=>A.tX(B.l.gu($.W()),0,null))
s($,"Am","cN",()=>A.tG(B.l.gu($.W()),0,null))
s($,"Ah","pr",()=>A.ue(1))
s($,"Ai","t4",()=>A.qz(B.m.gu($.pr()),0,null))
s($,"Af","pq",()=>A.qi(1))
s($,"Ag","t3",()=>A.qz(B.u.gu($.pq()),0,null))
s($,"Ao","ps",()=>A.uv(1))
s($,"Ap","t5",()=>{var q=$.ps()
return A.tH(q.gu(q))})})();(function nativeSupport(){!function(){var s=function(a){var m={}
m[a]=1
return Object.keys(hunkHelpers.convertToFastObject(m))[0]}
v.getIsolateTag=function(a){return s("___dart_"+a+v.isolateTag)}
var r="___dart_isolate_tags_"
var q=Object[r]||(Object[r]=Object.create(null))
var p="_ZxYxX"
for(var o=0;;o++){var n=s(p+"_"+o+"_")
if(!(n in q)){q[n]=1
v.isolateTag=n
break}}v.dispatchPropertyName=v.getIsolateTag("dispatch_record")}()
hunkHelpers.setOrUpdateInterceptorsByTag({SharedArrayBuffer:A.cy,ArrayBuffer:A.cx,ArrayBufferView:A.fT,DataView:A.fN,Float32Array:A.fO,Float64Array:A.fP,Int16Array:A.fQ,Int32Array:A.fR,Int8Array:A.fS,Uint16Array:A.fU,Uint32Array:A.fV,Uint8ClampedArray:A.fW,CanvasPixelArray:A.fW,Uint8Array:A.dn})
hunkHelpers.setOrUpdateLeafTags({SharedArrayBuffer:true,ArrayBuffer:true,ArrayBufferView:false,DataView:true,Float32Array:true,Float64Array:true,Int16Array:true,Int32Array:true,Int8Array:true,Uint16Array:true,Uint32Array:true,Uint8ClampedArray:true,CanvasPixelArray:true,Uint8Array:false})
A.az.$nativeSuperclassTag="ArrayBufferView"
A.hF.$nativeSuperclassTag="ArrayBufferView"
A.hG.$nativeSuperclassTag="ArrayBufferView"
A.cz.$nativeSuperclassTag="ArrayBufferView"
A.hH.$nativeSuperclassTag="ArrayBufferView"
A.hI.$nativeSuperclassTag="ArrayBufferView"
A.bg.$nativeSuperclassTag="ArrayBufferView"})()
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$0=function(){return this()}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
Function.prototype.$5=function(a,b,c,d,e){return this(a,b,c,d,e)}
Function.prototype.$6=function(a,b,c,d,e,f){return this(a,b,c,d,e,f)}
Function.prototype.$1$0=function(){return this()}
Function.prototype.$1$1=function(a){return this(a)}
Function.prototype.$2$0=function(){return this()}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var s=document.scripts
function onLoad(b){for(var q=0;q<s.length;++q){s[q].removeEventListener("load",onLoad,false)}a(b.target)}for(var r=0;r<s.length;++r){s[r].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var s=A.yr
if(typeof dartMainRunner==="function"){dartMainRunner(s,[])}else{s([])}})})()