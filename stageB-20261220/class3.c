typedef unsigned U;
#define each(i,x) for(U i=x;i;i&=i-1)
#define idx(i) __builtin_ctz(i)
#ifdef _WIN32
int entry(void){return 1;}
#else
#define __declspec(x)
#endif
static U mandatory;
/* Bit indices are unordered pairs including loops. Modes 0 and 1 only
   record triangle participation. Mode 2 tracks endpoint families. */
static U link[21], ban[21][21], inc[6], rows[6][2048][6];
static U end[21][2];
static U bad(U x,U y){
 U z=0;
 each(i,x)each(j,y)z|=ban[idx(i)][idx(j)];
 return z;
}
static int ok(U x,U*b,U*c){
 each(i,x){
  U k=idx(i);
  if(!((b[end[k][0]]&c[end[k][1]])|(b[end[k][1]]&c[end[k][0]])))return 0;
 }
 return 1;
}
__declspec(dllexport)
void setup(U* edges){
 for(U i=0;i<21;i++){
  U a=edges[2*i],b=edges[2*i+1];
  if(a!=b)inc[0]|=1<<i;
  link[i]=(1<<a)|(1<<b);
  end[i][0]=a;end[i][1]=b;
 }
 for(int i=0;i<21;i++)for(int j=0;j<21;j++)for(int k=0;k<21;k++)
  if((link[i]|link[j]|link[k])==63)ban[i][j]|=1<<k;
}
static void init(U* v,int n,int a){
 for(int i=0;i<n;i++){
  for(int j=0;j<6;j++)rows[a][i][j]=0;
  each(t,v[i]){
   int j=idx(t);
   rows[a][i][end[j][0]]|=1<<end[j][1];rows[a][i][end[j][1]]|=1<<end[j][0];
  }
 }
}
static U id[6][6], F[3][2048][6][6][5];
static int fits(int i,int j,int s,int t,int u,int a,int b){
 U*x=F[a][i][s][t],*y=F[b][j][s][u];
 return (x[0]&y[0])|(x[1]&y[1])|(x[2]&y[2])|(x[3]&y[3])|(x[4]&y[4]);
}
static void pre(U*v,int n,int a,U*f){
 for(int i=0;i<n;i++){
  U x=v[i]&mandatory;
  for(int s=0;s<6;s++)for(int t=0;t<6;t++){
   U*z=F[a][i][s][t];
   for(int l=0;l<5;l++)z[l]=0;
   for(int l=0;l<143;l++)if(!(x&~f[(6*s+t)*143+l]))z[l/32]|=1u<<(l%32);
  }
 }
}
static int extend(int i,int j,int k,U x,U y,U z){
 U m[3]={0,0,0},col[3]={0,0,0};
 for(int s=0;s<6;s++){
  each(T,rows[0][i][s]){
   int t=idx(T);
   each(B,rows[1][j][t]&rows[2][k][s]){
    int u=idx(B);
    if(fits(i,k,s,t,u,0,2)&&fits(i,j,t,s,u,0,1)&&fits(j,k,u,t,s,1,2)){
     m[0]|=id[s][t];m[1]|=id[t][u];m[2]|=id[u][s];
     col[0]|=1<<s;col[1]|=1<<t;col[2]|=1<<u;
    }
   }
  }
  if(!(col[0]>>s&1))return 0;
 }
 return col[1]==63&&col[2]==63&&!(((x&~m[0])|(y&~m[1])|(z&~m[2])));
}
typedef struct {U alive[5],hits[62][5];} State;
static U features[6][21];
__declspec(dllexport)
void setfeat(U *x){for(int t=0;t<6;t++)for(int i=0;i<21;i++)features[t][i]=x[t*21+i];}
static int make(U*r,State*s,int i,int j,int a,int b,int c,int d){
 U *x=F[a][i][c][d/6],*y=F[b][j][c][d%6];U ok=0;
 for(int l=0;l<5;l++)ok|=(r[l]=s->alive[l]&x[l]&y[l]);
 return ok!=0;
}
static void supply(State*s,U*r,U t,U v,U u,U w,U pair){
 U feats=0;
 each(i,v)feats|=features[t][idx(i)];
 each(i,w)feats|=features[u][idx(i)];
 each(i,feats)for(int l=0;l<5;l++)s->hits[42+idx(i)][l]|=r[l];
 each(i,v|w)for(int l=0;l<5;l++)s->hits[21+idx(i)][l]|=r[l];
 for(int l=0;l<5;l++)s->hits[idx(pair)][l]|=r[l];
}
__declspec(dllexport)
int check(U*xy,U*yz,U*zx,int n,int m,int l,U*out,U mask,U*f,int aa,int bb,int cc,State*states,U*map,int mode){
 mandatory=mode==0?inc[0]:2097151;
 for(int i=0;i<21;i++)id[end[i][0]][end[i][1]]=id[end[i][1]][end[i][0]]=1<<i;
 pre(xy,n,0,f);pre(yz,m,1,f);pre(zx,l,2,f);
 int a=0,b=1,c=2;
 init(xy,n,a);init(yz,m,b);init(zx,l,c);
 U p=0;
 for(int i=0;i<n;i++)for(int j=0;j<m;j++){
  U x=xy[i],y=yz[j],z=bad(x,y);
  if(z&mask||!fits(i,j,cc,bb,aa,0,1))continue;
  for(int k=0;k<l;k++){
   U w=zx[k];
   if(z&w)continue;
   if(!ok(x&mandatory,rows[b][j],rows[c][k])||!ok(y&mandatory,rows[a][i],rows[c][k])||!ok(w&mandatory,rows[a][i],rows[b][j]))continue;
   if(!fits(i,k,bb,cc,aa,0,2)||!fits(j,k,aa,cc,bb,1,2))continue;
   if(!extend(i,j,k,x&mandatory,y&mandatory,w&mandatory))continue;
   if(mode<2){out[i]=out[2048+j]=out[4096+k]=1;p++;continue;}
   State*A=states+map[i],*B=states+map[2048+j],*C=states+map[4096+k];
   U r[5],s[5],t[5];
   if(!make(r,A,j,k,1,2,aa,6*cc+bb)||!make(s,B,i,k,0,2,bb,6*cc+aa)||!make(t,C,i,j,0,1,cc,6*bb+aa))continue;
   supply(A,r,cc,y,bb,w,id[bb][cc]);supply(B,s,cc,x,aa,w,id[aa][cc]);supply(C,t,bb,x,aa,y,id[aa][bb]);p++;
  }
 }
 return p;
}
