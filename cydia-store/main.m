// Cydia Retro6 (internal): a tiny iOS 6 app that shows the Cydia-styled Retro6 store page
// served by the host on
// 127.0.0.1. All repository and download work happens in Retro6 itself, so repos stay in sync.

typedef signed char BOOL;
#define YES ((BOOL)1)
#define NO ((BOOL)0)
#define nil ((id)0)
typedef float CGFloat;
typedef int NSInteger;
typedef unsigned int NSUInteger;
typedef struct { CGFloat x, y; } CGPoint;
typedef struct { CGFloat width, height; } CGSize;
typedef struct { CGPoint origin; CGSize size; } CGRect;
typedef struct objc_class *Class;
typedef struct objc_object { Class isa; } *id;
typedef struct objc_selector *SEL;

static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h) {
    CGRect r = {{x, y}, {w, h}};
    return r;
}

__attribute__((objc_root_class))
@interface NSObject {
    Class isa;
}
+ (id)alloc;
+ (Class)class;
- (id)init;
- (id)retain;
- (oneway void)release;
- (id)autorelease;
@end

@class NSString, NSDictionary, NSURL, NSURLRequest, UIWebView, UIWindow, UIApplication;

@interface NSString : NSObject
@end

@interface NSURL : NSObject
+ (id)URLWithString:(NSString *)string;
@end

@interface NSURLRequest : NSObject
+ (id)requestWithURL:(NSURL *)url;
@end

@interface UIResponder : NSObject
@end

@interface UIApplication : UIResponder
+ (UIApplication *)sharedApplication;
- (void)setStatusBarHidden:(BOOL)hidden;
@end

@interface UIView : UIResponder
- (id)initWithFrame:(CGRect)frame;
@end

@interface UIWebView : UIView
- (void)loadRequest:(NSURLRequest *)request;
- (void)setScalesPageToFit:(BOOL)scales;
@end

@interface UIViewController : UIResponder
- (UIView *)view;
- (void)setView:(UIView *)view;
- (void)viewDidLoad;
@end

@interface UIWindow : UIView
- (void)makeKeyAndVisible;
- (void)setRootViewController:(UIViewController *)controller;
@end

extern int UIApplicationMain(int argc, char *argv[], NSString *principal, NSString *delegate);

@interface StoreController : UIViewController {
    UIWebView *web;
}
@end

@implementation StoreController
- (void)loadView {
    web = [[UIWebView alloc] initWithFrame:CGRectMake(0, 0, 320, 480)];
    [web setScalesPageToFit:NO];
    [self setView:web];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    NSURL *url = [NSURL URLWithString:@"http://127.0.0.1:47931/cydia.html"];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    [web loadRequest:request];
}
@end

@interface StoreDelegate : UIResponder {
    UIWindow *window;
}
@end

@implementation StoreDelegate
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)options {
    [application setStatusBarHidden:YES];
    window = [[UIWindow alloc] initWithFrame:CGRectMake(0, 0, 320, 480)];
    StoreController *controller = [[StoreController alloc] init];
    [window setRootViewController:controller];
    [window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char *argv[]) {
    return UIApplicationMain(argc, argv, nil, @"StoreDelegate");
}
