#include <cmath>
#include <vector>
#include <algorithm>
using namespace std;
struct V{double x,y,z;V operator-(V a)const{return{x-a.x,y-a.y,z-a.z};}
V operator+(V a)const{return{x+a.x,y+a.y,z+a.z};}
V operator*(double a)const{return{x*a,y*a,z*a};}
double dot(V a)const{return x*a.x+y*a.y+z*a.z;}
V cross(V a)const{return{y*a.z-z*a.y,z*a.x-x*a.z,x*a.y-y*a.x};}
double len()const{return sqrt(dot(*this));}};
struct M{V r[3];V apply(V a)const{return{r[0].dot(a),r[1].dot(a),r[2].dot(a)};}};
struct T{int i,j,k;};
struct Box{V a={1e6,1e6,1e6},b={-1e6,-1e6,-1e6};
void add(V v){a={min(a.x,v.x),min(a.y,v.y),min(a.z,v.z)};b={max(b.x,v.x),max(b.y,v.y),max(b.z,v.z)};}
bool test(Box l){return !(a.x>l.b.x||a.y>l.b.y||a.z>l.b.z||b.x<l.a.x||b.y<l.a.y||b.z<l.a.z);}};
bool seg(V a,V b,V p,V q,V r){
 V d=b-a,e=q-p,f=r-p,h=d.cross(f);double det=e.dot(h);if(abs(det)<1e-10)return false;
 V s=a-p;double u=s.dot(h)/det;if(u<=1e-6||u>=.999999)return false;
 V k=s.cross(e);double v=d.dot(k)/det;if(v<=1e-6||u+v>=.999999)return false;
 double t=f.dot(k)/det;return t>1e-6&&t<.999999;}
bool hit(V*p,T a,T b){return seg(p[a.i],p[a.j],p[b.i],p[b.j],p[b.k])||seg(p[a.j],p[a.k],p[b.i],p[b.j],p[b.k])||seg(p[a.k],p[a.i],p[b.i],p[b.j],p[b.k]);}
extern "C" __declspec(dllexport) void check(int nf,int nj,int nv,int nt,int ng,int np,V*rest,V*bind,int*idx,double*w,M*mat,V*pos,T*tri,int*group,int*pairs,double*out){
 vector<vector<int>> lists(ng);
 for(int i=0;i<nt;i++)if(group[i]>=0)lists[group[i]].push_back(i);
 #pragma omp parallel for num_threads(6)
 for(int f=0;f<nf;f++){
 M*R=mat+f*nj;V*P=pos+f*nj;vector<V> p(nv);vector<Box> bb(ng),tb(nt);double*o=out+f*(ng*4+np+1);o[ng*4+np]=1e6;
 for(int i=0;i<nv;i++){
 int j=idx[i*2],k=idx[i*2+1];p[i]=(R[j].apply(rest[i]-bind[j])+P[j])*w[i]+(R[k].apply(rest[i]-bind[k])+P[k])*(1-w[i]);
 o[ng*4+np]=min(o[ng*4+np],p[i].y);}
 for(int g=0;g<ng;g++){
 double*q=o+4*g;q[0]=1;q[1]=1;q[2]=0;q[3]=1;
 for(int id:lists[g]){
 auto [i,j,k]=tri[id];Box& box=tb[id];box.add(p[i]);box.add(p[j]);box.add(p[k]);bb[g].add(box.a);bb[g].add(box.b);
 V a=rest[j]-rest[i],b=rest[k]-rest[i],c=p[j]-p[i],d=p[k]-p[i];
 for(double s:{c.len()/a.len(),d.len()/b.len(),(c-d).len()/(a-b).len()}){q[0]=min(q[0],s);q[1]=max(q[1],s);}
 V n=a.cross(b),m=c.cross(d);int h=idx[i*2];V ref=R[h].apply(n)*w[i]+R[idx[i*2+1]].apply(n)*(1-w[i]);
 if(ref.dot(m)<0)q[2]++;q[3]=min(q[3],m.len()/n.len());
 }}
 for(int h=0;h<np;h++){int g=pairs[2*h],l=pairs[2*h+1];if(!bb[g].test(bb[l]))continue;
 for(int i:lists[g]){if(!tb[i].test(bb[l]))continue;for(int j:lists[l])if(tb[i].test(tb[j])&&(hit(p.data(),tri[i],tri[j])||hit(p.data(),tri[j],tri[i])))o[ng*4+h]++;}
 }
 }
}
