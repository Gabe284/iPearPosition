ARCHS = armv7
TARGET = iphone:clang:9.3:9.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = iPearPosition
PACKAGE_VERSION = 0.1.0

iPearPosition_FILES = $(wildcard iPearPosition/*.m)
iPearPosition_FRAMEWORKS = UIKit Foundation QuartzCore
iPearPosition_CFLAGS = -fobjc-arc -Wall
iPearPosition_INSTALL_PATH = /Applications

include $(THEOS_MAKE_PATH)/application.mk
