export TARGET := iphone:clang:latest:12.0
export ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LiquidSiri

LiquidSiri_FILES = Tweak.x \
                   IOS12Compat.m \
                   Shared/LGLiveBackdropView.m

LiquidSiri_CFLAGS = -fobjc-arc \
                    -Wno-deprecated-declarations \
                    -Wno-unused-variable \
                    -Wno-unused-function

LiquidSiri_FRAMEWORKS = UIKit Foundation AVFoundation Accelerate QuartzCore CoreMotion
LiquidSiri_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += liquidsiriprefs
include $(THEOS_MAKE_PATH)/aggregate.mk
