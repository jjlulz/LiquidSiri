#import "Shared/LGLiveBackdropView.h"
#import "IOS12Compat.h"

@implementation LiquidGlassView {
    UIVisualEffectView *_blurView;
    CAGradientLayer *_shine;
}
- (instancetype)initWithFrame:(CGRect)frame wallpaper:(UIImage *)wallpaper wallpaperOrigin:(CGPoint)origin {
    if ((self = [super initWithFrame:frame])) {
        _wallpaperImage = wallpaper; _wallpaperOrigin = origin;
        self.backgroundColor = [UIColor colorWithWhite:0.78 alpha:0.16];
        self.opaque = NO; self.clipsToBounds = YES;
        _blurView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleLight]];
        _blurView.frame = self.bounds; _blurView.autoresizingMask = UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
        _blurView.alpha = 0.42; [self addSubview:_blurView];
        _shine = [CAGradientLayer layer];
        _shine.colors = @[(id)[UIColor colorWithWhite:1 alpha:0.55].CGColor,(id)[UIColor colorWithWhite:1 alpha:0.04].CGColor,(id)[UIColor colorWithWhite:1 alpha:0.18].CGColor];
        _shine.locations = @[@0,@0.48,@1]; _shine.startPoint = CGPointMake(0,0); _shine.endPoint = CGPointMake(1,1);
        [self.layer addSublayer:_shine];
        self.layer.borderWidth = 1.0; self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.72].CGColor;
        self.layer.shadowColor = [UIColor whiteColor].CGColor; self.layer.shadowOpacity = 0.18; self.layer.shadowRadius = 8;
        self.cornerRadius = MIN(frame.size.width, frame.size.height) * 0.45;
    } return self;
}
- (void)layoutSubviews { [super layoutSubviews]; _shine.frame = self.bounds; self.layer.cornerRadius = MAX(0,_cornerRadius); _blurView.layer.cornerRadius = self.layer.cornerRadius; _blurView.clipsToBounds = YES; }
- (void)setCornerRadius:(CGFloat)v { _cornerRadius=v; [self setNeedsLayout]; }
- (void)setBlur:(CGFloat)v { _blur=v; _blurView.alpha = MIN(0.65,MAX(0.15,0.25+v*0.08)); }
- (void)setSpecularOpacity:(CGFloat)v { _specularOpacity=v; _shine.opacity=MIN(1,MAX(0,v)); }
- (void)setBezelWidth:(CGFloat)v { _bezelWidth=v; self.layer.borderWidth=MIN(3,MAX(0.5,v/12.0)); }
- (void)setRefractionScale:(CGFloat)v { _refractionScale=v; _shine.transform=CATransform3DMakeScale(1.0+MIN(0.12,v*0.02),1,1); }
- (void)updateOrigin {}
- (void)scheduleDraw { [self setNeedsLayout]; }
@end

@implementation LGLiveBackdropView
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName filterType:(NSString *)filterType {
    if ((self=[super initWithFrame:frame])) { self.backgroundColor=[UIColor colorWithWhite:0.12 alpha:0.18]; self.opaque=NO; self.layer.cornerRadius=22; self.layer.borderWidth=1; self.layer.borderColor=[UIColor colorWithWhite:1 alpha:0.15].CGColor; }
    return self;
}
@end

@interface LGCompatWaveView : UIView
@property(nonatomic,assign) CGFloat power;
@end
@implementation LGCompatWaveView {
    CAShapeLayer *_wave;
    CADisplayLink *_displayLink;
    CGFloat _phase;
}
- (instancetype)initWithFrame:(CGRect)frame { if((self=[super initWithFrame:frame])) { self.backgroundColor=UIColor.clearColor; _wave=[CAShapeLayer layer]; _wave.strokeColor=[UIColor colorWithWhite:1 alpha:0.95].CGColor; _wave.fillColor=UIColor.clearColor.CGColor; _wave.lineWidth=2.2; _wave.lineCap=kCALineCapRound; [self.layer addSublayer:_wave]; _displayLink=[CADisplayLink displayLinkWithTarget:self selector:@selector(tick)]; [_displayLink addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes]; } return self; }
- (void)dealloc { [_displayLink invalidate]; }
- (void)layoutSubviews { [super layoutSubviews]; _wave.frame=self.bounds; [self tick]; }
- (void)tick { _phase+=0.09; CGFloat w=CGRectGetWidth(self.bounds),h=CGRectGetHeight(self.bounds); if(w<=0||h<=0)return; UIBezierPath *p=[UIBezierPath bezierPath]; for(int i=0;i<=48;i++){ CGFloat x=w*i/48.0; CGFloat n=(CGFloat)i/48.0; CGFloat envelope=sin(n*M_PI); CGFloat y=h*0.5+sin(n*4*M_PI+_phase)*envelope*(2.0+_power*13.0); if(i==0)[p moveToPoint:CGPointMake(x,y)];else[p addLineToPoint:CGPointMake(x,y)]; } _wave.path=p.CGPath; }
@end
@implementation WaveManager { CGFloat _target; }
+ (instancetype)shared { static WaveManager *m; static dispatch_once_t once; dispatch_once(&once,^{m=[self new];}); return m; }
- (void)startRecording {}
- (void)stopRecording { self.power=0; }
- (UIView *)createWaveViewWithFrame:(CGRect)frame { LGCompatWaveView *v=[[LGCompatWaveView alloc]initWithFrame:frame]; v.power=self.power; return v; }
- (void)setPower:(CGFloat)p { _power=p; }
- (void)updateTargetPower:(NSNumber *)p { _target=MIN(1,MAX(0,p.floatValue)); self.power=_target; }
@end
