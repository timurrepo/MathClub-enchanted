#import "BWLocalLink.h"

static NSString * const BWService = @"bw-local-v1";
@interface BWLocalLink () <MCSessionDelegate,MCNearbyServiceAdvertiserDelegate>
@property(nonatomic) BWLANState state;
@property(nonatomic,copy) NSString *peerName;
@property(nonatomic,copy) NSString *failure;
@property(nonatomic,strong) MCSession *session;
@property(nonatomic,strong) MCNearbyServiceAdvertiser *advertiser;
@property(nonatomic,strong) MCPeerID *remote;
@property(nonatomic,strong) MCPeerID *pending;
@property(nonatomic) BOOL hosting;
@property(nonatomic) BOOL hasSequence;
@property(nonatomic) uint32_t lastSequence;
@end

@implementation BWLocalLink
- (void)notify {if(self.changed)self.changed();}
- (void)makeSession:(NSString *)name {
    [self stop];
    self.failure=nil;
    NSString *display=[name stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!display.length || [display lengthOfBytesUsingEncoding:NSUTF8StringEncoding]>48) display=@"Bird";
    // A short suffix distinguishes two players with identical local profiles.
    NSString *suffix=[[[NSUUID UUID] UUIDString] substringToIndex:4];
    MCPeerID *peer=[[MCPeerID alloc] initWithDisplayName:[NSString stringWithFormat:@"%@-%@",display,suffix]];
    self.session=[[MCSession alloc] initWithPeer:peer securityIdentity:nil encryptionPreference:MCEncryptionRequired];
    self.session.delegate=self;
}
- (void)hostWithName:(NSString *)name {
    [self makeSession:name];
    self.hosting=YES;self.state=BWLANHosting;
    self.advertiser=[[MCNearbyServiceAdvertiser alloc] initWithPeer:self.session.myPeerID discoveryInfo:@{@"protocol":@"1"} serviceType:BWService];
    self.advertiser.delegate=self;
    [self.advertiser startAdvertisingPeer];
    [self notify];
}
- (MCBrowserViewController *)browserWithName:(NSString *)name {
    [self makeSession:name];
    self.hosting=NO;self.state=BWLANJoining;
    MCBrowserViewController *browser=[[MCBrowserViewController alloc] initWithServiceType:BWService session:self.session];
    browser.minimumNumberOfPeers=2;browser.maximumNumberOfPeers=2;
    [self notify];
    return browser;
}
- (void)stop {
    MCNearbyServiceAdvertiser *advertiser=self.advertiser;
    MCSession *session=self.session;
    self.advertiser=nil;self.session=nil;
    advertiser.delegate=nil;[advertiser stopAdvertisingPeer];
    session.delegate=nil;[session disconnect];
    self.remote=nil;self.pending=nil;self.peerName=nil;
    self.hosting=NO;self.hasSequence=NO;self.failure=nil;self.state=BWLANIdle;
    [self notify];
}
- (void)advertiser:(MCNearbyServiceAdvertiser *)advertiser didReceiveInvitationFromPeer:(MCPeerID *)peerID withContext:(NSData *)context invitationHandler:(void (^)(BOOL,MCSession *))handler {
    dispatch_async(dispatch_get_main_queue(), ^{
        BOOL accept=(advertiser==self.advertiser&&self.session&&self.hosting&&!self.remote&&!self.pending&&self.session.connectedPeers.count==0);
        if(accept)self.pending=peerID;
        handler(accept,accept?self.session:nil);
        if(accept){
            // Release a stalled invitation so the room can be joined again.
            MCSession *attempt=self.session;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,20*NSEC_PER_SEC),dispatch_get_main_queue(), ^{
                if(attempt==self.session && [self.pending isEqual:peerID] && !self.remote)self.pending=nil;
            });
        }
    });
}
- (void)advertiser:(MCNearbyServiceAdvertiser *)advertiser didNotStartAdvertisingPeer:(NSError *)error {
    dispatch_async(dispatch_get_main_queue(), ^{
        if(advertiser!=self.advertiser)return;
        [self stop];self.failure=error.localizedDescription;[self notify];
    });
}
- (void)session:(MCSession *)session peer:(MCPeerID *)peerID didChangeState:(MCSessionState)state {
    dispatch_async(dispatch_get_main_queue(), ^{
        if(session!=self.session)return;
        if(state==MCSessionStateConnected){
            if(self.remote && ![self.remote isEqual:peerID]){[self stop];self.failure=@"Room supports two players.";[self notify];return;}
            self.remote=peerID;self.pending=nil;self.peerName=peerID.displayName;
            self.hasSequence=NO;self.state=BWLANConnected;
            [self.advertiser stopAdvertisingPeer];[self notify];
        }else if(state==MCSessionStateNotConnected){
            if([self.pending isEqual:peerID])self.pending=nil;
            if(![self.remote isEqual:peerID])return;
            self.remote=nil;self.peerName=nil;self.hasSequence=NO;
            if(self.hosting){self.state=BWLANHosting;[self.advertiser startAdvertisingPeer];[self notify];}
            else [self stop];
        }
    });
}
- (void)sendPacket:(BWLANPacket)packet {
    if(self.state!=BWLANConnected||!self.remote)return;
    uint8_t bytes[BW_LAN_PACKET_BYTES];
    if(!BWLANEncode(packet,bytes))return;
    NSData *data=[NSData dataWithBytes:bytes length:sizeof(bytes)];
    [self.session sendData:data toPeers:@[self.remote] withMode:MCSessionSendDataUnreliable error:nil];
}
- (void)session:(MCSession *)session didReceiveData:(NSData *)data fromPeer:(MCPeerID *)peerID {
    BWLANPacket packet;
    if(!BWLANDecode(data.bytes,data.length,&packet))return;
    dispatch_async(dispatch_get_main_queue(), ^{
        if(session!=self.session||self.state!=BWLANConnected||![self.remote isEqual:peerID])return;
        if(self.hasSequence && !BWLANNewer(packet.sequence,self.lastSequence))return;
        self.lastSequence=packet.sequence;self.hasSequence=YES;
        if(self.received)self.received(packet);
    });
}
- (void)session:(MCSession *)session didReceiveStream:(NSInputStream *)stream withName:(NSString *)name fromPeer:(MCPeerID *)peerID {[stream close];}
- (void)session:(MCSession *)session didStartReceivingResourceWithName:(NSString *)name fromPeer:(MCPeerID *)peerID withProgress:(NSProgress *)progress {[progress cancel];}
- (void)session:(MCSession *)session didFinishReceivingResourceWithName:(NSString *)name fromPeer:(MCPeerID *)peerID atURL:(NSURL *)url withError:(NSError *)error {}
@end
