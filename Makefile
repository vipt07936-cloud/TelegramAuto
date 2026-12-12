
ARCHS = arm64
TARGET = iphone:clang:latest:13.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TelegramAuto

TelegramAuto_FILES = TelegramAuto.xm
TelegramAuto_FRAMEWORKS = UIKit Foundation
TelegramAuto_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
