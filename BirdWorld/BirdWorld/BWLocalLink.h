#import <Foundation/Foundation.h>
#import <MultipeerConnectivity/MultipeerConnectivity.h>
#import "BWLANPacket.h"

typedef NS_ENUM(NSInteger, BWLANState) { BWLANIdle, BWLANHosting, BWLANJoining, BWLANConnected };

@interface BWLocalLink : NSObject
@property(nonatomic,readonly) BWLANState state;
@property(nonatomic,readonly) NSString *peerName;
@property(nonatomic,readonly) NSString *failure;
@property(nonatomic,copy) void (^changed)(void);
@property(nonatomic,copy) void (^received)(BWLANPacket packet);
- (void)hostWithName:(NSString *)name;
- (MCBrowserViewController *)browserWithName:(NSString *)name;
- (void)sendPacket:(BWLANPacket)packet;
- (void)stop;
@end
