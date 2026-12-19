#ifndef BWCamera_h
#define BWCamera_h
#include <math.h>
/* Pure camera controller, no dependency on UIKit or GPU. Angles in radians. */
typedef enum { BWFollow, BWFront, BWSide, BWWide, BWFree } BWCameraMode;
typedef struct { BWCameraMode mode; float azimuth,elevation,distance; } BWCameraState;
static inline BWCameraState BWCameraDefault(void){return (BWCameraState){BWFollow,0,.36f,7.2f};}
static inline void BWCameraNext(BWCameraState *s){
    s->mode=(BWCameraMode)((s->mode+1)%5);
    switch(s->mode){
        case BWFollow: *s=BWCameraDefault();break;
        case BWFront: s->azimuth=3.14159265f;s->elevation=.28f;s->distance=7;break;
        case BWSide: s->azimuth=1.57079633f;s->elevation=.30f;s->distance=8;break;
        case BWWide: s->azimuth=.55f;s->elevation=.70f;s->distance=16;break;
        case BWFree: break;
    }
}
static inline void BWCameraDrag(BWCameraState *s,float dx,float dy){
    s->mode=BWFree;
    s->azimuth=remainderf(s->azimuth-dx*.008f,6.28318531f);
    s->elevation=fmaxf(-.22f,fminf(1.20f,s->elevation+dy*.006f));
}
#endif
