/* Heuristic only. Each successful output is verified in Python. */
#include "rooted.c"

#ifdef _WIN32
__declspec(dllexport)
#endif
int weight(int n,U*mask,U*tri,U*perm,U*tar,U*out,int rounds){
 static int ids[36][720],ps[720],len[36],cnt[36],val[36];
 for(int i=0;i<n;i++){
  U *m=mask+36*i;
  int np=0;
  for(int d=0;d<36;d++)len[d]=0;
  for(int j=0;j<720;j++){
   U *p=perm+13*j;
   int ok=1;
   for(int s=0;s<6;s++)if(!m[6*s+p[s]])ok=0;
   if(ok)ps[np++]=j;
   for(int d=0;d<36;d++)if(!(p[12]&~m[d]))ids[d][len[d]++]=j;
  }
  int w[62]={0};
  for(int it=0;it<rounds;it++){
   int c[36][21];
   for(int d=0;d<36;d++){
    val[d]=100000000;
    if(!len[d])continue;
    for(int k=0;k<21;k++)c[d][k]=w[k]+w[tri[21*(d/6)+k]]+w[tri[21*(6+d%6)+k]];
    for(int l=0;l<len[d];l++){
     int j=ids[d][l],v=0;
     for(int k=6;k<12;k++)v+=c[d][perm[13*j+k]];
     if(v<val[d]){val[d]=v;cnt[d]=j;}
    }
   }
   int min=100000000,at=-1,goal=0;
   for(int k=0;k<61;k++)goal+=w[k]*(int)tar[i*61+k];
   for(int l=0;l<np;l++){
    int j=ps[l],v=0;
    for(int s=0;s<6;s++)v+=val[6*s+perm[13*j+s]];
    if(v<min){min=v;at=j;}
   }
   if(min>goal){out[i*62]=it+1;
    for(int k=0;k<61;k++)out[i*62+1+k]=w[k]+10000;
    break;}
   for(int k=0;k<61;k++)w[k]-=tar[61*i+k];
   for(int s=0;s<6;s++){
    int t=perm[13*at+s],j=cnt[6*s+t];
    for(int k=6;k<12;k++){
     int e=perm[13*j+k];
     w[e]++;w[tri[21*s+e]]++;w[tri[21*(6+t)+e]]++;
    }
   }
   w[61]=0;
  }
 }
 return 0;
}
