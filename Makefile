ARCHS = arm64
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TikTokLiteBoost

TikTokLiteBoost_FILES = Tweak.x
TikTokLiteBoost_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
