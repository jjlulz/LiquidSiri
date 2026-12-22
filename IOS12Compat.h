#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, LGUpdateGroup) { LGUpdateGroupAll = 0 };
@interface LiquidGlassView : UIView
@property(nonatomic,strong) UIImage *wallpaperImage;
@property(nonatomic,assign) CGPoint wallpaperOrigin;
@property(nonatomic,assign) CGFloat cornerRadius, bezelWidth, glassThickness, refractionScale, refractiveIndex, specularOpacity, blur, wallpaperScale;
@property(nonatomic,assign) NSInteger updateGroup;
- (instancetype)initWithFrame:(CGRect)frame wallpaper:(UIImage *)wallpaper wallpaperOrigin:(CGPoint)origin;
- (void)updateOrigin;
- (void)scheduleDraw;
@end
@interface LGLiveBackdropView : UIView
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName filterType:(NSString *)filterType;
@end
@interface WaveManager : NSObject
@property(nonatomic,assign) CGFloat power;
+ (instancetype)shared;
- (void)startRecording;
- (void)stopRecording;
- (UIView *)createWaveViewWithFrame:(CGRect)frame;
- (void)updateTargetPower:(NSNumber *)power;
@end
