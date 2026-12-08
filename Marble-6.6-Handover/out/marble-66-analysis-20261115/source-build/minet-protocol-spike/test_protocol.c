/* SPDX-License-Identifier: GPL-2.0-only */
/* Research tests only: passing these cannot establish a working kernel driver. */
#include <assert.h>
#include <stdio.h>
#include "protocol.c"
int main(void) {
 /* Mirrors stock daemon immediate 0x0000000100010001 plus uid at +8. */
 uint8_t add[]={1,0,1,0,1,0,0,0,0x39,0x30,0,0};
 struct request r={0};
 assert(decode_request(add,sizeof(add),&r)==0);
 assert(r.operation==1 && r.count==1 && get32(r.uids)==12345);
 add[2]=2;assert(decode_request(add,sizeof(add),&r)==0 && r.operation==2);
 for(size_t i=0;i<sizeof(add);i++)assert(decode_request(add,i,&r)!=0);
 uint8_t unaligned[13];memcpy(unaligned+1,add,12);
 assert(decode_request(unaligned+1,12,&r)==0);
 uint8_t b[16]={1,0,3,0};assert(decode_request(b,8,&r)==0 && r.count==0);
 b[4]=1;assert(decode_request(b,12,&r)!=0); /* proposed strict clear count */
 b[2]=1;memset(b+4,255,4);assert(decode_request(b,8,&r)!=0);
 memcpy(b,add,12);b[0]=2;assert(decode_request(b,12,&r)!=0);
 b[0]=1;b[2]=4;assert(decode_request(b,12,&r)!=0);
 b[2]=1;assert(decode_request(b,13,&r)!=0);
 assert(decode_request(NULL,12,&r)!=0 && decode_request(add,12,NULL)!=0);
 uint8_t rec[56]={17,0,2,0,0xbb,1,0x39,0x30};
 rec[8]=203;rec[9]=0;rec[10]=113;rec[11]=4;rec[24]=192;rec[25]=0;rec[26]=2;rec[27]=2;
 put32(rec+40,2);put32(rec+44,1400);put32(rec+48,3);put32(rec+52,900);
 uint8_t out[80];memset(out,0xa5,sizeof(out));size_t wrote=0;
 assert(encode_report(out,sizeof(out),12345,rec,1,&wrote)==0 && wrote==68);
 assert(get16(out)==1 && get16(out+2)==0 && get32(out+4)==12345 && get16(out+8)==1 && get16(out+10)==0);
 assert(memcmp(out+12,rec,56)==0 && out[68]==0xa5);
 uint8_t before[80];memcpy(before,out,80);wrote=99;
 assert(encode_report(out,67,1,rec,1,&wrote)!=0 && wrote==99 && memcmp(out,before,80)==0);
 assert(encode_report(out,80,1,NULL,1,&wrote)!=0);
 assert(encode_report(out,80,1,rec,SIZE_MAX,&wrote)!=0);
 assert(encode_report(out,80,1,rec,1170,&wrote)!=0);
 assert(encode_report(out,80,1,NULL,0,&wrote)==0 && wrote==12);
 /* Deterministic malformed payload corpus, with unaligned addresses. */
 uint32_t seed=0x6d696e65;uint8_t fuzz[97];unsigned accepted=0;
 for(unsigned t=0;t<1000000;t++){
  for(unsigned j=0;j<sizeof(fuzz);j++){seed=seed*1664525u+1013904223u;fuzz[j]=(uint8_t)(seed>>24);}
  size_t n=seed%97;
  if(t%3==0 && n>=8){put16(fuzz+1,1);put16(fuzz+3,1);put32(fuzz+5,(uint32_t)((n-8)/4));n=8+4*((n-8)/4);}
  if(decode_request(fuzz+1,n,&r)==0){accepted++;assert(r.uids==fuzz+9 && 8+(size_t)r.count*4==n && r.operation>=1 && r.operation<=3);}
 }
 printf("PASS stock add/delete vectors, wire report, short/absurd/unsupported/null/unaligned negatives, one-million payload corpus (%u accepted); no module/network/device code\n",accepted);
 return 0;
}
