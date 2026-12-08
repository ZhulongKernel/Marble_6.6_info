/* SPDX-License-Identifier: GPL-2.0-only */
/* Host-only throwaway wire-contract spike. No kernel, network or device APIs. */
#include <stddef.h>
#include <stdint.h>
#include <string.h>
struct request { uint16_t operation; uint32_t count; const uint8_t *uids; };
static uint16_t get16(const uint8_t *p) { return (uint16_t)p[0] | ((uint16_t)p[1] << 8); }
static uint32_t get32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1]<<8) | ((uint32_t)p[2]<<16) | ((uint32_t)p[3]<<24); }
static void put16(uint8_t *p,uint16_t v) { p[0]=(uint8_t)v;p[1]=(uint8_t)(v>>8); }
static void put32(uint8_t *p,uint32_t v) { for(unsigned i=0;i<4;i++)p[i]=(uint8_t)(v>>(8*i)); }
static int decode_request(const uint8_t *p,size_t n,struct request *out) {
 if(!p || !out || n<8 || n>65531 || get16(p)!=1)return -1;
 uint16_t op=get16(p+2);uint32_t count=get32(p+4);
 if(op<1 || op>3 || count>(n-8)/4 || n-8!=(size_t)count*4)return -1;
 /* Proposed safe deviation: clear must have no ignored trailing UIDs. */
 if(op==3 && count!=0)return -1;
 struct request result={op,count,p+8};*out=result;return 0;
}
static int encode_report(uint8_t *dst,size_t cap,uint32_t uid,const uint8_t *records,size_t count,size_t *written) {
 if(!dst || !written || count>(65531-12)/56 || (!records && count))return -1;
 size_t bytes=12+count*56;if(cap<bytes)return -1;
 if(count)memmove(dst+12,records,count*56);
 memset(dst,0,12);put16(dst,1);put32(dst+4,uid);put16(dst+8,(uint16_t)count);
 *written=bytes;return 0;
}
