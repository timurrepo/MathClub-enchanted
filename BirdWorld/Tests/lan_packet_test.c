#include "../BirdWorld/BWLANPacket.h"
#include <assert.h>
#include <stdio.h>

int main(void){
    BWLANPacket a={42, -1030.f, 179.5f, 1030.f, -.75f, 3.f, .5f, -.8f, .8f}, b;
    uint8_t bytes[BW_LAN_PACKET_BYTES];
    assert(BWLANEncode(a,bytes));assert(BWLANDecode(bytes,sizeof(bytes),&b));
    assert(b.sequence==42 && b.x==a.x && b.y==a.y && b.z==a.z && b.yaw==a.yaw && b.leftWing==a.leftWing);
    assert(!BWLANDecode(bytes,39,&b));assert(!BWLANDecode(bytes,41,&b));
    bytes[3]=2;assert(!BWLANDecode(bytes,40,&b));bytes[3]=1;
    BWLANWriteWord(bytes+8,0x7fc00000u);assert(!BWLANDecode(bytes,40,&b));
    a.y=200;assert(!BWLANEncode(a,bytes));a.y=1;a.x=1041;assert(!BWLANEncode(a,bytes));
    a.x=0;a.yaw=INFINITY;assert(!BWLANEncode(a,bytes));
    assert(BWLANNewer(0,UINT32_MAX)&&BWLANNewer(42,41)&&!BWLANNewer(41,42)&&!BWLANNewer(42,42));
    assert(fabsf(BWLANAngleBlend(3.13f,-3.13f,.5f)-3.14159f)<.001f);
    puts("LAN packet validation, byte order, sequence and interpolation: PASS");return 0;
}
