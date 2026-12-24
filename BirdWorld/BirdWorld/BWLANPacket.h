#ifndef BW_LAN_PACKET_H
#define BW_LAN_PACKET_H
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <math.h>

#define BW_LAN_PACKET_BYTES 40u
typedef struct {
    uint32_t sequence;
    float x,y,z,pitch,yaw,roll,leftWing,rightWing;
} BWLANPacket;

static inline void BWLANWriteWord(uint8_t *out, uint32_t value) {
    out[0]=(uint8_t)(value>>24); out[1]=(uint8_t)(value>>16);
    out[2]=(uint8_t)(value>>8); out[3]=(uint8_t)value;
}
static inline uint32_t BWLANReadWord(const uint8_t *in) {
    return ((uint32_t)in[0]<<24)|((uint32_t)in[1]<<16)|((uint32_t)in[2]<<8)|in[3];
}
static inline int BWLANValid(BWLANPacket p) {
    return isfinite(p.x)&&isfinite(p.y)&&isfinite(p.z)&&isfinite(p.pitch)&&
        isfinite(p.yaw)&&isfinite(p.roll)&&isfinite(p.leftWing)&&isfinite(p.rightWing)&&
        fabsf(p.x)<=1040 && fabsf(p.z)<=1040 && p.y>=-10 && p.y<=181 &&
        fabsf(p.pitch)<=3.15f && fabsf(p.yaw)<=3.15f && fabsf(p.roll)<=3.15f &&
        fabsf(p.leftWing)<=3.15f && fabsf(p.rightWing)<=3.15f;
}
static inline int BWLANEncode(BWLANPacket p, uint8_t out[BW_LAN_PACKET_BYTES]) {
    if(!BWLANValid(p)) return 0;
    BWLANWriteWord(out,0x42574C01u); // BWL, protocol v1
    BWLANWriteWord(out+4,p.sequence);
    const float v[8]={p.x,p.y,p.z,p.pitch,p.yaw,p.roll,p.leftWing,p.rightWing};
    for(size_t i=0;i<8;i++){uint32_t bits;memcpy(&bits,&v[i],4);BWLANWriteWord(out+8+4*i,bits);}
    return 1;
}
static inline int BWLANDecode(const void *data,size_t n,BWLANPacket *out) {
    if(!data||!out||n!=BW_LAN_PACKET_BYTES) return 0;
    const uint8_t *in=(const uint8_t*)data;
    if(BWLANReadWord(in)!=0x42574C01u) return 0;
    float v[8];for(size_t i=0;i<8;i++){uint32_t bits=BWLANReadWord(in+8+4*i);memcpy(&v[i],&bits,4);}
    BWLANPacket p={BWLANReadWord(in+4),v[0],v[1],v[2],v[3],v[4],v[5],v[6],v[7]};
    if(!BWLANValid(p))return 0;
    *out=p;return 1;
}
// Accept forward sequence numbers, including wraparound, but never stale ones.
static inline int BWLANNewer(uint32_t candidate,uint32_t last) {
    uint32_t delta=candidate-last;return delta!=0&&delta<0x80000000u;
}
static inline float BWLANAngleBlend(float old,float target,float alpha) {
    return old+remainderf(target-old,6.28318530718f)*alpha;
}
#endif
