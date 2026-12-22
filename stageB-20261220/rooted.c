typedef unsigned U;
#ifdef _WIN32
int entry(void){return 1;}
__declspec(dllexport)
#endif
int check(int n,int nr,U*v,U*ok,U*labels,U*H,U*out,int mode){
 static U e[6][6],ban[21][21]={0};int count=0;
 for(int i=0;i<21;i++){
  e[labels[i*2]][labels[i*2+1]]=e[labels[i*2+1]][labels[i*2]]=1u<<i;
 }
 for(int i=0;i<21;i++)for(int j=0;j<21;j++)for(int k=0;k<21;k++)
  if(((1<<labels[2*i])|(1<<labels[2*i+1])|(1<<labels[2*j])|(1<<labels[2*j+1])|(1<<labels[2*k])|(1<<labels[2*k+1]))==63)ban[i][j]|=1u<<k;
 for(int i=0;i<nr;i++){
  U *p=v+3*i,a=p[0],x=p[1],j=p[2],xx=0,h=0,h0=0,m=0,ss=0,tt=0;
  for(int k=0;k<n;k++){
   U*q=v+3*k,s=q[0],z=q[1],l=q[2];
   if(!(ok[143*6*a+6*j+s]&e[a][s])||!(ok[143*6*s+6*l+a]&e[a][s]))continue;
   U cand=0;
   for(int t=0;t<6;t++)if((x&e[s][t])&&(z&e[a][t])&&!(z&~ok[858*a+6*j+t])&&!(x&~ok[858*s+6*l+t]))cand|=1<<t;
   if(!cand)continue;
   U bad=0;for(U u=x;u;u&=u-1)for(U w=z;w;w&=w-1)bad|=ban[__builtin_ctz(u)][__builtin_ctz(w)];
   U y=ok[858*a+6*j+s]&ok[858*s+6*l+a]&~bad;
   if(!(y&e[a][s]))continue;
   U rows[6]={0},f=0;
   for(int r=0;r<6;r++)for(int b=0;b<6;b++)if(y&e[r][b])rows[r]|=1<<b;
   for(int r=0;r<6;r++)if(!rows[r])f=1;
   if(f)continue;
   for(int t=0;t<6;t++)if(cand>>t&1){
    U h1=0;
    for(int r=0;r<143;r++)if(!(x&~ok[858*t+6*r+s])&&!(z&~ok[858*t+6*r+a])){h1=1;break;}
    if(!h1)continue;
    if(mode==2)out[36*i+s*6+t]|=z;else if(mode)out[i*n+k]|=1<<t;
    xx|=e[s][t];tt|=1<<t;ss|=1<<s;m|=z;h|=H[6*k+t];h0|=H[6*k+s];
   }
   if(!mode&&xx==x&&tt==63&&ss==63&&m==2097151&&__builtin_popcount(h)==10&&__builtin_popcount(h0)==10)break;
  }
  if(mode)continue;
  out[i]=xx==x&&tt==63&&ss==63&&m==2097151&&__builtin_popcount(h)==10&&__builtin_popcount(h0)==10;
  count+=out[i];
 }
 return count;
}
