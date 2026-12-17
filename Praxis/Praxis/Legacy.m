#import <UIKit/UIKit.h>

static NSString * const HistoryKey = @"praxis.legacy.history";
static UIColor *Accent(void) { return [UIColor colorWithRed:.08 green:.38 blue:.44 alpha:1]; }
static NSArray *Load(NSString *name) {
    NSString *path = [[NSBundle mainBundle] pathForResource:name ofType:@"json" inDirectory:@"LearningLibrary"];
    NSData *data = path ? [NSData dataWithContentsOfFile:path] : nil;
    id root = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL] : nil;
    return [root isKindOfClass:[NSArray class]] ? root : @[];
}
static void Save(NSString *title, NSString *body) {
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    NSMutableArray *rows = [[d arrayForKey:HistoryKey] mutableCopy] ?: [NSMutableArray array];
    [rows insertObject:@{@"title":title, @"body":body, @"date":[NSDate date]} atIndex:0];
    if (rows.count > 100) [rows removeLastObject];
    [d setObject:rows forKey:HistoryKey];
}

@interface Sheet : UIViewController
@property(nonatomic,strong) UIStackView *column;
@property(nonatomic,strong) UIScrollView *scroll;
- (void)heading:(NSString *)value;
- (void)paragraph:(NSString *)value;
- (UITextView *)entry:(NSString *)title;
- (void)button:(NSString *)value action:(SEL)action;
@end
@implementation Sheet
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:.95 green:.97 blue:.97 alpha:1];
    self.scroll = [UIScrollView new];
    self.scroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.scroll.keyboardDismissMode = UIScrollViewKeyboardDismissModeInteractive;
    [self.view addSubview:self.scroll];
    self.column = [UIStackView new];
    self.column.axis = UILayoutConstraintAxisVertical;
    self.column.spacing = 14;
    self.column.translatesAutoresizingMaskIntoConstraints = NO;
    [self.scroll addSubview:self.column];
    [NSLayoutConstraint activateConstraints:@[
        [self.scroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.scroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.scroll.topAnchor constraintEqualToAnchor:self.topLayoutGuide.bottomAnchor],
        [self.scroll.bottomAnchor constraintEqualToAnchor:self.bottomLayoutGuide.topAnchor],
        [self.column.leadingAnchor constraintEqualToAnchor:self.scroll.leadingAnchor constant:16],
        [self.column.trailingAnchor constraintEqualToAnchor:self.scroll.trailingAnchor constant:-16],
        [self.column.topAnchor constraintEqualToAnchor:self.scroll.topAnchor constant:16],
        [self.column.bottomAnchor constraintEqualToAnchor:self.scroll.bottomAnchor constant:-20],
        [self.column.widthAnchor constraintEqualToAnchor:self.scroll.widthAnchor constant:-32]
    ]];
    self.automaticallyAdjustsScrollViewInsets = NO;
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboard:)
        name:UIKeyboardWillChangeFrameNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardHidden:)
        name:UIKeyboardWillHideNotification object:nil];
}
- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }
- (void)keyboard:(NSNotification *)note {
    if (!self.view.window) return;
    CGRect screenFrame = [note.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGRect keyboard = [self.scroll convertRect:screenFrame fromView:nil];
    CGRect overlap = CGRectIntersection(self.scroll.bounds, keyboard);
    CGFloat bottom = CGRectIsNull(overlap) ? 0 : CGRectGetHeight(overlap);
    UIEdgeInsets insets = UIEdgeInsetsMake(0,0,bottom,0);
    self.scroll.contentInset = insets;
    self.scroll.scrollIndicatorInsets = insets;
    for (UIView *v in self.column.arrangedSubviews) {
        if (v.isFirstResponder) {
            [self.scroll scrollRectToVisible:[self.scroll convertRect:v.bounds fromView:v] animated:YES];
            break;
        }
    }
}
- (void)keyboardHidden:(NSNotification *)note {
    self.scroll.contentInset = UIEdgeInsetsZero;
    self.scroll.scrollIndicatorInsets = UIEdgeInsetsZero;
}
- (void)paragraph:(NSString *)value {
    UILabel *l = [UILabel new]; l.numberOfLines = 0; l.textColor = [UIColor darkGrayColor];
    l.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody]; l.text = value;
    [self.column addArrangedSubview:l];
}
- (void)heading:(NSString *)value {
    UILabel *l = [UILabel new]; l.numberOfLines = 0; l.textColor = Accent();
    l.font = [UIFont boldSystemFontOfSize:23]; l.text = value;
    [self.column addArrangedSubview:l];
}
- (UITextView *)entry:(NSString *)title {
    [self paragraph:title];
    UITextView *v = [UITextView new]; v.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    v.layer.cornerRadius = 8; v.accessibilityLabel = title;
    [self.column addArrangedSubview:v]; [v.heightAnchor constraintEqualToConstant:100].active = YES; return v;
}
- (void)button:(NSString *)value action:(SEL)action {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    b.backgroundColor = Accent(); b.layer.cornerRadius = 8; b.titleLabel.numberOfLines = 0;
    b.contentEdgeInsets = UIEdgeInsetsMake(10,12,10,12);
    [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [b setTitle:value forState:UIControlStateNormal];
    [b addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    [self.column addArrangedSubview:b]; [b.heightAnchor constraintGreaterThanOrEqualToConstant:44].active = YES;
}
@end

@interface Lesson : Sheet
@property(nonatomic,copy) NSDictionary *record;
@end
@implementation Lesson
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Библиотека";
    [self heading:self.record[@"titleRU"] ?: self.record[@"title"]];
    [self paragraph:self.record[@"textRU"] ?: self.record[@"body"]];
}
@end

@interface Practice : Sheet
@property(nonatomic,copy) NSDictionary *record;
@property(nonatomic,strong) NSMutableArray *transcript;
@property(nonatomic,strong) UITextView *input;
@property(nonatomic,strong) UITextView *nextStep;
@property(nonatomic) NSUInteger turn;
@end
@implementation Practice
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Практика";
    self.transcript = [NSMutableArray array];
    [self heading:self.record[@"titleRU"]];
    [self paragraph:self.record[@"briefRU"]];
    [self paragraph:@"Офлайн-сценарий: реплики сотрудника заранее подготовлены."];
    [self staff:self.record[@"openerRU"]];
    [self composer];
}
- (void)staff:(NSString *)line {
    NSString *s = [@"Сотрудник: " stringByAppendingString:line];
    [self.transcript addObject:s]; [self paragraph:s];
}
- (void)composer {
    self.input = [self entry:@"Твой ответ"];
    [self button:@"Ответить" action:@selector(reply)];
}
- (void)reply {
    NSString *line = [self.input.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (line.length == 0 || !self.input) return;
    [self.input resignFirstResponder];
    NSArray *views = self.column.arrangedSubviews;
    for (UIView *v in [views subarrayWithRange:NSMakeRange(views.count - 3, 3)]) { [self.column removeArrangedSubview:v]; [v removeFromSuperview]; }
    self.input = nil;
    NSString *reply = [@"Ты: " stringByAppendingString:line];
    [self.transcript addObject:reply]; [self paragraph:reply];
    NSArray *replies = self.record[@"repliesRU"];
    if (self.turn < replies.count) [self staff:replies[self.turn++]];
    if (self.turn < replies.count) {
        [self composer];
        [self.scroll layoutIfNeeded];
        CGFloat bottom = MAX(0, self.scroll.contentSize.height - self.scroll.bounds.size.height);
        [self.scroll setContentOffset:CGPointMake(0,bottom) animated:YES];
    } else {
        [self heading:@"Самопроверка"];
        [self paragraph:@"Назвал наблюдаемый факт? Спросил о причинах? Договорился, кто и к какому сроку сделает следующий шаг?"];
        self.nextStep = [self entry:@"Запиши следующий шаг"];
        [self button:@"Сохранить в историю" action:@selector(finish)];
        [self.scroll layoutIfNeeded];
        [self.scroll setContentOffset:CGPointMake(0,MAX(0,self.scroll.contentSize.height-self.scroll.bounds.size.height)) animated:YES];
    }
}
- (void)finish {
    NSString *step = [self.nextStep.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (step.length == 0) return;
    [self.transcript addObject:[@"Следующий шаг: " stringByAppendingString:step]];
    Save(self.record[@"titleRU"], [self.transcript componentsJoinedByString:@"\n\n"]);
    [self.navigationController popViewControllerAnimated:YES];
}
@end

@interface Drill : Sheet
@property(nonatomic,copy) NSDictionary *record;
@property(nonatomic) NSUInteger index;
@property(nonatomic) NSUInteger score;
@property(nonatomic) BOOL answered;
@end
@implementation Drill
- (void)viewDidLoad { [super viewDidLoad]; self.title = @"Проверка знаний"; [self showQuestion]; }
- (void)showQuestion {
    for (UIView *v in self.column.arrangedSubviews) { [self.column removeArrangedSubview:v]; [v removeFromSuperview]; }
    NSArray *qs = self.record[@"questions"];
    if (self.index >= qs.count) {
        [self heading:@"Результат"];
        NSString *summary = [NSString stringWithFormat:@"%lu из %lu", (unsigned long)self.score, (unsigned long)qs.count];
        [self paragraph:summary]; Save(self.record[@"titleRU"], summary); return;
    }
    NSDictionary *q = qs[self.index];
    [self heading:[NSString stringWithFormat:@"Вопрос %lu из %lu", (unsigned long)(self.index+1), (unsigned long)qs.count]];
    [self paragraph:q[@"promptRU"]]; self.answered = NO;
    NSUInteger i = 0;
    for (NSString *opt in q[@"optionsRU"]) {
        [self button:opt action:@selector(answer:)];
        self.column.arrangedSubviews.lastObject.tag = (NSInteger)i++;
    }
    [self.scroll setContentOffset:CGPointZero animated:NO];
}
- (void)answer:(UIButton *)sender {
    if (self.answered) return; self.answered = YES;
    NSArray *questions = self.record[@"questions"];
    NSDictionary *q = questions[self.index];
    BOOL correct = sender.tag == [q[@"correct"] integerValue];
    if (correct) self.score++;
    for (UIView *v in self.column.arrangedSubviews) if ([v isKindOfClass:[UIButton class]]) ((UIButton *)v).enabled = NO;
    [self heading:correct ? @"Верно" : @"Не совсем"]; [self paragraph:q[@"explanationRU"]];
    [self button:@"Дальше" action:@selector(advance)];
    [self.scroll layoutIfNeeded];
    [self.scroll setContentOffset:CGPointMake(0,MAX(0,self.scroll.contentSize.height-self.scroll.bounds.size.height)) animated:YES];
}
- (void)advance { self.index++; [self showQuestion]; }
@end

@interface Catalog : UITableViewController
@property(nonatomic,strong) NSArray *sections;
@end
@implementation Catalog
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = @"Praxis Legacy";
    self.tableView.rowHeight = UITableViewAutomaticDimension; self.tableView.estimatedRowHeight = 48;
    self.tableView.backgroundColor = [UIColor colorWithRed:.95 green:.97 blue:.97 alpha:1];
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.sections = @[Load(@"scenarios"),Load(@"lessons"),Load(@"drills"),[[NSUserDefaults standardUserDefaults] arrayForKey:HistoryKey] ?: @[]];
    [self.tableView reloadData];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return (NSInteger)self.sections.count; }
- (NSInteger)tableView:(UITableView *)t numberOfRowsInSection:(NSInteger)s { return (NSInteger)[self.sections[s] count]; }
- (NSString *)tableView:(UITableView *)t titleForHeaderInSection:(NSInteger)s {
    return @[@"Диалоги", @"Уроки", @"Проверка знаний", @"История на устройстве"][s];
}
- (UITableViewCell *)tableView:(UITableView *)t cellForRowAtIndexPath:(NSIndexPath *)ip {
    UITableViewCell *cell = [t dequeueReusableCellWithIdentifier:@"row"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"row"];
    NSDictionary *row = self.sections[ip.section][ip.row];
    cell.textLabel.text = row[@"titleRU"] ?: row[@"title"];
    cell.textLabel.numberOfLines = 0;
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    return cell;
}
- (void)tableView:(UITableView *)t didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [t deselectRowAtIndexPath:ip animated:YES];
    NSDictionary *row = self.sections[ip.section][ip.row];
    UIViewController *next;
    if (ip.section == 0) { Practice *p = [Practice new]; p.record = row; next = p; }
    else if (ip.section == 2) { Drill *d = [Drill new]; d.record = row; next = d; }
    else { Lesson *l = [Lesson new]; l.record = row; next = l; }
    [self.navigationController pushViewController:next animated:YES];
}
@end

@interface LegacyDelegate : UIResponder <UIApplicationDelegate>
@property(nonatomic,strong) UIWindow *window;
@end
@implementation LegacyDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)options {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    Catalog *catalog = [[Catalog alloc] initWithStyle:UITableViewStyleGrouped];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:catalog];
    nav.navigationBar.tintColor = Accent();
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible]; return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool { return UIApplicationMain(argc, argv, nil, NSStringFromClass([LegacyDelegate class])); }
}
