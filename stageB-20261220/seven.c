/* Seven vertices, 28 unordered edges. All masks use unsigned arithmetic.
   Return -1 on capacity exhaustion. No truncated list is accepted. */
typedef unsigned U;
typedef unsigned long long L;
#define ALL ((1u<<28)-1)
#define N (1u<<24)
#define H (1u<<21)
#define EACH(i,m) for(U i=(m);i;i&=i-1)
#define IDX(i) __builtin_ctz(i)
static L seen[N], queue[N/2];
static U used[H], list[H], epoch, count, touch[7], tbl[28][28];
static int full(U x){
 for(U i=0;i<7;i++) if(!(touch[i]&x))return 0;
 return 1;
}
static U meet(U *t,U a){
 U b=ALL;
 EACH(i,a)b&=t[IDX(i)];
 return b;
}
static int pairs(U q,U m,U *t){
 if(!++epoch)return 0;
 U len=1;
 list[0]=m;
 EACH(j,q){
  U u=t[IDX(j)],n=len;
  if(!(m&~u))continue;
  for(U i=0;i<n;i++){
   U a=list[i]&u;
   if(a==list[i]||!full(a))continue;
   U k=(a*2654435769u)>>12;
   while(used[k]==epoch && list[H/2+k]!=a)k=(k+1)&(H/2-1);
   if(used[k]==epoch)continue;
   if(len>=H/2-1)return 0;
   used[k]=epoch;list[H/2+k]=a;
   list[len++]=a;
  }
 }
 for(U i=0;i<len;i++){
  U a=list[i],b=q&meet(t,a);
  if(!full(b))continue;
  L key=a<b?((L)a<<28)|b:((L)b<<28)|a;
  U k=(key*11400714819323198485ull)>>40;
  while(seen[k] && seen[k]!=key)k=(k+1)&(N-1);
  if(!seen[k]){
   if(count>=N/2)return 0;
   seen[k]=key;queue[count++]=key;
  }
 }
 return 1;
}
#ifdef _WIN32
int entry(void){return 1;}
__declspec(dllexport)
#endif
int enumerate7(U *input,U *inc,U *covers,U n,U *out,U cap){
 for(U i=0;i<N;i++)seen[i]=0;
 for(U i=0;i<7;i++)touch[i]=inc[i];
 for(U i=0;i<28;i++)for(U j=0;j<28;j++)tbl[i][j]=input[28*i+j];
 count=0;U size=0;
 for(U i=0;i<n;i++){
  U t[28];
  for(U j=0;j<28;j++)t[j]=meet(tbl[j],covers[i]);
  if(!pairs(ALL,ALL,t))return -1;
 }
 for(U i=0;i<count;i++){
  U q=queue[i]>>28,m=queue[i]&ALL,p=ALL;
  EACH(j,q)p&=meet(tbl[IDX(j)],m);
  if(p<=q){
   U v[3]={p,q,m};int maximal=1;
   for(U k=1;k<3;k++){
    U z=ALL;
    EACH(j,p)z&=meet(tbl[IDX(j)],v[3-k]);
    if(z!=v[k])maximal=0;
   }
   if(maximal){
    if(size>=cap)return -1;
    for(U k=0;k<3;k++)out[3*size+k]=v[k];
    size++;
   }
  }
  EACH(j,ALL^p)if(!pairs(q,m,tbl[IDX(j)]))return -1;
 }
 return size;
}
