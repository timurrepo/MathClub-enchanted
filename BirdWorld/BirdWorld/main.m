#import <UIKit/UIKit.h>
#import <SceneKit/SceneKit.h>
#import <AVFoundation/AVFoundation.h>
#import <math.h>
#import <QuartzCore/QuartzCore.h>
#import <CommonCrypto/CommonDigest.h>
#import <Metal/Metal.h>
#import <stdatomic.h>
#import "BWCamera.h"
#import "BWLocalLink.h"
static BOOL BWIsRussian(void){static BOOL ru;static dispatch_once_t once;dispatch_once(&once, ^{NSString *lang=[[NSUserDefaults standardUserDefaults]stringForKey:@"BWLanguage"];if(!lang.length||[lang isEqualToString:@"system"])lang=[NSLocale preferredLanguages].firstObject;ru=[lang hasPrefix:@"ru"];});return ru;}
static NSString *BWText(NSString *key){if(!BWIsRussian())return key;static NSDictionary *strings;static dispatch_once_t once;dispatch_once(&once, ^{strings=@{
@"LOCAL":@"ПО СЕТИ",
@"Texture pack":@"Набор текстур",
@"Nature (adaptive)":@"Природа (авто)",
@"Classic (5.4)":@"Классика (5.4)",
@"Nature (compact)":@"Природа (экономия памяти)",
@"Texture changes apply after restarting. Compact uses smaller textures without changing the world or flight.":@"Текстуры изменятся после перезапуска. Экономный режим уменьшает размер текстур, не меняя мир и полёт.",
@"Plumage":@"Оперение",
@"Golden eagle":@"Беркут",
@"Snow feathers":@"Снежное оперение",
@"Dark feathers":@"Тёмное оперение",
@"Choose your bird’s appearance. Restart to apply.":@"Выберите окраску своей птицы. Применится после перезапуска.",

@"Local multiplayer":@"Локальный мультиплеер",
@"Host a room":@"Создать комнату",
@"Find a room":@"Найти комнату",
@"Leave room":@"Выйти из комнаты",
@"Meet at the nest":@"Встретиться у гнезда",
@"Connect both devices to the same Wi-Fi. Only your bird name and movement are shared; accounts and progress stay local.":@"Подключите оба устройства к одному Wi-Fi. Передаются только имя птицы и её движение; аккаунты и прогресс остаются локальными.",
@"Waiting for a friend…":@"Ожидаем друга…",
@"Searching for room…":@"Поиск комнаты…",
@"Friend connected":@"Друг подключён",
@"LAN: %@ • %.0f m":@"СЕТЬ: %@ • %.0f м",
@"LAN: %@ • waiting":@"СЕТЬ: %@ • ожидание",
@"LAN error":@"Ошибка сети",
@"Could not connect":@"Не удалось подключиться",
@"LAN: waiting":@"СЕТЬ: ожидание",
@"LAN: connecting":@"СЕТЬ: подключение",
@"Connection lost":@"Связь потеряна",

@"PAUSE":@"ПАУЗА",
@"CAMERA":@"КАМЕРА",
@"Camera: follow":@"Камера: сзади",
@"Camera: front":@"Камера: спереди",
@"Camera: side":@"Камера: сбоку",
@"Camera: wide":@"Камера: общий план",
@"Camera: free look":@"Камера: свободный обзор",
@"Frame rate":@"Частота кадров",
@"Automatic (60 / 120 FPS)":@"Авто (60 / 120 FPS)",
@"60 FPS":@"60 FPS",
@"120 FPS (ProMotion)":@"120 FPS (ProMotion)",
@"30 FPS (battery saver)":@"30 FPS (экономия заряда)",
@"Restart the game to apply.":@"Перезапустите игру для применения.",
@"FLAP":@"ВЗМАХ",
@"LAND":@"ПОСАДКА",
@"CALL":@"ЗОВ",
@"FORAGE":@"ПОИСК ЕДЫ",
@"STEER  /  PITCH":@"ПОВОРОТ / НАКЛОН",
@"MAP":@"КАРТА",
@"Dawn. You survived another night.":@"Рассвет. Вы пережили ещё одну ночь.",
@"Discovered %@. Supplies received.":@"Открыто поселение: %@. Получены припасы.",
@"A night hunter struck! Dive or seek a lantern.":@"Ночной охотник атакует! Ныряйте или ищите фонарь.",
@"BIRD WORLD\nKingdoms of the Sky":@"BIRD WORLD\nКоролевства неба",
@"Your flight begins here":@"Ваш полёт начинается здесь",
@"Bird name / account":@"Имя птицы / аккаунт",
@"Local password":@"Локальный пароль",
@"SIGN IN":@"ВОЙТИ",
@"CREATE":@"СОЗДАТЬ",
@"Offline profiles • Separate worlds • No server":@"Локальные профили • Отдельные миры • Без сервера",
@"Hide keyboard":@"Скрыть клавиатуру",
@"Name: 3–32 characters. Password: at least 4.":@"Имя: 3–32 символа. Пароль: не менее 4.",
@"This bird name already exists.":@"Такое имя уже занято.",
@"Unknown account or incorrect password.":@"Аккаунт не найден или неверный пароль.",
@"KINGDOMS OF THE SKY":@"КОРОЛЕВСТВА НЕБА",
@"Four settlements. One ancient migration route.\nExplore, trade, raise a family and survive the night.":@"Четыре поселения. Древний путь миграции.\nИсследуйте мир, торгуйте, создайте семью и переживите ночь.",
@"ATLAS • KINGDOMS OF THE SKY":@"АТЛАС • КОРОЛЕВСТВА НЕБА",
@"Close":@"Закрыть",
@"Reputation: %ld   Seeds: %ld\nMessages: %lu/4   Nights: %ld\n\n":@"Репутация: %ld   Семена: %ld\nПослания: %lu/4   Ночи: %ld\n\n",
@"%@ %@ — %.0fm\n":@"%@ %@ — %.0f м\n",
@"\nFind the four keepers and ask about quests. Return to a keeper after all replies. Trade seeds for supplies.":@"\nНайдите четырёх хранителей и спросите о заданиях. Вернитесь после получения всех ответов. Обменивайте семена на припасы.",
@"GRAPHICS":@"ГРАФИКА",
@"A life\nremembered":@"Память\nо жизни",
@"Into the\nWild":@"В дикую\nприроду",
@"Continue lineage":@"Продолжить род",
@"Continue journey":@"Продолжить путь",
@"Switch profile":@"Сменить профиль",
@"Graphics quality":@"Качество графики",
@"Applied the next time you launch Bird World. Ultra requires Metal; older devices use Legacy automatically.":@"Применяется при следующем запуске. Ультра требует Metal; старые устройства используют облегчённый режим.",
@"Automatic":@"Автоматически",
@"Legacy":@"Облегчённый",
@"Medium":@"Средний",
@"Ultra":@"Ультра",
@"Cancel":@"Отмена",
@"Your journey is saved on this device.":@"Ваш путь сохранён на этом устройстве.",
@"Land before searching for food.":@"Приземлитесь перед поиском еды.",
@"You found berries.":@"Вы нашли ягоды.",
@"You found a few seeds in the grass.":@"Вы нашли несколько семян в траве.",
@"Two eggs are resting in the nest.":@"В гнезде лежат два яйца.",
@"Your call echoes through the valley. Fly closer to another bird.":@"Ваш зов разносится по долине. Подлетите ближе к другой птице.",
@"Leave":@"Уйти",
@"Welcome, traveler. Ask about trade, quests or the night hunters.":@"Привет, путник. Спроси о торговле, заданиях или ночных охотниках.",
@"The winds carry stories. Ask about food, family, flight or a flock.":@"Ветер приносит истории. Спроси о еде, семье, полёте или стае.",
@"Talk to the bird…":@"Поговорить с птицей…",
@"Send":@"Отправить",
@"Listen to the wind. The valley has room for all of us.":@"Прислушайся к ветру. В долине хватит места всем.",
@"Five seeds accepted. Take these supplies and travel safely.":@"Пять семян приняты. Возьми припасы и доброго пути.",
@"Bring five seeds. I can exchange them for food and healing herbs.":@"Принеси пять семян. Я обменяю их на еду и целебные травы.",
@"Find a settlement keeper to join the migration route.":@"Найди хранителя поселения, чтобы начать путь миграции.",
@"The old migration route has fallen silent. Take our message to each keeper. Ask them about quests. Return to me after the four kingdoms answer.":@"Древний путь миграции затих. Передай наше послание каждому хранителю. Спроси их о заданиях. Возвращайся, когда ответят все четыре королевства.",
@"The message is accepted at %@. %lu of 4 kingdoms have answered.":@"Послание принято в поселении %@. Ответили %lu из 4 королевств.",
@"The kingdoms are united again. You are now a Skywarden. Carry our story into the next generation.":@"Королевства вновь едины. Теперь ты Хранитель неба. Передай нашу историю следующему поколению.",
@"Skywarden, our skies are open to you.":@"Хранитель неба, наши небеса открыты для тебя.",
@"Travel to another keeper. Our reply is already recorded.":@"Отправляйся к другому хранителю. Наш ответ уже записан.",
@"Night hunters follow isolated birds. Fly above them, or find refuge inside a lantern circle.":@"Ночные охотники преследуют одиноких птиц. Лети выше них или укройся в круге фонарей.",
@"Red berries grow close to the ground. Land and forage. Bring strength back to your wings.":@"Красные ягоды растут у земли. Приземлись и найди еду. Верни силу крыльям.",
@"We can raise a family together. Return to your original nest, land and forage there.":@"Мы можем создать семью. Вернись к своему первому гнезду, приземлись и найди там еду.",
@"First learn to feed yourself. Find two patches of berries.":@"Сначала научись добывать еду. Найди два участка с ягодами.",
@"Welcome to our flock. Find two patches of berries, then speak with me about a family.":@"Добро пожаловать в стаю. Найди два участка с ягодами, затем поговори со мной о семье.",
@"Dive to gain speed, spread your wings to glide, and flap to gain height. Avoid steep impacts.":@"Ныряй для набора скорости, расправляй крылья для планирования и взмахивай ими для набора высоты. Избегай сильных столкновений.",
@"\n\nYou: %@\n%@: %@":@"\n\nВы: %@\n%@: %@",
@"Deep water! Flap to take off.":@"Глубокая вода! Взмахните крыльями, чтобы взлететь.",
@"Your chicks have hatched!":@"Ваши птенцы вылупились!",
@"%.0fm   /   GEN %ld   /   %ld SEEDS":@"%.0f м / ПОК. %ld / СЕМЯН: %ld",
@"Find another bird and call to it.":@"Найдите другую птицу и позовите её.",
@"Find two berry patches and forage.":@"Найдите два участка с ягодами.",
@"Speak to a bird about starting a family.":@"Поговорите с птицей о создании семьи.",
@"Return to your nest. Forage and keep the eggs warm.":@"Вернитесь в гнездо. Ищите еду и согревайте яйца.",
@"Raise your young and explore the valley.":@"Растите птенцов и исследуйте долину.",
@"NIGHT – find shelter":@"НОЧЬ — ищите укрытие",
@"DAY":@"ДЕНЬ",
@"Skywarden":@"Хранитель неба",
@"Messages %lu/4":@"Послания %lu/4",
@"A LIFE REMEMBERED":@"ПАМЯТЬ О ЖИЗНИ",
@"Your young carry your story onward.":@"Ваши птенцы продолжат вашу историю.",
@"The valley awaits another bird. Begin a new life.":@"Долина ждёт другую птицу. Начните новую жизнь.",
@"Settings":@"Настройки",
@"Language":@"Язык",
@"System language":@"Язык системы",
@"English":@"Английский",
@"Russian":@"Русский",
@"Show FPS":@"Показывать FPS",
@"Hide FPS":@"Скрыть FPS",
@"FPS: —":@"FPS: —",
@"Language changes after restarting the game.":@"Язык изменится после перезапуска игры.",
@"OK":@"ОК",
@"Alderhaven":@"Ольховая гавань",
@"Frostwatch":@"Морозный дозор",
@"River Market":@"Речной рынок",
@"Ember Roost":@"Огненное гнездо",
@"Alder":@"Ольха",
@"Willow":@"Ива",
@"Ash":@"Ясень",
@"Kestrel":@"Пустельга",
@"Fern":@"Папоротник",
@"Cloud":@"Облако",
@"River":@"Река",
@"Lark":@"Жаворонок",
@"Night hunter":@"Ночной охотник",
@"Fledgling":@"Птенец",
@"Keeper of %@":@"Хранитель: %@"
};});return strings[key] ?: key;}
static NSString *BWName(NSString *name){if([name hasPrefix:@"Keeper of "])return [NSString stringWithFormat:BWText(@"Keeper of %@"),BWText([name substringFromIndex:10])];return BWText(name);}

static NSString *digest(NSString *s){NSData*d=[s dataUsingEncoding:NSUTF8StringEncoding];unsigned char h[CC_SHA256_DIGEST_LENGTH];CC_SHA256(d.bytes,(CC_LONG)d.length,h);NSMutableString*r=[NSMutableString string];for(int i=0;i<CC_SHA256_DIGEST_LENGTH;i++)[r appendFormat:@"%02x",h[i]];return r;}
static float clamp(float x,float a,float b){return fmaxf(a,fminf(b,x));}
static float rnd(void){return arc4random_uniform(10000)/10000.f;}
static float BWWorldRandom(uint32_t index,uint32_t channel){
    uint32_t n=(index+1u)*0x9e3779b9u+(channel+1u)*0x85ebca6bu;
    n^=n>>16;n*=0x7feb352du;n^=n>>15;n*=0x846ca68bu;n^=n>>16;
    return (n&0x00ffffffu)/16777216.f;
}
static float height(float x,float z){float r=hypotf(x,z);float ridge=powf(fabsf(sinf(x*.012f)*cosf(z*.013f)),3);float mountains=(48+42*sinf(x*.009f+z*.012f))*ridge;float rough=3*sinf(x*.065f+z*.033f)*cosf(z*.051f);return -2+12*sinf(x*.018f)*cosf(z*.015f)+8*cosf(z*.031f+x*.01f)+mountains+rough+fmaxf(0,r-1100)*.15f;}
static UIColor *rgb(float r,float g,float b){return [UIColor colorWithRed:r green:g blue:b alpha:1];}
static BOOL BWNaturePack=YES, BWCompactArt=YES;
static UIImage *BWArtImage(NSString *name){
    static NSDictionary *nature; static dispatch_once_t once;
    dispatch_once(&once, ^{nature=@{@"world":@"nature_world",@"terrain_detail":@"nature_detail",@"plumage":@"nature_feather",@"coat":@"nature_coat",@"bark":@"nature_bark",@"foliage":@"nature_foliage",@"granite":@"nature_granite"};});
    NSString *chosen=BWNaturePack?(nature[name] ?: name):name;
    NSBundle *bundle=[NSBundle mainBundle];
    NSString *path=nil;
    if(BWCompactArt)path=[bundle pathForResource:[chosen stringByAppendingString:@"_low"] ofType:@"png" inDirectory:@"Audio/Art"];
    if(!path)path=[bundle pathForResource:chosen ofType:@"png" inDirectory:@"Audio/Art"];
    if(!path && ![chosen isEqualToString:name]){
        if(BWCompactArt)path=[bundle pathForResource:[name stringByAppendingString:@"_low"] ofType:@"png" inDirectory:@"Audio/Art"];
        if(!path)path=[bundle pathForResource:name ofType:@"png" inDirectory:@"Audio/Art"];
    }
    return path?[UIImage imageWithContentsOfFile:path]:nil;
}
static SCNVector3 V(float x,float y,float z){return SCNVector3Make(x,y,z);}
static float dist(SCNVector3 a,SCNVector3 b){return hypotf(hypotf(a.x-b.x,a.z-b.z),a.y-b.y);}
static SCNNode *shape(SCNGeometry *g,UIColor *c,SCNVector3 p,SCNVector3 s){if([g isKindOfClass:[SCNSphere class]])((SCNSphere*)g).segmentCount=10;if([g isKindOfClass:[SCNCone class]])((SCNCone*)g).radialSegmentCount=8;if([g isKindOfClass:[SCNCylinder class]])((SCNCylinder*)g).radialSegmentCount=8;if([g isKindOfClass:[SCNCapsule class]])((SCNCapsule*)g).radialSegmentCount=8;g.firstMaterial.diffuse.contents=c;g.firstMaterial.lightingModelName=SCNLightingModelLambert;SCNNode*n=[SCNNode nodeWithGeometry:g];n.position=p;n.scale=s;return n;}
// A double-sided tapered feather surface, with camber and a pointed tip.
static SCNNode *feather(SCNVector3 a, SCNVector3 b, float width, UIColor *color) {
 SCNVector3 v[15], normals[15]; CGPoint uv[15]; uint16_t ix[48]; int k=0;
 float dx=b.x-a.x,dz=b.z-a.z,l=fmaxf(.001,hypotf(dx,dz));
 for(int j=0;j<5;j++){float t=j*.25f,w=width*(.18f+.82f*sinf(t*3.14159f))*(1-.85f*powf(t,6)); for(int q=0;q<3;q++){float u=q-1;int i=j*3+q;v[i]=V(a.x+dx*t-dz/l*w*u,a.y+(b.y-a.y)*t+.045f*sinf(t*3.14159f)*(1-u*u),a.z+dz*t+dx/l*w*u);uv[i]=CGPointMake(q*.5,t);normals[i]=V(0,1,0);}}
 for(int j=0;j<4;j++)for(int q=0;q<2;q++){int i=j*3+q;ix[k++]=i;ix[k++]=i+3;ix[k++]=i+1;ix[k++]=i+1;ix[k++]=i+3;ix[k++]=i+4;}
 SCNGeometry*g=[SCNGeometry geometryWithSources:@[[SCNGeometrySource geometrySourceWithVertices:v count:15],[SCNGeometrySource geometrySourceWithNormals:normals count:15],[SCNGeometrySource geometrySourceWithTextureCoordinates:uv count:15]] elements:@[[SCNGeometryElement geometryElementWithData:[NSData dataWithBytes:ix length:k*2] primitiveType:SCNGeometryPrimitiveTypeTriangles primitiveCount:k/3 bytesPerIndex:2]]];static UIImage *plumage;static dispatch_once_t featherOnce;dispatch_once(&featherOnce, ^{plumage=BWArtImage(@"plumage");});g.firstMaterial.diffuse.contents=plumage ?: color;if(plumage)g.firstMaterial.multiply.contents=color;g.firstMaterial.diffuse.mipFilter=SCNFilterModeLinear;g.firstMaterial.doubleSided=YES;g.firstMaterial.lightingModelName=SCNLightingModelLambert;return [SCNNode nodeWithGeometry:g];
}
static SCNNode *oval(float x,float y,float z,SCNVector3 p,UIColor*c,BOOL low){SCNSphere*g=[SCNSphere sphereWithRadius:1];g.segmentCount=low?12:24;g.firstMaterial.diffuse.contents=c;if(z>.30&&y>.20){static UIImage*coat;static dispatch_once_t once;dispatch_once(&once, ^{coat=BWArtImage(@"coat");});if(coat){g.firstMaterial.diffuse.contents=coat;g.firstMaterial.multiply.contents=c;g.firstMaterial.diffuse.mipFilter=SCNFilterModeLinear;}}g.firstMaterial.lightingModelName=SCNLightingModelLambert;SCNNode*n=[SCNNode nodeWithGeometry:g];n.scale=V(x,y,z);n.position=p;return n;}
@interface Bird : NSObject
@property(nonatomic,strong) SCNNode *node,*left,*right;
@property(nonatomic,copy) NSString *name;
@property float phase,angle,age,health;
@end
@implementation Bird
@end
@interface HUDView : UIView
@end
@implementation HUDView
- (UIView*)hitTest:(CGPoint)p withEvent:(UIEvent*)e {UIView*v=[super hitTest:p withEvent:e];return v==self?nil:v;}
@end
@interface Game : UIViewController<UITextFieldDelegate, SCNSceneRendererDelegate, MCBrowserViewControllerDelegate>
@end
@implementation Game {
 UILabel *steerLabel; UIView *steerRing; CGFloat keyboardTop; BOOL mapOpen; UILabel *fpsLabel; atomic_uint renderedFrames; CFTimeInterval fpsSample; SCNView *world; SCNScene *scene; SCNNode *camera,*sun,*nest,*ambient; Bird *player; NSMutableArray *birds,*food,*trees,*chicks; UILabel *hud,*story,*hint; UIView *healthFill,*energyFill,*foodFill; UIView *menu,*dialog; UITextField *chat; UITextView *log; CADisplayLink *clock; AVAudioPlayer *ambience,*call; float yaw,pitch,speed,vy,energy,hunger,hp,age,elapsed,eggTime,turn,climb,flapTime; NSInteger stage,eggs,generation,meals; BOOL flying,paused,dead,partner; CFTimeInterval last; CGPoint origin; UITouch *steerTouch,*lookTouch; CGPoint lookLast; BWCameraState cameraState; UIButton *cameraButton; Bird *talking; NSString *profile; UITextField *accountName,*accountPassword; NSMutableArray *villages,*hazards,*landmarks; NSMutableSet *visited; NSInteger seeds,reputation,deliveries,nightsSurvived; NSMutableSet *messages; BOOL migrationStarted,migrationComplete,nightWasActive; float nightClock,attackCooldown,worldTime; BOOL night; AVAudioPlayer *wildAudio; NSInteger soundRegion; UILabel *accountStatus; NSMutableDictionary *textureCache; UIView *gameHUD; NSMutableArray *sceneryChunks; float uiTimer, lightTimer, visibilityTimer, saveTimer; BOOL lowQuality,ultraQuality,metalRenderer; NSInteger frameTarget; float renderScale, maxRenderScale; CFTimeInterval perfSample; unsigned goodSamples, badSamples; SCNNode *birdTemplate,*treeTemplate; SCNMaterialProperty *waterWaves;
 BWLocalLink *lan; Bird *remoteBird; UILabel *lanLabel; UIButton *lanMenuButton;
 BWLANPacket remotePacket; BOOL remotePacketReady; CFTimeInterval remotePacketTime;
 float lanSendTimer; uint32_t lanSequence; NSString *remoteDisplayName; BWLANState oldLANState;
}
- (BOOL)prefersStatusBarHidden{return YES;}
- (UIInterfaceOrientationMask)supportedInterfaceOrientations{return UIInterfaceOrientationMaskLandscape;}
- (UILabel*)label:(CGRect)r size:(CGFloat)s {UILabel*l=[[UILabel alloc]initWithFrame:r];l.textColor=[UIColor whiteColor];l.font=[UIFont systemFontOfSize:s];l.numberOfLines=0;l.lineBreakMode=NSLineBreakByWordWrapping;l.adjustsFontSizeToFitWidth=YES;l.minimumScaleFactor=.75;l.shadowColor=[UIColor blackColor];l.shadowOffset=CGSizeMake(0,1);return l;}
- (UIButton*)button:(NSString*)title frame:(CGRect)r action:(SEL)a parent:(UIView*)p {UIButton*b=[UIButton buttonWithType:UIButtonTypeSystem];b.frame=r;[b setTitle:title forState:UIControlStateNormal];[b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];b.titleLabel.font=[UIFont fontWithName:@"AvenirNext-DemiBold" size:12];b.titleLabel.adjustsFontSizeToFitWidth=YES;b.titleLabel.minimumScaleFactor=.65;b.titleLabel.numberOfLines=2;b.titleLabel.textAlignment=NSTextAlignmentCenter;b.backgroundColor=rgb(.09,.16,.17);b.layer.cornerRadius=5;b.layer.borderWidth=1;b.layer.borderColor=rgb(.32,.43,.40).CGColor;[b addTarget:self action:a forControlEvents:UIControlEventTouchUpInside];[p addSubview:b];return b;}
- (Bird*)bird:(NSString*)name color:(UIColor*)c position:(SCNVector3)p {
 Bird*b=[Bird new];b.name=name;b.health=100;b.phase=rnd()*6.28;
 if(birdTemplate){b.node=[birdTemplate clone];b.left=[b.node childNodeWithName:@"leftWing" recursively:NO];b.right=[b.node childNodeWithName:@"rightWing" recursively:NO];}
 else {b.node=[SCNNode node];SCNNode*body=[SCNNode node];UIColor*dark=rgb(.15,.105,.065),*gold=rgb(.52,.35,.16),*brown=rgb(.30,.20,.11);
 [body addChildNode:oval(.32,.36,.84,V(0,0,.05),brown,lowQuality)];[body addChildNode:oval(.28,.30,.44,V(0,.10,-.53),gold,lowQuality)];[body addChildNode:oval(.23,.25,.34,V(0,.23,-.83),gold,lowQuality)];
 SCNNode*beak=oval(.13,.12,.24,V(0,.15,-1.12),rgb(.63,.49,.23),lowQuality);[body addChildNode:beak];SCNNode*hook=oval(.075,.12,.13,V(0,.07,-1.27),dark,lowQuality);hook.eulerAngles=V(.35,0,0);[body addChildNode:hook];
 for(int side=-1;side<=1;side+=2){[body addChildNode:oval(.065,.067,.067,V(side*.205,.28,-.91),rgb(.72,.49,.12),YES)];[body addChildNode:oval(.032,.037,.037,V(side*.25,.28,-.925),[UIColor blackColor],YES)];[body addChildNode:oval(.085,.11,.26,V(side*.15,-.26,.38),gold,YES)];}
 for(int i=0;i<7;i++){float x=(i-3)*.075;[body addChildNode:feather(V(x*.35,-.07,.59),V(x*1.9,-.08,1.55-fabsf(x)*.7),.085,dark)];}
 [b.node addChildNode:[body flattenedClone]];
 for(int side=-1;side<=1;side+=2){SCNNode*w=[SCNNode node];w.name=side<0?@"leftWing":@"rightWing";w.position=V(side*.25,.025,-.09);[b.node addChildNode:w];if(side<0)b.left=w;else b.right=w;SCNNode*mesh=[SCNNode node];
 [mesh addChildNode:oval(.77,.095,.34,V(side*.62,0,.06),brown,lowQuality)];[mesh addChildNode:oval(.56,.055,.23,V(side*1.48,-.025,.13),brown,lowQuality)];
 int n=lowQuality?7:11;for(int j=0;j<n;j++){float t=(float)j/(n-1),x=.27+1.6*t;float tipX=x+.38+.31*t,tipZ=.80+.28*sinf(t*3.14)-.43*t;UIColor*fc=j%3==0?rgb(.25,.17,.09):dark;[mesh addChildNode:feather(V(side*x,.025,.07+.10*t),V(side*tipX,-.045,tipZ),.14-.045*t,fc)];}
 for(int j=0;j<(lowQuality?4:8);j++){float t=j/(float)(lowQuality?3:7);[mesh addChildNode:feather(V(side*(.27+1.35*t),.07,-.14+.08*t),V(side*(.56+1.45*t),.055,.43),.13,rgb(.39+.05*(j%2),.27,.14))];}
 [w addChildNode:[mesh flattenedClone]];}
 birdTemplate=[b.node clone];}
 b.node.position=p;
 if([name isEqualToString:@"You"]){NSInteger skin=[[NSUserDefaults standardUserDefaults]integerForKey:@"BWSkin"];
    if(skin==1 || skin==2){[b.node enumerateChildNodesUsingBlock:^(SCNNode *node, BOOL *stop){
        if(!node.geometry)return; SCNGeometry *geo=[node.geometry copy]; NSMutableArray *materials=[NSMutableArray array];
        for(SCNMaterial *material in geo.materials){SCNMaterial *copy=[material copy]; if([copy.diffuse.contents isKindOfClass:[UIImage class]]){UIColor *original=[copy.multiply.contents isKindOfClass:[UIColor class]]?copy.multiply.contents:nil;CGFloat rr=.4,gg=.3,bb=.2,aa=1;if(original)[original getRed:&rr green:&gg blue:&bb alpha:&aa];float l=clamp((rr+gg+bb)/3.0f,.08,.85);copy.multiply.contents=skin==1?rgb(.65+l*.35,.70+l*.28,.74+l*.25):rgb(.11+l*.24,.13+l*.22,.17+l*.23);} [materials addObject:copy];}
        geo.materials=materials;node.geometry=geo;
    }];}
 }
 if([name hasPrefix:@"Night"]){b.node.scale=V(1.65,1.65,1.65);}[scene.rootNode addChildNode:b.node];return b;
}
- (void)terrain {
 const int tiles=8, N=lowQuality?17:(ultraQuality?33:25); const float span=2080.0f/tiles;
 SCNMaterial *m=[SCNMaterial material];m.diffuse.contents=[self texture:@"world"] ?: rgb(.28,.43,.22);m.lightingModelName=SCNLightingModelLambert;
 m.diffuse.minificationFilter=SCNFilterModeLinear;m.diffuse.mipFilter=SCNFilterModeLinear;
 if(!lowQuality){UIImage *detail=[self texture:@"terrain_detail"];if(detail){m.multiply.contents=detail;m.multiply.wrapS=SCNWrapModeRepeat;m.multiply.wrapT=SCNWrapModeRepeat;m.multiply.mipFilter=SCNFilterModeLinear;m.multiply.contentsTransform=SCNMatrix4MakeScale(ultraQuality?72:40,ultraQuality?72:40,1);m.multiply.intensity=BWNaturePack?.48:.8;}}
 if(ultraQuality){m.normal.contents=[self texture:@"terrain_normal"];m.normal.wrapS=SCNWrapModeRepeat;m.normal.wrapT=SCNWrapModeRepeat;m.normal.contentsTransform=SCNMatrix4MakeScale(72,72,1);m.normal.intensity=.45;}
 for(int tz=0;tz<tiles;tz++)for(int tx=0;tx<tiles;tx++){
 int count=N*N;SCNVector3 *v=calloc(count,sizeof(SCNVector3)),*norm=calloc(count,sizeof(SCNVector3));CGPoint *uv=calloc(count,sizeof(CGPoint));uint16_t *idx=calloc((N-1)*(N-1)*6,sizeof(uint16_t));float ox=-1040+tx*span,oz=-1040+tz*span;
 for(int z=0;z<N;z++)for(int x=0;x<N;x++){float lx=x*span/(N-1),lz=z*span/(N-1),a=ox+lx,b=oz+lz;int i=z*N+x;v[i]=V(lx,height(a,b),lz);float dx=(height(a+1,b)-height(a-1,b))*.5,dz=(height(a,b+1)-height(a,b-1))*.5,l=sqrtf(dx*dx+1+dz*dz);norm[i]=V(-dx/l,1/l,-dz/l);uv[i]=CGPointMake((a+1040)/2080,(b+1040)/2080);}
 int k=0;for(int z=0;z<N-1;z++)for(int x=0;x<N-1;x++){int a=z*N+x;idx[k++]=a;idx[k++]=a+N;idx[k++]=a+1;idx[k++]=a+1;idx[k++]=a+N;idx[k++]=a+N+1;}
 SCNGeometry *g=[SCNGeometry geometryWithSources:@[[SCNGeometrySource geometrySourceWithVertices:v count:count],[SCNGeometrySource geometrySourceWithNormals:norm count:count],[SCNGeometrySource geometrySourceWithTextureCoordinates:uv count:count]] elements:@[[SCNGeometryElement geometryElementWithData:[NSData dataWithBytes:idx length:k*2] primitiveType:SCNGeometryPrimitiveTypeTriangles primitiveCount:k/3 bytesPerIndex:2]]];g.materials=@[m];SCNNode *n=[SCNNode nodeWithGeometry:g];n.position=V(ox,0,oz);[scene.rootNode addChildNode:n];free(v);free(norm);free(uv);free(idx);
 }
}
- (void)batchTrees {sceneryChunks=[NSMutableArray array];NSMutableDictionary *cells=[NSMutableDictionary dictionary];for(SCNNode*t in trees){if(t.geometry||!t.childNodes.count)continue;int x=(int)floorf(t.position.x/100),z=(int)floorf(t.position.z/100);NSString*k=[NSString stringWithFormat:@"%d:%d",x,z];SCNNode*c=cells[k];if(!c){c=[SCNNode node];c.position=V(x*100+50,0,z*100+50);cells[k]=c;}SCNNode*n=[t clone];n.position=V(t.position.x-c.position.x,t.position.y,t.position.z-c.position.z);[c addChildNode:n];[t removeFromParentNode];}for(SCNNode*c in cells.allValues){SCNNode*f=[c flattenedClone];f.position=c.position;[scene.rootNode addChildNode:f];[sceneryChunks addObject:f];}[self updateVisibility];}
- (void)updateVisibility {SCNVector3 p=player.node.position;for(SCNNode*c in sceneryChunks)c.hidden=hypotf(c.position.x-p.x,c.position.z-p.z)>(lowQuality?220:(ultraQuality?620:360));for(Bird*b in birds)b.node.hidden=dist(b.node.position,p)>(lowQuality?160:330);}
- (void)build {scene=[SCNScene scene];world.scene=scene;scene.background.contents=rgb(.43,.60,.68);scene.fogStartDistance=100;scene.fogEndDistance=lowQuality?260:(ultraQuality?650:420);scene.fogColor=rgb(.43,.60,.68);[self terrain];SCNNode*a=[SCNNode node];ambient=a;a.light=[SCNLight light];a.light.type=SCNLightTypeAmbient;a.light.color=rgb(.56,.62,.7);[scene.rootNode addChildNode:a];sun=[SCNNode node];sun.light=[SCNLight light];sun.light.type=SCNLightTypeDirectional;sun.light.color=rgb(1,.91,.72);sun.eulerAngles=V(-.75,-.5,0);[scene.rootNode addChildNode:sun];SCNNode*water=shape([SCNPlane planeWithWidth:2080 height:2080],rgb(.12,.31,.38),V(0,0,0),V(1,1,1));water.geometry.firstMaterial.lightingModelName=lowQuality?SCNLightingModelLambert:SCNLightingModelBlinn;water.geometry.firstMaterial.specular.contents=rgb(.45,.58,.62);water.geometry.firstMaterial.shininess=.65;
 if(BWNaturePack){UIImage *waterArt=[self texture:@"nature_water"];if(waterArt){SCNMaterialProperty *prop=water.geometry.firstMaterial.diffuse;prop.contents=waterArt;prop.wrapS=SCNWrapModeRepeat;prop.wrapT=SCNWrapModeRepeat;prop.mipFilter=SCNFilterModeLinear;prop.contentsTransform=SCNMatrix4MakeScale(100,100,1);waterWaves=prop;}}
 if(!lowQuality){water.geometry.firstMaterial.normal.contents=[self texture:@"water_normal"];water.geometry.firstMaterial.normal.wrapS=SCNWrapModeRepeat;water.geometry.firstMaterial.normal.wrapT=SCNWrapModeRepeat;water.geometry.firstMaterial.normal.contentsTransform=SCNMatrix4MakeScale(150,150,1);water.geometry.firstMaterial.normal.intensity=.28;}water.eulerAngles=V(-M_PI_2,0,0);[scene.rootNode addChildNode:water];trees=[NSMutableArray array];food=[NSMutableArray array];birds=[NSMutableArray array];chicks=[NSMutableArray array];for(int i=0;i<(lowQuality?220:380);i++){float x=(BWWorldRandom(i,0)-.5)*1900,z=(BWWorldRandom(i,1)-.5)*1900;if(i<70){x=(BWWorldRandom(i,0)-.5)*330;z=(BWWorldRandom(i,1)-.5)*330;}float y=height(x,z);if(y<2||y>50||hypotf(x,z)<15)continue;SCNNode*t=[SCNNode node];t.position=V(x,y,z);float h=3+BWWorldRandom(i,2)*5;if(!treeTemplate){SCNNode*tr=[SCNNode node];SCNNode*trunk=shape([SCNCylinder cylinderWithRadius:.18 height:5.8],rgb(.27,.18,.10),V(0,2.9,0),V(1,1,1));trunk.geometry.firstMaterial.diffuse.contents=[self texture:@"bark"] ?: rgb(.27,.18,.10);[tr addChildNode:trunk];for(int tier=0;tier<(lowQuality?3:5);tier++){float y=1.8+tier*.72,r=1.65-tier*.23;int branches=lowQuality?4:7;for(int j=0;j<branches;j++){float a=j*6.283/branches+tier*.77;SCNNode*leaf=shape([SCNCone coneWithTopRadius:0 bottomRadius:.48 height:r*1.5],rgb(.09+.02*(j%3),.20+.025*tier,.11),V(cosf(a)*r*.46,y,sinf(a)*r*.46),V(1,1,1));leaf.geometry.firstMaterial.diffuse.contents=[self texture:@"foliage"] ?: rgb(.12,.25,.13);leaf.geometry.firstMaterial.diffuse.mipFilter=SCNFilterModeLinear;leaf.scale=V(1.0,.85+ .17*sinf(j*2.4+tier),.72);leaf.eulerAngles=V(sinf(a)*1.0,0,-cosf(a)*1.0);[tr addChildNode:leaf];}}treeTemplate=[tr flattenedClone];}SCNNode*tree=[treeTemplate clone];tree.scale=V(h/6,h/6,h/6);tree.eulerAngles=V(0,BWWorldRandom(i,3)*6.28,0);[t addChildNode:tree];[scene.rootNode addChildNode:t];[trees addObject:t];}for(int i=0;i<80;i++){float x=(BWWorldRandom(i,4)-.5)*1900,z=(BWWorldRandom(i,5)-.5)*1900;if(i<12){x=(BWWorldRandom(i,4)-.5)*65;z=(BWWorldRandom(i,5)-.5)*65;}float y=height(x,z);if(y<1)continue;SCNNode*f=shape([SCNSphere sphereWithRadius:.42],rgb(.65,.20,.11),V(x,y+.55,z),V(1,1,1));[scene.rootNode addChildNode:f];[food addObject:f];}nest=[SCNNode node];nest.position=V(0,height(0,0)+.4,0);for(int i=0;i<18;i++){float a=i*6.283/18;SCNNode*t=shape([SCNCapsule capsuleWithCapRadius:.12 height:2],rgb(.39,.25,.13),V(cosf(a)*1.25,0,sinf(a)*1.25),V(1,1,1));t.eulerAngles=V(M_PI_2,a,0);[nest addChildNode:t];}[scene.rootNode addChildNode:nest];player=[self bird:@"You" color:rgb(.31,.23,.14) position:V(0,height(0,0)+1,0)];NSArray*names=@[@"Alder",@"Willow",@"Ash",@"Kestrel",@"Fern",@"Cloud",@"River",@"Lark"];for(int i=0;i<(lowQuality?8:12);i++){float a=i*.55,r=12+i*15,x=cosf(a)*r,z=sinf(a)*r;Bird*b=[self bird:names[i%8] color:rgb(.35+rnd()*.25,.3,.22) position:V(x,fmaxf(4,height(x,z))+9,z)];b.angle=a;[birds addObject:b];}camera=[SCNNode node];camera.camera=[SCNCamera camera];camera.camera.zFar=lowQuality?300:(ultraQuality?720:480);camera.camera.zNear=.2;[scene.rootNode addChildNode:camera];world.pointOfView=camera;SCNVector3 start=player.node.position;camera.position=V(start.x,start.y+5,start.z+12);camera.eulerAngles=V(-.2,0,0);[self buildCivilization];[self batchTrees];}
- (void)viewDidLoad {[super viewDidLoad];self.view.backgroundColor=[UIColor blackColor];BOOL metal=MTLCreateSystemDefaultDevice()!=nil;metalRenderer=metal;unsigned long long ram=[NSProcessInfo processInfo].physicalMemory;NSInteger quality=[[NSUserDefaults standardUserDefaults]integerForKey:@"BWGraphics"];lowQuality=!metal||quality==1||(quality==0&&ram<3000000000ULL);ultraQuality=metal&&!lowQuality&&(quality==3||(quality==0&&ram>=5500000000ULL));NSInteger art=[[NSUserDefaults standardUserDefaults]integerForKey:@"BWTexturePack"];BWNaturePack=(art!=1);BWCompactArt=lowQuality||art==2||(!ultraQuality&&ram<4000000000ULL);world=[[SCNView alloc]initWithFrame:self.view.bounds options:@{SCNPreferredRenderingAPIKey:@(metal?SCNRenderingAPIMetal:SCNRenderingAPIOpenGLES2)}];atomic_init(&renderedFrames,0);world.delegate=self;world.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;NSInteger displayMax=60;if(@available(iOS 10.3,*)){displayMax=MAX(30,[UIScreen mainScreen].maximumFramesPerSecond);}frameTarget=MIN(120,displayMax);NSInteger requestedFPS=[[NSUserDefaults standardUserDefaults]integerForKey:@"BWFrameTarget"];if(requestedFPS==30||requestedFPS==60||requestedFPS==120)frameTarget=MIN(frameTarget,requestedFPS);world.preferredFramesPerSecond=frameTarget;world.playing=YES;world.antialiasingMode=ultraQuality?SCNAntialiasingModeMultisampling2X:SCNAntialiasingModeNone;maxRenderScale=lowQuality?1:(ultraQuality?MIN(2.0,[UIScreen mainScreen].scale):1.25);if(UI_USER_INTERFACE_IDIOM()==UIUserInterfaceIdiomPad){CGSize z=self.view.bounds.size;double pixels=MAX(1,z.width*z.height);double budget=ultraQuality?2600000:1500000;maxRenderScale=MIN(maxRenderScale,sqrt(budget/pixels));maxRenderScale=MAX(.75,maxRenderScale);}renderScale=maxRenderScale;world.contentScaleFactor=renderScale;world.autoenablesDefaultLighting=NO;[self.view addSubview:world];[self build];float w=self.view.bounds.size.width,h=self.view.bounds.size.height;gameHUD=[[HUDView alloc]initWithFrame:self.view.bounds];gameHUD.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;[self.view addSubview:gameHUD];fpsLabel=[self label:CGRectMake(w-88,50,78,22) size:11];fpsLabel.textAlignment=NSTextAlignmentCenter;fpsLabel.backgroundColor=[UIColor colorWithWhite:0 alpha:.6];fpsLabel.layer.cornerRadius=4;fpsLabel.clipsToBounds=YES;fpsLabel.autoresizingMask=UIViewAutoresizingFlexibleLeftMargin;fpsLabel.hidden=![[NSUserDefaults standardUserDefaults]boolForKey:@"BWShowFPS"];fpsLabel.text=@"FPS: —";[gameHUD addSubview:fpsLabel];
lanLabel=[self label:CGRectZero size:11];lanLabel.textAlignment=NSTextAlignmentRight;lanLabel.hidden=YES;
lanLabel.textColor=rgb(.65,.95,1);lanLabel.backgroundColor=[UIColor colorWithWhite:0 alpha:.55];lanLabel.layer.cornerRadius=4;lanLabel.clipsToBounds=YES;[gameHUD addSubview:lanLabel];[self configureLAN];
hud=[self label:CGRectMake(16,8,w-190,35) size:11];story=[self label:CGRectMake(16,43,w-32,45) size:12];hint=[self label:CGRectMake(w*.25,h-75,w*.5,48) size:13];hint.textAlignment=NSTextAlignmentCenter;hint.autoresizingMask=UIViewAutoresizingFlexibleTopMargin|UIViewAutoresizingFlexibleLeftMargin|UIViewAutoresizingFlexibleRightMargin;hud.frame=CGRectMake(16,8,MAX(100,w-286),18);hud.font=[UIFont fontWithName:@"AvenirNext-DemiBold" size:10];[gameHUD addSubview:hud];NSArray*barColors=@[rgb(.72,.32,.26),rgb(.79,.67,.34),rgb(.42,.67,.45)];for(int j=0;j<3;j++){UIView*track=[[UIView alloc]initWithFrame:CGRectMake(16+j*62,29,56,4)];track.backgroundColor=rgb(.11,.18,.18);track.layer.cornerRadius=2;track.clipsToBounds=YES;UIView*fill=[[UIView alloc]initWithFrame:track.bounds];fill.backgroundColor=barColors[j];[track addSubview:fill];[gameHUD addSubview:track];if(j==0)healthFill=fill;if(j==1)energyFill=fill;if(j==2)foodFill=fill;}story.frame=CGRectMake(16,39,w-190,34);story.textColor=rgb(.93,.88,.72);[gameHUD addSubview:story];[gameHUD addSubview:hint];UIButton *b=[self button:BWText(@"PAUSE") frame:CGRectMake(w-88,10,78,36) action:@selector(pauseGame) parent:gameHUD];b.autoresizingMask=UIViewAutoresizingFlexibleLeftMargin;NSArray*titles=@[BWText(@"FLAP"),BWText(@"LAND"),BWText(@"CALL"),BWText(@"FORAGE")];SEL actions[]={@selector(flap),@selector(land),@selector(converse),@selector(forage)};for(int i=0;i<4;i++){UIButton*b=[self button:titles[i] frame:CGRectMake(w-91-(i%2)*88,h-57-(i/2)*48,82,42) action:actions[i] parent:gameHUD];b.autoresizingMask=UIViewAutoresizingFlexibleLeftMargin|UIViewAutoresizingFlexibleTopMargin;}UILabel*control=[self label:CGRectMake(16,h-65,145,55) size:12];control.text=BWText(@"STEER  /  PITCH");control.textColor=rgb(.88,.90,.85);control.font=[UIFont fontWithName:@"AvenirNext-DemiBold" size:10];control.frame=CGRectMake(18,h-24,150,18);UIView*ring=[[UIView alloc]initWithFrame:CGRectMake(22,h-105,74,74)];ring.userInteractionEnabled=NO;ring.layer.cornerRadius=37;ring.layer.borderWidth=1;ring.layer.borderColor=[UIColor colorWithWhite:1 alpha:.45].CGColor;ring.backgroundColor=[UIColor colorWithWhite:0 alpha:.13];UIView*dot=[[UIView alloc]initWithFrame:CGRectMake(25,25,24,24)];dot.backgroundColor=[UIColor colorWithWhite:1 alpha:.35];dot.layer.cornerRadius=12;[ring addSubview:dot];ring.autoresizingMask=UIViewAutoresizingFlexibleTopMargin;[gameHUD addSubview:ring];control.autoresizingMask=UIViewAutoresizingFlexibleTopMargin;steerLabel=control;steerRing=ring;[gameHUD addSubview:control];[self button:BWText(@"MAP") frame:CGRectMake(w-176,10,78,36) action:@selector(openMap) parent:gameHUD].autoresizingMask=UIViewAutoresizingFlexibleLeftMargin;cameraState=BWCameraDefault();cameraButton=[self button:BWText(@"CAMERA") frame:CGRectMake(w-264,10,78,36) action:@selector(cycleCamera) parent:gameHUD];cameraButton.autoresizingMask=UIViewAutoresizingFlexibleLeftMargin;world.userInteractionEnabled=NO;self.view.multipleTouchEnabled=YES;energy=hunger=hp=100;generation=1;speed=10;[self loadSound];clock=[CADisplayLink displayLinkWithTarget:self selector:@selector(tick:)];if(@available(iOS 15.0,*)){clock.preferredFrameRateRange=CAFrameRateRangeMake(frameTarget,frameTarget,frameTarget);}else if(@available(iOS 10.0,*)){clock.preferredFramesPerSecond=frameTarget;}else{clock.frameInterval=MAX(1,60/frameTarget);}[clock addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];[[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(save) name:UIApplicationWillResignActiveNotification object:nil];[[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(lanBackground:) name:UIApplicationDidEnterBackgroundNotification object:nil];[[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardChanged:) name:UIKeyboardWillChangeFrameNotification object:nil];[[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardChanged:) name:UIKeyboardWillHideNotification object:nil];[self accountScreen];}

- (CGRect)usableRect {
    UIEdgeInsets insets=UIEdgeInsetsZero;
    if (@available(iOS 11.0,*)) insets=self.view.safeAreaInsets;
    CGRect r=UIEdgeInsetsInsetRect(self.view.bounds,insets);
    return CGRectInset(r,12,8);
}
- (void)keyboardChanged:(NSNotification*)note {
    if ([note.name isEqualToString:UIKeyboardWillHideNotification]) keyboardTop=0;
    else { CGRect screen=[note.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue]; CGRect local=[self.view convertRect:screen fromView:nil]; keyboardTop=CGRectIntersectsRect(local,self.view.bounds)?CGRectGetMinY(local):0; }
    [self.view setNeedsLayout];
    [UIView animateWithDuration:[note.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue] animations:^{[self.view layoutIfNeeded];}];
}
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect r=[self usableRect]; CGFloat x=CGRectGetMinX(r),y=CGRectGetMinY(r),w=r.size.width,h=r.size.height;
    if(w<240||h<140)return;
    BOOL pad=UI_USER_INTERFACE_IDIOM()==UIUserInterfaceIdiomPad;
    CGFloat b=pad?MAX(76,MIN(112,w*.15)):MAX(62,MIN(82,w*.16));
    CGFloat bh=pad?48:36,g=8,right=x+w,bottom=y+h;
    CGFloat leftWidth=MAX(80,w-3*(b+g)-8);
    hud.frame=CGRectMake(x,y,leftWidth,23);hud.font=[UIFont systemFontOfSize:pad?16:11 weight:UIFontWeightSemibold];
    story.frame=CGRectMake(x,y+40,w-12, pad?65:46);story.font=[UIFont systemFontOfSize:pad?17:12];
    fpsLabel.frame=CGRectMake(right-b,y+bh+g,b,24);fpsLabel.font=[UIFont systemFontOfSize:pad?15:11];
    lanLabel.frame=CGRectMake(right-2*b-g,y+(pad?110:90),2*b+g,32);lanLabel.font=[UIFont systemFontOfSize:pad?15:10];
    story.frame=CGRectMake(x,y+40,MAX(80,w-b-g),pad?65:46);
    NSArray *fills=@[healthFill,energyFill,foodFill];
    for(NSUInteger i=0;i<fills.count;i++){UIView*f=fills[i];f.superview.frame=CGRectMake(x+i*62,y+27,56,4);}
    CGFloat ring=pad?110:74;steerRing.frame=CGRectMake(x+6,bottom-ring-23,ring,ring);steerRing.layer.cornerRadius=ring/2;
    UIView*dot=steerRing.subviews.firstObject;dot.center=CGPointMake(ring/2,ring/2);
    steerLabel.frame=CGRectMake(x,bottom-20,ring+28,20);steerLabel.font=[UIFont systemFontOfSize:pad?13:10];
    hint.frame=CGRectMake(x+ring+16,bottom-84,MAX(60,w-ring-2*b-42),78);hint.font=[UIFont systemFontOfSize:pad?16:12];
    for(UIView*v in gameHUD.subviews){if(![v isKindOfClass:[UIButton class]])continue; UIButton*button=(UIButton*)v;button.titleLabel.font=[UIFont systemFontOfSize:pad?16:12 weight:UIFontWeightSemibold];NSArray*a=[button actionsForTarget:self forControlEvent:UIControlEventTouchUpInside];NSString*sel=a.firstObject;NSArray*top=@[@"pauseGame",@"openMap",@"cycleCamera"];NSArray*lower=@[@"flap",@"land",@"converse",@"forage"];NSUInteger i=[top indexOfObject:sel?:@""];if(i!=NSNotFound)button.frame=CGRectMake(right-b-i*(b+g),y,b,bh);else {i=[lower indexOfObject:sel?:@""];if(i!=NSNotFound)button.frame=CGRectMake(right-b-(i%2)*(b+g),bottom-bh-(i/2)*(bh+g),b,bh);}}
    if(menu.superview){menu.frame=self.view.bounds;CGFloat available=h;if(keyboardTop>y)available=MIN(h,keyboardTop-y-4);if(menu.tag==531 && menu.subviews.count>=9){NSArray<UIView*>*a=menu.subviews;CGFloat panelX=x+w*.42,pw=w*.58,sy=y+MAX(0,(available-280)/2);CGFloat step=MIN(44,MAX(24,(available-38)/6));a[0].frame=CGRectMake(0,0,panelX-10,self.view.bounds.size.height);a[1].frame=CGRectMake(x,y+8,panelX-x-20,MIN(110,h*.4));a[2].frame=CGRectMake(panelX,sy,pw,step);a[3].frame=CGRectMake(panelX,sy+step,pw,step-4);a[4].frame=CGRectMake(panelX,sy+2*step,pw,step-4);a[5].frame=CGRectMake(panelX,sy+3*step,pw*.49,step-4);a[6].frame=CGRectMake(panelX+pw*.51,sy+3*step,pw*.49,step-4);a[7].frame=CGRectMake(panelX,sy+4*step,pw,step*1.2);a[8].frame=CGRectMake(panelX,sy+5.25*step,pw*.49,step-4);if(a.count>9)a[9].frame=CGRectMake(panelX+pw*.51,sy+5.25*step,pw*.49,step-4);}
    else if(menu.tag==532&&menu.subviews.count>=3){NSArray<UIView*>*a=menu.subviews;CGFloat pw=w*.48;UIView*panel=a[1];a[0].frame=CGRectMake(x+pw,0,self.view.bounds.size.width-x-pw,self.view.bounds.size.height);panel.frame=CGRectMake(x,y,pw,h);a[2].frame=CGRectMake(right-110,y,110,40);if(a.count>3)a[3].frame=CGRectMake(MAX(x+pw+4,right-228),y,MIN(110,MAX(40,right-118-(x+pw+4))),40);NSArray<UIView*>*c=panel.subviews;if(c.count>=6){CGFloat margin=16,cw=pw-2*margin;c[0].frame=CGRectMake(margin,8,cw,22);c[1].frame=CGRectMake(margin,34,cw,h*.27);c[2].frame=CGRectMake(margin,h*.37,42,2);c[3].frame=CGRectMake(margin,h*.40,cw,h*.20);c[4].frame=CGRectMake(margin,h*.64,cw,MIN(50,h*.14));c[5].frame=CGRectMake(margin,h*.82,cw,MIN(46,h*.14));((UILabel*)c[1]).font=[UIFont fontWithName:@"Georgia-Bold" size:pad?42:28];((UILabel*)c[3]).font=[UIFont systemFontOfSize:pad?18:12];}}}
    if(dialog.superview){NSArray<UIView*>*a=dialog.subviews;if(mapOpen&&a.count>=8){dialog.frame=self.view.bounds;CGFloat side=MIN(h-54,w*.48);a[0].frame=CGRectMake(x,y,w-85,36);a[1].frame=CGRectMake(right-76,y,76,36);a[2].frame=CGRectMake(x,y+44,side,side);for(NSUInteger i=0;i<villages.count;i++){SCNNode*n=villages[i];a[3+i].frame=CGRectMake(x+(n.position.x+1040)/2080*side-8,y+44+(n.position.z+1040)/2080*side-8,20,20);}SCNVector3 p=player.node.position;a[3+villages.count].frame=CGRectMake(x+(p.x+1040)/2080*side-8,y+44+(p.z+1040)/2080*side-8,20,20);UILabel*report=(UILabel*)a.lastObject;report.frame=CGRectMake(x+side+14,y+44,w-side-14,h-44);report.font=[UIFont systemFontOfSize:pad?18:13];}
    else if(!mapOpen&&a.count>=5){CGFloat dh=keyboardTop>y?MIN(h,keyboardTop-y-4):h;CGFloat dw=MIN(w,720);dialog.frame=CGRectMake(x+(w-dw)/2,y,dw,MAX(110,dh));dh=dialog.bounds.size.height;a[0].frame=CGRectMake(12,8,dw-100,34);a[1].frame=CGRectMake(dw-82,8,70,34);a[2].frame=CGRectMake(12,46,dw-24,MAX(12,dh-96));a[3].frame=CGRectMake(12,dh-44,dw-94,36);a[4].frame=CGRectMake(dw-76,dh-44,64,36);log.font=[UIFont systemFontOfSize:pad?18:15];}}
}

- (UIImage*)texture:(NSString*)name {if(!textureCache)textureCache=[NSMutableDictionary dictionary];UIImage *cached=textureCache[name];if(cached)return cached;UIImage *image=BWArtImage(name);if(image)textureCache[name]=image;return image;}
- (SCNNode*)structure:(SCNGeometry*)g material:(NSString*)mat at:(SCNVector3)p {if([g isKindOfClass:[SCNCylinder class]])((SCNCylinder*)g).radialSegmentCount=12;if([g isKindOfClass:[SCNCone class]])((SCNCone*)g).radialSegmentCount=12;if([g isKindOfClass:[SCNSphere class]])((SCNSphere*)g).segmentCount=10;SCNNode*n=[SCNNode nodeWithGeometry:g];n.position=p;g.firstMaterial.lightingModelName=SCNLightingModelLambert;g.firstMaterial.diffuse.contents=[self texture:mat] ?: rgb(.42,.32,.20);[scene.rootNode addChildNode:n];return n;}
- (void)buildCivilization {villages=[NSMutableArray array];hazards=[NSMutableArray array];landmarks=[NSMutableArray array];visited=[NSMutableSet set];messages=[NSMutableSet set];NSArray*names=@[@"Alderhaven",@"Frostwatch",@"River Market",@"Ember Roost"];NSArray*coords=@[@[@65,@-65],@[@-610,@-490],@[@580,@-490],@[@-480,@650]];NSArray*materials=@[@"wood",@"slate",@"reed",@"sandstone"];for(int i=0;i<4;i++){float x=[coords[i][0]floatValue],z=[coords[i][1]floatValue],y=height(x,z);SCNNode*center=[SCNNode node];center.position=V(x,y+1,z);[scene.rootNode addChildNode:center];[villages addObject:center];[landmarks addObject:names[i]];for(int j=0;j<7;j++){float a=j*6.283/7,xx=x+cosf(a)*17,zz=z+sinf(a)*17,yy=height(xx,zz);SCNNode*base=[self structure:[SCNCylinder cylinderWithRadius:.6 height:8] material:@"bark" at:V(xx,yy+4,zz)];[trees addObject:base];[self structure:[SCNCylinder cylinderWithRadius:3 height:.65] material:materials[i] at:V(xx,yy+8,zz)];[self structure:[SCNCone coneWithTopRadius:0 bottomRadius:3.5 height:3] material:@"thatch" at:V(xx,yy+11,zz)];}SCNNode*altar=[self structure:[SCNCylinder cylinderWithRadius:5 height:.8] material:@"mosaic" at:V(x,y+.4,z)];altar.name=names[i];[self structure:[SCNCylinder cylinderWithRadius:.5 height:6] material:@"iron" at:V(x,y+3,z)];SCNNode*lamp=shape([SCNSphere sphereWithRadius:.75],rgb(1,.65,.22),V(x,y+6.2,z),V(1,1,1));lamp.geometry.firstMaterial.emission.contents=rgb(1,.45,.08);[scene.rootNode addChildNode:lamp];if(ultraQuality){lamp.light=[SCNLight light];lamp.light.type=SCNLightTypeOmni;lamp.light.color=rgb(1,.6,.25);lamp.light.attenuationEndDistance=25;}Bird*b=[self bird:[NSString stringWithFormat:@"Keeper of %@",names[i]] color:rgb(.64,.48,.24) position:V(x,y+12,z)];b.phase=i;b.angle=i;[birds addObject:b];}for(int i=0;i<(lowQuality?4:7);i++){float a=i*2.399,x=cosf(a)*250,z=sinf(a)*250;Bird*b=[self bird:@"Night hunter" color:rgb(.075,.065,.10) position:V(x,height(x,z)+15,z)];b.node.scale=V(1.7,1.7,1.7);b.node.hidden=YES;[hazards addObject:b];}for(int i=0;i<16;i++){float a=i*2.399,x=cosf(a)*(120+i*42),z=sinf(a)*(120+i*42);SCNNode*n=[self structure:[SCNSphere sphereWithRadius:4] material:(i%3==0?@"granite":i%3==1?@"moss":@"snow") at:V(x,height(x,z),z)];n.scale=V(1.7,.8,1.2);[trees addObject:n];}}
- (void)updateCivilization:(float)dt {SCNVector3 p=player.node.position;float cycle=fmodf(worldTime+40,240)/240;float light=clamp(.12+1.1*sinf(cycle*6.283),.12,1);night=light<.25;if(nightWasActive&&!night){nightsSurvived++;reputation+=2;hint.text=BWText(@"Dawn. You survived another night.");}nightWasActive=night;lightTimer+=dt;if(lightTimer>=.25){lightTimer=0;
 if(ultraQuality&&waterWaves){SCNMatrix4 t=SCNMatrix4MakeScale(100,100,1);t.m41=fmodf(worldTime*.018f,1);t.m42=fmodf(worldTime*.011f,1);waterWaves.contentsTransform=t;}
 UIColor*sky=rgb(.06+.47*light,.08+.64*light,.15+.68*light);scene.background.contents=sky;scene.fogColor=sky;ambient.light.color=rgb(.12+.44*light,.14+.48*light,.22+.48*light);sun.light.color=rgb(light,light*.91,light*.82);}BOOL safe=NO;for(NSUInteger i=0;i<villages.count;i++){SCNNode*v=villages[i];float d=dist(v.position,p);if(d<35){safe=YES;if(![visited containsObject:landmarks[i]]){[visited addObject:landmarks[i]];reputation+=10;seeds+=5;hint.text=[NSString stringWithFormat:BWText(@"Discovered %@. Supplies received."),BWName(landmarks[i])];}}}attackCooldown=fmaxf(0,attackCooldown-dt);for(Bird*b in hazards){b.node.hidden=!night;if(!night)continue;SCNVector3 q=b.node.position;float d=dist(q,p);if(d>180){q=V(p.x+cosf(b.phase)*100,p.y+12,p.z+sinf(b.phase)*100);}float a=atan2f(q.x-p.x,q.z-p.z);if(safe){a+=3.14159;}q.x-=sinf(a)*dt*19;q.z-=cosf(a)*dt*19;q.y+=(fmaxf(height(q.x,q.z)+4,p.y+1)-q.y)*dt*.8;b.node.position=q;b.node.eulerAngles=V(0,a,0);b.left.eulerAngles=V(0,0,sinf(worldTime*8+b.phase)*.7);b.right.eulerAngles=V(0,0,-sinf(worldTime*8+b.phase)*.7);if(!safe&&d<3&&attackCooldown<=0){hp-=15;attackCooldown=2;hint.text=BWText(@"A night hunter struck! Dive or seek a lantern.");}}NSInteger region=night?4:(p.x<-300?1:p.x>300?2:p.z>300?3:0);if(region!=soundRegion||!wildAudio){soundRegion=region;NSArray*n=@[@"valley",@"ridge",@"river",@"forest_edge",@"night"];NSURL*u=[[NSBundle mainBundle]URLForResource:n[region] withExtension:@"m4a" subdirectory:@"Audio/Soundscape"];[wildAudio stop];wildAudio=[[AVAudioPlayer alloc]initWithContentsOfURL:u error:nil];wildAudio.numberOfLoops=-1;wildAudio.volume=.42;[wildAudio play];}}
- (void)accountScreen {paused=YES;gameHUD.hidden=YES;world.playing=NO;world.hidden=YES;[menu removeFromSuperview];menu=[[UIView alloc]initWithFrame:self.view.bounds];menu.tag=531;menu.backgroundColor=rgb(.055,.10,.085);menu.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;[self.view addSubview:menu];CGFloat w=menu.bounds.size.width,h=menu.bounds.size.height;UIImageView*art=[[UIImageView alloc]initWithImage:[self texture:@"menu"]];art.frame=CGRectMake(0,0,w*.40,h);art.contentMode=UIViewContentModeScaleAspectFill;art.clipsToBounds=YES;[menu addSubview:art];UILabel*t=[self label:CGRectMake(12,20,w*.40-24,110) size:29];t.text=BWText(@"BIRD WORLD\nKingdoms of the Sky");t.font=[UIFont boldSystemFontOfSize:26];[menu addSubview:t];CGFloat x=w*.43,f=w*.54;UILabel*l=[self label:CGRectMake(x,8,f,32) size:20];l.text=BWText(@"Your flight begins here");[menu addSubview:l];accountName=[[UITextField alloc]initWithFrame:CGRectMake(x,46,f,38)];accountName.backgroundColor=rgb(.14,.22,.18);accountName.textColor=[UIColor whiteColor];accountName.attributedPlaceholder=[[NSAttributedString alloc]initWithString:BWText(@"Bird name / account") attributes:@{NSForegroundColorAttributeName:rgb(.65,.73,.66)}];accountName.borderStyle=UITextBorderStyleRoundedRect;accountName.autocapitalizationType=UITextAutocapitalizationTypeNone;accountName.delegate=self;accountName.returnKeyType=UIReturnKeyNext;[menu addSubview:accountName];accountPassword=[[UITextField alloc]initWithFrame:CGRectMake(x,90,f,38)];accountPassword.backgroundColor=rgb(.14,.22,.18);accountPassword.textColor=[UIColor whiteColor];accountPassword.attributedPlaceholder=[[NSAttributedString alloc]initWithString:BWText(@"Local password") attributes:@{NSForegroundColorAttributeName:rgb(.65,.73,.66)}];accountPassword.borderStyle=UITextBorderStyleRoundedRect;accountPassword.secureTextEntry=YES;accountPassword.delegate=self;accountPassword.returnKeyType=UIReturnKeyDone;[menu addSubview:accountPassword];[self button:BWText(@"SIGN IN") frame:CGRectMake(x,138,f*.48,38) action:@selector(signIn) parent:menu];[self button:BWText(@"CREATE") frame:CGRectMake(x+f*.52,138,f*.48,38) action:@selector(createAccount) parent:menu];accountStatus=[self label:CGRectMake(x,180,f,60) size:12];accountStatus.text=BWText(@"Offline profiles • Separate worlds • No server");[menu addSubview:accountStatus];[self button:BWText(@"Hide keyboard") frame:CGRectMake(x,242,f*.49,30) action:@selector(hideKeys) parent:menu];[self button:BWText(@"Settings") frame:CGRectMake(x+f*.51,242,f*.49,30) action:@selector(settings) parent:menu];[self.view setNeedsLayout];}
- (void)hideKeys {[self.view endEditing:YES];}
- (void)signIn {[self authenticate:NO];}
- (void)createAccount {[self authenticate:YES];}
- (void)authenticate:(BOOL)create {[self hideKeys];NSString*n=[[accountName.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]lowercaseString],*pw=accountPassword.text;if(n.length<3||n.length>32||pw.length<4){accountStatus.text=BWText(@"Name: 3–32 characters. Password: at least 4.");return;}NSUserDefaults*d=[NSUserDefaults standardUserDefaults];NSMutableDictionary*a=[[d dictionaryForKey:@"BWAccounts"]mutableCopy] ?: [NSMutableDictionary dictionary];NSDictionary*record=a[n];if(create){if(record){accountStatus.text=BWText(@"This bird name already exists.");return;}NSString*salt=[[NSUUID UUID]UUIDString];a[n]=@{@"salt":salt,@"hash":digest([salt stringByAppendingString:pw])};[d setObject:a forKey:@"BWAccounts"];}else if(!record||![record[@"hash"]isEqualToString:digest([record[@"salt"]stringByAppendingString:pw])]){accountStatus.text=BWText(@"Unknown account or incorrect password.");return;}profile=n;player.name=n;[self restore];[self showMenu:BWText(@"KINGDOMS OF THE SKY") subtitle:BWText(@"Four settlements. One ancient migration route.\nExplore, trade, raise a family and survive the night.")];}
- (void)signOut {[self stopLAN];[self save];profile=nil;[wildAudio stop];wildAudio=nil;[self build];hp=energy=hunger=100;age=elapsed=worldTime=eggTime=0;stage=eggs=meals=seeds=reputation=deliveries=nightsSurvived=0;migrationStarted=migrationComplete=nightWasActive=NO;generation=1;dead=partner=flying=NO;speed=vy=yaw=pitch=0;[self accountScreen];}
- (void)openMap {if(paused)return;mapOpen=YES;paused=YES;gameHUD.hidden=YES;world.playing=NO;dialog=[[UIView alloc]initWithFrame:self.view.bounds];dialog.backgroundColor=rgb(.065,.12,.10);[self.view addSubview:dialog];CGFloat w=dialog.bounds.size.width,h=dialog.bounds.size.height;UILabel*l=[self label:CGRectMake(16,8,w-100,35) size:22];l.text=BWText(@"ATLAS • KINGDOMS OF THE SKY");[dialog addSubview:l];[self button:BWText(@"Close") frame:CGRectMake(w-78,8,68,34) action:@selector(closeChat) parent:dialog];UIImageView*map=[[UIImageView alloc]initWithImage:[self texture:@"world"]];CGFloat side=MIN(h-55,w*.48);map.frame=CGRectMake(16,46,side,side);[dialog addSubview:map];for(NSUInteger i=0;i<villages.count;i++){SCNNode*n=villages[i];UILabel*pin=[self label:CGRectMake(16+(n.position.x+1040)/2080*side-8,46+(n.position.z+1040)/2080*side-8,20,20) size:15];pin.text=@"◆";[dialog addSubview:pin];}SCNVector3 p=player.node.position;UILabel*pin=[self label:CGRectMake(16+(p.x+1040)/2080*side-8,46+(p.z+1040)/2080*side-8,20,20) size:15];pin.textColor=[UIColor yellowColor];pin.text=@"●";[dialog addSubview:pin];NSMutableString*report=[NSMutableString stringWithFormat:BWText(@"Reputation: %ld   Seeds: %ld\nMessages: %lu/4   Nights: %ld\n\n"),(long)reputation,(long)seeds,(unsigned long)messages.count,(long)nightsSurvived];for(NSUInteger i=0;i<villages.count;i++){SCNNode*n=villages[i];[report appendFormat:BWText(@"%@ %@ — %.0fm\n"),[visited containsObject:landmarks[i]]?@"✓":@"○",BWName(landmarks[i]),dist(n.position,p)];}[report appendString:BWText(@"\nFind the four keepers and ask about quests. Return to a keeper after all replies. Trade seeds for supplies.")];l=[self label:CGRectMake(side+30,46,w-side-42,h-52) size:13];l.text=report;[dialog addSubview:l];[self.view setNeedsLayout];}
- (void)loadSound {NSURL*u=[[NSBundle mainBundle]URLForResource:@"call" withExtension:@"wav" subdirectory:@"Audio"];if(u){call=[[AVAudioPlayer alloc]initWithContentsOfURL:u error:nil];[call prepareToPlay];}}
- (void)showMenu:(NSString*)title subtitle:(NSString*)sub {paused=YES;gameHUD.hidden=YES;world.playing=NO;world.hidden=YES;[menu removeFromSuperview];menu=[[UIView alloc]initWithFrame:self.view.bounds];menu.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;menu.tag=532;menu.backgroundColor=rgb(.045,.085,.10);[self.view addSubview:menu];float w=menu.bounds.size.width,h=menu.bounds.size.height;UIImageView*art=[[UIImageView alloc]initWithImage:[self texture:@"menu"]];art.frame=CGRectMake(w*.43,0,w*.57,h);art.contentMode=UIViewContentModeScaleAspectFill;art.clipsToBounds=YES;[menu addSubview:art];UIView*panel=[[UIView alloc]initWithFrame:CGRectMake(0,0,w*.47,h)];panel.backgroundColor=rgb(.045,.085,.10);[menu addSubview:panel];[self button:BWText(@"Settings") frame:CGRectMake(w-122,12,110,32) action:@selector(settings) parent:menu];lanMenuButton=[self button:BWText(@"LOCAL") frame:CGRectMake(w-240,12,110,32) action:@selector(lanMenu) parent:menu];[self refreshLANMenu];CGFloat x=24,ww=w*.47-48;UILabel*k=[self label:CGRectMake(x,16,ww,20) size:10];k.textColor=rgb(.76,.66,.39);k.text=@"B I R D   W O R L D   /   6.0";[panel addSubview:k];UILabel*l=[self label:CGRectMake(x,36,ww,h*.28) size:30];l.font=[UIFont fontWithName:@"Georgia-Bold" size:MIN(30,w*.052)];l.text=dead?BWText(@"A life\nremembered"):BWText(@"Into the\nWild");[panel addSubview:l];UIView*rule=[[UIView alloc]initWithFrame:CGRectMake(x,h*.39,42,2)];rule.backgroundColor=rgb(.76,.66,.39);[panel addSubview:rule];l=[self label:CGRectMake(x,h*.42,ww,h*.18) size:12];l.textColor=rgb(.72,.79,.77);l.text=sub;[panel addSubview:l];UIButton*b=[self button:dead?BWText(@"Continue lineage"):BWText(@"Continue journey") frame:CGRectMake(x,h*.64,ww,38) action:@selector(resume) parent:panel];b.backgroundColor=rgb(.76,.66,.39);[b setTitleColor:rgb(.07,.12,.13) forState:UIControlStateNormal];[self button:BWText(@"Switch profile") frame:CGRectMake(x,h*.80,ww,32) action:@selector(signOut) parent:panel];[self.view setNeedsLayout];}

#pragma mark - Local flight room
- (void)configureLAN {
    lan=[BWLocalLink new];
    __weak Game *weakSelf=self;
    lan.changed=^{[weakSelf lanChanged];};
    lan.received=^(BWLANPacket packet){[weakSelf acceptRemotePacket:packet];};
}
- (void)refreshLANMenu {
    [lanMenuButton setTitle:lan.state==BWLANConnected?@"● LAN":(lan.state!=BWLANIdle?@"◌ LAN":BWText(@"LOCAL")) forState:UIControlStateNormal];
}
- (void)clearRemoteBird {
    [remoteBird.node removeFromParentNode];remoteBird=nil;
    remoteDisplayName=nil;remotePacketReady=NO;remotePacketTime=0;
}
- (void)lanChanged {
    if(lan.state!=BWLANConnected||![remoteDisplayName isEqualToString:lan.peerName])[self clearRemoteBird];
    if(lan.state==BWLANConnected && oldLANState!=BWLANConnected){
        lanSendTimer=.1f;hint.text=BWText(@"Friend connected");
    }else if(oldLANState==BWLANConnected&&lan.state!=BWLANConnected)hint.text=BWText(@"Connection lost");
    if(lan.failure.length)hint.text=[NSString stringWithFormat:@"%@: %@",BWText(@"LAN error"),lan.failure];
    oldLANState=lan.state;
    lanLabel.hidden=lan.state==BWLANIdle;
    [self refreshLANMenu];
    [self refreshLANHUD];
}
- (void)refreshLANHUD {
    if(lan.state==BWLANIdle){lanLabel.hidden=YES;return;}
    lanLabel.hidden=NO;
    if(lan.state==BWLANHosting){lanLabel.text=BWText(@"Waiting for a friend…");return;}
    if(lan.state==BWLANJoining){lanLabel.text=BWText(@"Searching for room…");return;}
    if(!remotePacketReady||CACurrentMediaTime()-remotePacketTime>2.5){
        lanLabel.text=[NSString stringWithFormat:BWText(@"LAN: %@ • waiting"),lan.peerName?:@"Bird"];return;
    }
    lanLabel.text=[NSString stringWithFormat:BWText(@"LAN: %@ • %.0f m"),lan.peerName?:@"Bird",dist(remoteBird.node.position,player.node.position)];
}
- (void)acceptRemotePacket:(BWLANPacket)packet {
    if(lan.state!=BWLANConnected)return;
    BOOL snap=!remotePacketReady||CACurrentMediaTime()-remotePacketTime>2.5;
    remotePacket=packet;remotePacketTime=CACurrentMediaTime();remotePacketReady=YES;
    if(!remoteBird){
        remoteDisplayName=[lan.peerName copy];
        remoteBird=[self bird:remoteDisplayName?:@"Friend" color:rgb(.35,.65,.85) position:V(packet.x,packet.y,packet.z)];
        SCNNode *marker=shape([SCNSphere sphereWithRadius:.20],rgb(.2,.85,1),V(0,1.3,0),V(1,1,1));
        marker.geometry.firstMaterial.lightingModelName=SCNLightingModelConstant;
        marker.geometry.firstMaterial.emission.contents=rgb(.1,.70,.95);
        [remoteBird.node addChildNode:marker];
        snap=YES;
    }
    if(snap){
        remoteBird.node.position=V(packet.x,packet.y,packet.z);
        remoteBird.node.eulerAngles=V(packet.pitch,packet.yaw,packet.roll);
        remoteBird.left.eulerAngles=V(0,0,packet.leftWing);remoteBird.right.eulerAngles=V(0,0,packet.rightWing);
    }
    remoteBird.node.hidden=NO;
}
- (void)tickLAN:(float)dt {
    if(lan.state!=BWLANConnected)return;
    lanSendTimer+=dt;
    if(lanSendTimer>=.10f){
        lanSendTimer=fmodf(lanSendTimer,.10f);
        SCNVector3 p=player.node.position,e=player.node.eulerAngles;
        BWLANPacket packet={++lanSequence,p.x,p.y,p.z,remainderf(e.x,6.2831853f),remainderf(e.y,6.2831853f),remainderf(e.z,6.2831853f),player.left.eulerAngles.z,player.right.eulerAngles.z};
        [lan sendPacket:packet];[self refreshLANHUD];
    }
    if(!remoteBird||!remotePacketReady)return;
    if(CACurrentMediaTime()-remotePacketTime>2.5){remoteBird.node.hidden=YES;return;}
    float a=1-expf(-12.f*dt);
    SCNVector3 q=remoteBird.node.position,e=remoteBird.node.eulerAngles;
    float distance=dist(q,V(remotePacket.x,remotePacket.y,remotePacket.z));
    if(distance>60)a=1; // reconnect/teleport rather than slide through terrain
    remoteBird.node.position=V(q.x+(remotePacket.x-q.x)*a,q.y+(remotePacket.y-q.y)*a,q.z+(remotePacket.z-q.z)*a);
    remoteBird.node.eulerAngles=V(BWLANAngleBlend(e.x,remotePacket.pitch,a),BWLANAngleBlend(e.y,remotePacket.yaw,a),BWLANAngleBlend(e.z,remotePacket.roll,a));
    remoteBird.left.eulerAngles=V(0,0,BWLANAngleBlend(remoteBird.left.eulerAngles.z,remotePacket.leftWing,a));
    remoteBird.right.eulerAngles=V(0,0,BWLANAngleBlend(remoteBird.right.eulerAngles.z,remotePacket.rightWing,a));
}
- (void)stopLAN {
    [lan stop];[self clearRemoteBird];
    lanSendTimer=0;lanLabel.hidden=YES;[self refreshLANMenu];
}
- (void)lanBackground:(NSNotification *)note {
    [self stopLAN];
}
- (void)lanMenu {
    if(!profile)return;
    NSString *status=lan.state==BWLANHosting?BWText(@"Waiting for a friend…"):(lan.state==BWLANConnected?[NSString stringWithFormat:@"%@: %@",BWText(@"Friend connected"),lan.peerName]:BWText(@"Connect both devices to the same Wi-Fi. Only your bird name and movement are shared; accounts and progress stay local."));
    if(lan.failure.length)status=[status stringByAppendingFormat:@"\n%@: %@",BWText(@"LAN error"),lan.failure];
    UIAlertController *alert=[UIAlertController alertControllerWithTitle:BWText(@"Local multiplayer") message:status preferredStyle:UIAlertControllerStyleAlert];
    if(lan.state==BWLANIdle){
        [alert addAction:[UIAlertAction actionWithTitle:BWText(@"Host a room") style:UIAlertActionStyleDefault handler:^(UIAlertAction *action){[lan hostWithName:profile];[self resume];}]];
        [alert addAction:[UIAlertAction actionWithTitle:BWText(@"Find a room") style:UIAlertActionStyleDefault handler:^(UIAlertAction *action){
            MCBrowserViewController *browser=[lan browserWithName:profile];browser.delegate=self;
            browser.modalPresentationStyle=UIModalPresentationFullScreen;
            [self presentViewController:browser animated:YES completion:nil];
        }]];
    }else{
        if(lan.state==BWLANConnected)
            [alert addAction:[UIAlertAction actionWithTitle:BWText(@"Meet at the nest") style:UIAlertActionStyleDefault handler:^(UIAlertAction *action){
                [self resume];[self clearFlightInput];player.node.position=V(0,height(0,0)+1,0);flying=NO;speed=vy=pitch=0;
            }]];
        [alert addAction:[UIAlertAction actionWithTitle:BWText(@"Leave room") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action){[self stopLAN];}]];
    }
    [alert addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}
- (void)browserViewControllerDidFinish:(MCBrowserViewController *)browserViewController {
    [browserViewController dismissViewControllerAnimated:YES completion:^{
        if(lan.state==BWLANConnected)[self resume];
        else { [self stopLAN];hint.text=BWText(@"Could not connect"); }
    }];
}
- (void)browserViewControllerWasCancelled:(MCBrowserViewController *)browserViewController {
    [self stopLAN];[browserViewController dismissViewControllerAnimated:YES completion:nil];
}

- (void)renderer:(id<SCNSceneRenderer>)renderer didRenderScene:(SCNScene*)renderedScene atTime:(NSTimeInterval)time {atomic_fetch_add_explicit(&renderedFrames,1,memory_order_relaxed);}
- (void)resetFPS {atomic_exchange_explicit(&renderedFrames,0,memory_order_relaxed);fpsSample=0;fpsLabel.text=@"FPS: —";}
- (void)settings {NSUserDefaults*d=[NSUserDefaults standardUserDefaults];BOOL on=[d boolForKey:@"BWShowFPS"];UIAlertController*a=[UIAlertController alertControllerWithTitle:BWText(@"Settings") message:nil preferredStyle:UIAlertControllerStyleAlert];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Graphics quality") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self graphicsSettings];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Texture pack") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self textureSettings];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Plumage") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self plumageSettings];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Frame rate") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self frameSettings];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(on?@"Hide FPS":@"Show FPS") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[d setBool:!on forKey:@"BWShowFPS"];fpsLabel.hidden=on;[self resetFPS];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Language") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[self languageSettings];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];}
- (void)languageSettings {UIAlertController*a=[UIAlertController alertControllerWithTitle:BWText(@"Language") message:BWText(@"Language changes after restarting the game.") preferredStyle:UIAlertControllerStyleAlert];NSArray*names=@[BWText(@"System language"),@"English",@"Русский"];NSArray*codes=@[@"system",@"en",@"ru"];for(NSUInteger i=0;i<3;i++){NSString*code=codes[i];[a addAction:[UIAlertAction actionWithTitle:names[i] style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[[NSUserDefaults standardUserDefaults]setObject:code forKey:@"BWLanguage"];[self save];}]];}[a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];}
- (void)frameSettings {UIAlertController*a=[UIAlertController alertControllerWithTitle:BWText(@"Frame rate") message:BWText(@"Restart the game to apply.") preferredStyle:UIAlertControllerStyleAlert];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Automatic (60 / 120 FPS)") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[[NSUserDefaults standardUserDefaults]setInteger:0 forKey:@"BWFrameTarget"];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"60 FPS") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[[NSUserDefaults standardUserDefaults]setInteger:60 forKey:@"BWFrameTarget"];}]];if(@available(iOS 10.3,*)){if([UIScreen mainScreen].maximumFramesPerSecond>=120){[a addAction:[UIAlertAction actionWithTitle:BWText(@"120 FPS (ProMotion)") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[[NSUserDefaults standardUserDefaults]setInteger:120 forKey:@"BWFrameTarget"];}]];}}[a addAction:[UIAlertAction actionWithTitle:BWText(@"30 FPS (battery saver)") style:UIAlertActionStyleDefault handler:^(UIAlertAction*x){[[NSUserDefaults standardUserDefaults]setInteger:30 forKey:@"BWFrameTarget"];}]];[a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];}
- (void)textureSettings {
    UIAlertController *a=[UIAlertController alertControllerWithTitle:BWText(@"Texture pack") message:BWText(@"Texture changes apply after restarting. Compact uses smaller textures without changing the world or flight.") preferredStyle:UIAlertControllerStyleAlert];
    NSUserDefaults *d=[NSUserDefaults standardUserDefaults];NSInteger chosen=[d integerForKey:@"BWTexturePack"];
    NSArray *names=@[@"Nature (adaptive)",@"Classic (5.4)",@"Nature (compact)"];
    for(NSInteger i=0;i<3;i++){NSString *label=BWText(names[i]);if(chosen==i)label=[@"✓ " stringByAppendingString:label];[a addAction:[UIAlertAction actionWithTitle:label style:UIAlertActionStyleDefault handler:^(UIAlertAction *action){[d setInteger:i forKey:@"BWTexturePack"];[self save];}]];}
    [a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];
}
- (void)plumageSettings {
    UIAlertController *a=[UIAlertController alertControllerWithTitle:BWText(@"Plumage") message:BWText(@"Choose your bird’s appearance. Restart to apply.") preferredStyle:UIAlertControllerStyleAlert];
    NSUserDefaults *d=[NSUserDefaults standardUserDefaults];NSInteger chosen=[d integerForKey:@"BWSkin"];
    NSArray *names=@[@"Golden eagle",@"Snow feathers",@"Dark feathers"];
    for(NSInteger i=0;i<3;i++){NSString *label=BWText(names[i]);if(chosen==i)label=[@"✓ " stringByAppendingString:label];[a addAction:[UIAlertAction actionWithTitle:label style:UIAlertActionStyleDefault handler:^(UIAlertAction *action){[d setInteger:i forKey:@"BWSkin"];[self save];}]];}
    [a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];
}
- (void)graphicsSettings {UIAlertController*a=[UIAlertController alertControllerWithTitle:BWText(@"Graphics quality") message:BWText(@"Applied the next time you launch Bird World. Ultra requires Metal; older devices use Legacy automatically.") preferredStyle:UIAlertControllerStyleAlert];NSArray*names=@[BWText(@"Automatic"),BWText(@"Legacy"),BWText(@"Medium"),BWText(@"Ultra")];for(NSInteger i=0;i<4;i++){[a addAction:[UIAlertAction actionWithTitle:names[i] style:UIAlertActionStyleDefault handler:^(UIAlertAction*action){[[NSUserDefaults standardUserDefaults]setInteger:i forKey:@"BWGraphics"];}]];}[a addAction:[UIAlertAction actionWithTitle:BWText(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];[self presentViewController:a animated:YES completion:nil];}
- (void)pauseGame {[self save];[self showMenu:@"BIRD WORLD" subtitle:BWText(@"Your journey is saved on this device.")];}
- (void)resume {if(!profile){[self accountScreen];return;}if(dead){dead=NO;generation++;hp=energy=hunger=100;age=0;flying=NO;speed=vy=0;player.node.position=V(0,height(0,0)+1,0);pitch=0;if(chicks.count){SCNNode*n=chicks[0];[n removeFromParentNode];[chicks removeObjectAtIndex:0];}else{stage=0;partner=NO;meals=0;eggs=0;eggTime=0;}}[menu removeFromSuperview];menu=nil;gameHUD.hidden=NO;world.hidden=NO;world.playing=YES;paused=NO;last=0;[self resetFPS];}
- (void)save {if(!profile)return;SCNVector3 p=player.node.position;[[NSUserDefaults standardUserDefaults]setObject:@{ @"seeds":@(seeds),@"messages":messages.allObjects ?: @[],@"migrationStarted":@(migrationStarted),@"migrationComplete":@(migrationComplete),@"nightsSurvived":@(nightsSurvived),@"reputation":@(reputation),@"deliveries":@(deliveries),@"visited":visited.allObjects ?: @[],@"worldTime":@(worldTime),@"yaw":@(yaw),@"pitch":@(pitch),@"speed":@(speed),@"vy":@(vy),@"x":@(p.x),@"y":@(p.y),@"z":@(p.z),@"hp":@(hp),@"energy":@(energy),@"hunger":@(hunger),@"age":@(age),@"stage":@(stage),@"generation":@(generation),@"partner":@(partner),@"eggs":@(eggs),@"meals":@(meals),@"eggTime":@(eggTime),@"young":@(chicks.count),@"dead":@(dead)} forKey:[@"BirdWorldSave." stringByAppendingString:profile]];}
- (void)restore {NSDictionary*d=[[NSUserDefaults standardUserDefaults]objectForKey:[@"BirdWorldSave." stringByAppendingString:profile]];if(!d)return;seeds=[d[@"seeds"]integerValue];messages=[NSMutableSet setWithArray:d[@"messages"] ?: @[]];migrationStarted=[d[@"migrationStarted"]boolValue];migrationComplete=[d[@"migrationComplete"]boolValue];nightsSurvived=[d[@"nightsSurvived"]integerValue];reputation=[d[@"reputation"]integerValue];deliveries=[d[@"deliveries"]integerValue];worldTime=[d[@"worldTime"]floatValue];yaw=[d[@"yaw"]floatValue];pitch=[d[@"pitch"]floatValue];speed=[d[@"speed"]floatValue];vy=[d[@"vy"]floatValue];visited=[NSMutableSet setWithArray:d[@"visited"] ?: @[]];player.node.position=V([d[@"x"]floatValue],[d[@"y"]floatValue],[d[@"z"]floatValue]);hp=[d[@"hp"]floatValue];energy=[d[@"energy"]floatValue];hunger=[d[@"hunger"]floatValue];age=[d[@"age"]floatValue];stage=[d[@"stage"]integerValue];generation=MAX(1,[d[@"generation"]integerValue]);partner=[d[@"partner"]boolValue];eggs=[d[@"eggs"]integerValue];meals=[d[@"meals"]integerValue];eggTime=[d[@"eggTime"]floatValue];dead=[d[@"dead"]boolValue];for(int i=0;i<[d[@"young"]intValue];i++)[self hatch];flying=player.node.position.y>fmaxf(0,height(player.node.position.x,player.node.position.z))+2;}
- (void)flap {if(paused||energy<2)return;flying=YES;flapTime=.65;vy+=3.8;speed=fmaxf(speed,20);energy-=2;}
- (void)land {if(paused)return;pitch=-.30;climb=0;speed=fmaxf(5,speed*.65);vy=-2.8;}
- (void)forage {if(paused)return;SCNVector3 p=player.node.position;if(flying){hint.text=BWText(@"Land before searching for food.");return;}SCNNode*best=nil;float d=5;for(SCNNode*n in food){float a=dist(n.position,p);if(a<d){d=a;best=n;}}if(best){[best removeFromParentNode];[food removeObject:best];hunger=fminf(100,hunger+30);meals++;seeds+=3;if(stage==1&&meals>=2)stage=2;if(stage>=3&&eggs>0)eggTime+=12;hint.text=BWText(@"You found berries.");}else{hunger=fminf(100,hunger+7);seeds++;hint.text=BWText(@"You found a few seeds in the grass.");}if(partner&&stage>=3&&dist(p,nest.position)<6&&eggs==0&&chicks.count==0){eggs=2;eggTime=0;hint.text=BWText(@"Two eggs are resting in the nest.");}}
- (void)converse {if(paused)return;[call stop];call.currentTime=0;[call play];talking=nil;float best=34;for(Bird*b in birds){float d=dist(b.node.position,player.node.position);if(d<best){best=d;talking=b;}}if(!talking){hint.text=BWText(@"Your call echoes through the valley. Fly closer to another bird.");return;}paused=YES;gameHUD.hidden=YES;world.playing=NO;float w=self.view.bounds.size.width,h=self.view.bounds.size.height;dialog=[[UIView alloc]initWithFrame:CGRectMake(w*.12,15,w*.76,h-30)];dialog.backgroundColor=[UIColor colorWithWhite:.08 alpha:.96];dialog.layer.cornerRadius=16;[self.view addSubview:dialog];UILabel*l=[self label:CGRectMake(14,8,dialog.bounds.size.width-100,32) size:20];l.text=BWName(talking.name);[dialog addSubview:l];[self button:BWText(@"Leave") frame:CGRectMake(dialog.bounds.size.width-78,8,68,32) action:@selector(closeChat) parent:dialog];log=[[UITextView alloc]initWithFrame:CGRectMake(12,48,dialog.bounds.size.width-24,dialog.bounds.size.height-104)];log.backgroundColor=[UIColor clearColor];log.textColor=[UIColor whiteColor];log.font=[UIFont systemFontOfSize:15];log.editable=NO;log.text=[NSString stringWithFormat:@"%@: %@",BWName(talking.name),[talking.name hasPrefix:@"Keeper of "]?BWText(@"Welcome, traveler. Ask about trade, quests or the night hunters."):BWText(@"The winds carry stories. Ask about food, family, flight or a flock.")];[dialog addSubview:log];chat=[[UITextField alloc]initWithFrame:CGRectMake(12,dialog.bounds.size.height-49,dialog.bounds.size.width-90,36)];chat.backgroundColor=[UIColor whiteColor];chat.borderStyle=UITextBorderStyleRoundedRect;chat.placeholder=BWText(@"Talk to the bird…");chat.delegate=self;chat.returnKeyType=UIReturnKeySend;[dialog addSubview:chat];[self button:BWText(@"Send") frame:CGRectMake(dialog.bounds.size.width-73,dialog.bounds.size.height-49,61,36) action:@selector(sendChat) parent:dialog];[self.view setNeedsLayout];}
- (void)sendChat {NSString*q=chat.text;if(!q.length)return;NSString*s=q.lowercaseString,*r=BWText(@"Listen to the wind. The valley has room for all of us.");if([s containsString:@"trade"]||[s containsString:@"торг"]){if(seeds>=5){seeds-=5;hunger=fminf(100,hunger+35);hp=fminf(100,hp+15);r=BWText(@"Five seeds accepted. Take these supplies and travel safely.");}else r=BWText(@"Bring five seeds. I can exchange them for food and healing herbs.");}else if([s containsString:@"quest"]||[s containsString:@"задан"]||[s containsString:@"квест"]){if(![talking.name hasPrefix:@"Keeper of "]){r=BWText(@"Find a settlement keeper to join the migration route.");}else{NSString*home=[talking.name substringFromIndex:10];if(!migrationStarted){migrationStarted=YES;r=BWText(@"The old migration route has fallen silent. Take our message to each keeper. Ask them about quests. Return to me after the four kingdoms answer.");}else if(![messages containsObject:home]){[messages addObject:home];deliveries=messages.count;reputation+=8;seeds+=3;r=[NSString stringWithFormat:BWText(@"The message is accepted at %@. %lu of 4 kingdoms have answered."),BWName(home),(unsigned long)messages.count];}else if(messages.count==4&&!migrationComplete){migrationComplete=YES;reputation+=30;seeds+=20;r=BWText(@"The kingdoms are united again. You are now a Skywarden. Carry our story into the next generation.");}else r=migrationComplete?BWText(@"Skywarden, our skies are open to you."):BWText(@"Travel to another keeper. Our reply is already recorded.");}}else if([s containsString:@"night"]||[s containsString:@"ноч"]){r=BWText(@"Night hunters follow isolated birds. Fly above them, or find refuge inside a lantern circle.");}else if([s containsString:@"food"]||[s containsString:@"еду"]||[s containsString:@"еда"]||[s containsString:@"пищ"]||[s containsString:@"ягод"]||[s containsString:@"berry"]){r=BWText(@"Red berries grow close to the ground. Land and forage. Bring strength back to your wings.");if(stage==0)stage=1;}else if([s containsString:@"nest"]||[s containsString:@"family"]||[s containsString:@"mate"]||[s containsString:@"сем"]||[s containsString:@"гнезд"]||[s containsString:@"гнёзд"]||[s containsString:@"партн"]){if(stage>=2){partner=YES;stage=3;r=BWText(@"We can raise a family together. Return to your original nest, land and forage there.");}else r=BWText(@"First learn to feed yourself. Find two patches of berries.");}else if([s containsString:@"flock"]||[s containsString:@"valley"]||[s containsString:@"ста"]||[s containsString:@"долин"]){if(stage==0)stage=1;r=BWText(@"Welcome to our flock. Find two patches of berries, then speak with me about a family.");}else if([s containsString:@"wind"]||[s containsString:@"fly"]||[s containsString:@"ветер"]||[s containsString:@"ветр"]||[s containsString:@"полёт"]||[s containsString:@"полет"]||[s containsString:@"лета"]){r=BWText(@"Dive to gain speed, spread your wings to glide, and flap to gain height. Avoid steep impacts.");}log.text=[log.text stringByAppendingFormat:BWText(@"\n\nYou: %@\n%@: %@"),q,BWName(talking.name),r];chat.text=@"";[chat resignFirstResponder];[log scrollRangeToVisible:NSMakeRange(log.text.length,0)];}
- (BOOL)textFieldShouldReturn:(UITextField*)field {if(field==accountName){[accountPassword becomeFirstResponder];return YES;}if(field==accountPassword){[field resignFirstResponder];return YES;}[self sendChat];return YES;}
- (void)closeChat {mapOpen=NO;[chat resignFirstResponder];[dialog removeFromSuperview];dialog=nil;gameHUD.hidden=NO;world.playing=YES;paused=NO;last=0;[self resetFPS];}
- (void)hatch {Bird*b=[self bird:@"Fledgling" color:rgb(.63,.49,.26) position:V(nest.position.x+(rnd()-.5)*2,nest.position.y+.8,nest.position.z+(rnd()-.5)*2)];b.node.scale=V(.48,.48,.48);[chicks addObject:b.node];}
- (void)cycleCamera {
    BWCameraNext(&cameraState);
    NSArray *names=@[@"Camera: follow",@"Camera: front",@"Camera: side",@"Camera: wide",@"Camera: free look"];
    hint.text=BWText(names[cameraState.mode]);
}
- (void)clearFlightInput {
    steerTouch=nil; lookTouch=nil; turn=0; climb=0;
}
- (void)touchesBegan:(NSSet*)touches withEvent:(UIEvent*)event {
    if(paused)return;
    CGFloat split=self.view.bounds.size.width*.48;
    for(UITouch *t in touches){
        CGPoint p=[t locationInView:self.view];
        if(p.x<split && !steerTouch){steerTouch=t;origin=p;}
        else if(p.x>=split && !lookTouch){lookTouch=t;lookLast=p;}
    }
}
- (void)touchesMoved:(NSSet*)touches withEvent:(UIEvent*)event {
    if(paused){[self clearFlightInput];return;}
    if(steerTouch&&[touches containsObject:steerTouch]){
        CGPoint p=[steerTouch locationInView:self.view];
        turn=clamp((p.x-origin.x)/70,-1,1);climb=clamp((origin.y-p.y)/65,-1,1);
    }
    if(lookTouch&&[touches containsObject:lookTouch]){
        CGPoint p=[lookTouch locationInView:self.view];
        BWCameraDrag(&cameraState,p.x-lookLast.x,p.y-lookLast.y);lookLast=p;
    }
}
- (void)touchesEnded:(NSSet*)touches withEvent:(UIEvent*)event {
    if(steerTouch&&[touches containsObject:steerTouch]){steerTouch=nil;turn=climb=0;}
    if(lookTouch&&[touches containsObject:lookTouch])lookTouch=nil;
}
- (void)touchesCancelled:(NSSet*)touches withEvent:(UIEvent*)event {[self touchesEnded:touches withEvent:event];}
- (void)updateCamera:(float)dt {
    SCNVector3 p=player.node.position;
    float heading=yaw+cameraState.azimuth;
    float radius=cameraState.distance*cosf(cameraState.elevation);
    SCNVector3 desired=V(p.x+sinf(heading)*radius,p.y+cameraState.distance*sinf(cameraState.elevation),p.z+cosf(heading)*radius);
    // Sample the line between subject and camera so nearby ridges do not obscure the bird.
    for(int i=1;i<=8;i++){
        float f=i/8.0f;
        float x=p.x+(desired.x-p.x)*f,z=p.z+(desired.z-p.z)*f;
        float floorY=fmaxf(0,height(x,z))+.65f;
        desired.y=fmaxf(desired.y,p.y+(floorY-p.y)/f);
    }
    SCNVector3 c=camera.position;
    float a=1-expf(-dt*8);
    if(dist(c,p)>cameraState.distance*4+20)a=1;
    camera.position=V(c.x+(desired.x-c.x)*a,c.y+(desired.y-c.y)*a,c.z+(desired.z-c.z)*a);
    SCNVector3 cp=camera.position;
    cp.y=fmaxf(cp.y,fmaxf(0,height(cp.x,cp.z))+.65f);camera.position=cp;
    SCNVector3 target=V(p.x,p.y+.35f,p.z);
    camera.eulerAngles=V(atan2f(target.y-cp.y,hypotf(target.x-cp.x,target.z-cp.z)),atan2f(cp.x-target.x,cp.z-target.z),0);
}
- (void)tick:(CADisplayLink*)link {float dt=last?clamp(link.timestamp-last,0,.10):1.0f/frameTarget;last=link.timestamp;if(paused||[UIApplication sharedApplication].applicationState!=UIApplicationStateActive){[self clearFlightInput];if([UIApplication sharedApplication].applicationState==UIApplicationStateActive)[self tickLAN:dt];return;}if(!fpsSample){fpsSample=link.timestamp;atomic_exchange_explicit(&renderedFrames,0,memory_order_relaxed);}else if(link.timestamp-fpsSample>=1.0){unsigned frames=atomic_exchange_explicit(&renderedFrames,0,memory_order_relaxed);float fps=frames/(link.timestamp-fpsSample);fpsSample=link.timestamp;if(!fpsLabel.hidden)fpsLabel.text=[NSString stringWithFormat:@"FPS: %.0f",fps];if(metalRenderer&&frames>0){if(fps<frameTarget*.83){badSamples++;goodSamples=0;}else if(fps>frameTarget*.96){goodSamples++;badSamples=0;}else{badSamples=goodSamples=0;}float next=renderScale;if(badSamples>=3){next=fmaxf(.75,renderScale-.125);badSamples=0;}if(goodSamples>=8){next=fminf(maxRenderScale,renderScale+.125);goodSamples=0;}if(fabsf(next-renderScale)>.01){renderScale=next;world.contentScaleFactor=next;}}}elapsed+=dt;age+=dt*.004;worldTime+=dt;SCNVector3 p=player.node.position;yaw-=turn*dt*1.8;pitch=clamp(pitch+climb*dt*.7,-.75,.7);if(!climb)pitch*=1-dt*.25;flapTime=fmaxf(0,flapTime-dt);float ground=fmaxf(0,height(p.x,p.z));if(flying){float wind=1.4*sinf(p.x*.022+elapsed*.1)*cosf(p.z*.018);float lift=.028*speed*speed*(1-.55*fabsf(pitch));vy+=(lift-9.81+wind+pitch*5+(flapTime>0?12:0))*dt;vy=clamp(vy,-28,18);speed=clamp(speed+(-pitch*8-.09*speed+(flapTime>0?5:0))*dt,6,35);p.x-=sinf(yaw)*speed*dt;p.z-=cosf(yaw)*speed*dt;p.y+=vy*dt;energy=fmaxf(0,energy-dt*(flapTime>0?1.1:.09));if(energy<=0){vy-=dt*5;speed=fmaxf(6,speed-dt*3);}float g=fmaxf(0,height(p.x,p.z));if(p.y<=g+1){if(vy<-5||speed>20)hp-=fminf(70,fabsf(vy)*2+fmaxf(0,speed-15)*2);p.y=g+1;flying=NO;vy=0;speed=0;}for(SCNNode*t in trees){if(fabsf(p.x-t.position.x)<2&&fabsf(p.z-t.position.z)<2&&p.y<t.position.y+7&&p.y>t.position.y){hp-=fminf(18,speed*.6);speed*=.5;p.x+=sinf(yaw)*2;p.z+=cosf(yaw)*2;break;}}}else{speed=clamp(fabsf(turn)*2+fmaxf(0,climb)*4,0,4);p.x-=sinf(yaw)*speed*dt;p.z-=cosf(yaw)*speed*dt;p.y=fmaxf(0,height(p.x,p.z))+1;energy=fminf(100,energy+dt*2.5);if(hunger>50)hp=fminf(100,hp+dt*.5);}p.x=clamp(p.x,-1030,1030);p.z=clamp(p.z,-1030,1030);p.y=fminf(p.y,180);player.node.position=p;player.node.eulerAngles=V(flying?pitch:0,yaw,flying?-turn*.55:0);float wing=flying?(flapTime>0?sinf(elapsed*18)*.85:sinf(elapsed*2)*.08):.8;player.left.eulerAngles=V(0,0,-wing);player.right.eulerAngles=V(0,0,wing);[self tickLAN:dt];hunger=fmaxf(0,hunger-dt*(flying?.13:.07));if(hunger<=0)hp-=dt*.8;if(!flying&&height(p.x,p.z)<0){hp-=dt*3;hint.text=BWText(@"Deep water! Flap to take off.");}for(Bird*b in birds){SCNVector3 q=b.node.position;b.angle+=dt*(.12+.04*sinf(b.phase));q.x-=sinf(b.angle)*dt*9;q.z-=cosf(b.angle)*dt*9;if([b.name hasPrefix:@"Keeper of "]){NSUInteger ix=[landmarks indexOfObject:[b.name substringFromIndex:10]];if(ix<villages.count){SCNNode*v=villages[ix];if(hypotf(q.x-v.position.x,q.z-v.position.z)>24)b.angle=atan2f(q.x-v.position.x,q.z-v.position.z);}}else if(hypotf(q.x,q.z)>900)b.angle=atan2f(q.x,q.z);float target=fmaxf(0,height(q.x,q.z))+12+6*sinf(elapsed*.3+b.phase);q.y+=(target-q.y)*dt*.7;b.node.position=q;b.node.eulerAngles=V(.05,b.angle,.12);b.left.eulerAngles=V(0,0,sinf(elapsed*8+b.phase)*.65);b.right.eulerAngles=V(0,0,-sinf(elapsed*8+b.phase)*.65);if(flying&&dist(q,p)<1.1){hp-=dt*9;speed*=powf(.97f,dt*30);}}if(eggs>0&&dist(p,nest.position)<12&&hunger>15){eggTime+=dt;if(eggTime>55){while(eggs>0){[self hatch];eggs--;}stage=4;eggTime=0;hint.text=BWText(@"Your chicks have hatched!");}}if(stage==4&&chicks.count&&age>3){for(SCNNode*n in chicks){SCNVector3 q=n.position;q.x+=(p.x-q.x)*dt*.18;q.y+=(p.y-q.y)*dt*.18;q.z+=(p.z-q.z)*dt*.18;n.position=q;n.eulerAngles=V(0,yaw,0);n.scale=V(.75,.75,.75);}}[self updateCamera:dt];[self updateCivilization:dt];visibilityTimer+=dt;if(visibilityTimer>.3){visibilityTimer=0;[self updateVisibility];}uiTimer+=dt;if(uiTimer>=.2){uiTimer=0;hud.text=[NSString stringWithFormat:BWText(@"%.0fm   /   GEN %ld   /   %ld SEEDS"),p.y,(long)generation,(long)seeds];healthFill.frame=CGRectMake(0,0,56*clamp(hp/100,0,1),4);energyFill.frame=CGRectMake(0,0,56*clamp(energy/100,0,1),4);foodFill.frame=CGRectMake(0,0,56*clamp(hunger/100,0,1),4);NSArray*quests=@[BWText(@"Find another bird and call to it."),BWText(@"Find two berry patches and forage."),BWText(@"Speak to a bird about starting a family."),BWText(@"Return to your nest. Forage and keep the eggs warm."),BWText(@"Raise your young and explore the valley.")];story.text=[NSString stringWithFormat:@"%@  |  %@  |  %@",night?BWText(@"NIGHT – find shelter"):BWText(@"DAY"),quests[MIN(stage,4)],migrationComplete?BWText(@"Skywarden"):[NSString stringWithFormat:BWText(@"Messages %lu/4"),(unsigned long)messages.count]];}if(hp<=0||age>=20){dead=YES;[self save];[self showMenu:BWText(@"A LIFE REMEMBERED") subtitle:chicks.count?BWText(@"Your young carry your story onward."):BWText(@"The valley awaits another bird. Begin a new life.")];}saveTimer+=dt;if(saveTimer>=10){saveTimer=fmodf(saveTimer,10);[self save];}}
@end
@interface App : UIResponder<UIApplicationDelegate>
@property(nonatomic,strong)UIWindow*window;
@end
@implementation App
- (BOOL)application:(UIApplication*)application didFinishLaunchingWithOptions:(NSDictionary*)options {self.window=[[UIWindow alloc]initWithFrame:[UIScreen mainScreen].bounds];self.window.rootViewController=[Game new];[self.window makeKeyAndVisible];return YES;}
@end
int main(int argc,char*argv[]){@autoreleasepool{return UIApplicationMain(argc,argv,nil,NSStringFromClass([App class]));}}
