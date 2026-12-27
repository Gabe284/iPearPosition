ARCHS = armv7
TARGET = iphone:clang:latest:9.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = iPearPosition

iPearPosition_FILES = $(wildcard iPearPosition/*.m)
iPearPosition_FRAMEWORKS = UIKit Foundation
iPearPosition_CFLAGS = -fobjc-arc
iPearPosition_INSTALL_PATH = /Applications

include $(THEOS_MAKE_PATH)/application.mk
