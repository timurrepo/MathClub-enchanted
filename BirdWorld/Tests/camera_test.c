#include "../BirdWorld/BWCamera.h"
#include <assert.h>
int main(void){BWCameraState s=BWCameraDefault();assert(s.mode==BWFollow);for(int i=1;i<5;i++){BWCameraNext(&s);assert(s.mode==i);}BWCameraNext(&s);assert(s.mode==BWFollow);BWCameraDrag(&s,100000,100000);assert(s.mode==BWFree&&s.elevation<=1.2f&&fabsf(s.azimuth)<=3.142f);BWCameraDrag(&s,0,-100000);assert(s.elevation>=-.22f);BWCameraNext(&s);assert(s.mode==BWFollow&&s.azimuth==0);return 0;}
