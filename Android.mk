#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifneq ($(filter X6515 Infinix-X6515,$(TARGET_DEVICE)),)
include $(call all-subdir-makefiles,$(LOCAL_PATH))

# 1. Salin HANYA biner dekripsi (gatekeeper & keymaster) di vendor/bin
define add-vendor-bin-prebuilt
include $$(CLEAR_VARS)
LOCAL_MODULE := x6515_bin_$(notdir $(1))
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(1))
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_SRC_FILES := $(patsubst $(LOCAL_PATH)/%,%,$(1))
LOCAL_MODULE_PATH := $$(TARGET_RECOVERY_ROOT_OUT)/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(dir $(1)))
include $$(BUILD_PREBUILT)
endef

VENDOR_BIN_FILES := $(shell find $(LOCAL_PATH)/recovery/root/vendor/bin -type f \( -name "*gatekeeper*" -o -name "*keymaster*" \) 2>/dev/null)
$(foreach f,$(VENDOR_BIN_FILES),$(eval $(call add-vendor-bin-prebuilt,$(f))))

# 2. Salin HANYA library dekripsi (gatekeeper, keymaster, trustonic, kmsetkey) di vendor/lib & lib64
define add-vendor-other-prebuilt
include $$(CLEAR_VARS)
LOCAL_MODULE := x6515_lib_$(notdir $(1))
LOCAL_INSTALLED_MODULE_STEM := $(notdir $(1))
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES := $(patsubst $(LOCAL_PATH)/%,%,$(1))
LOCAL_MODULE_PATH := $$(TARGET_RECOVERY_ROOT_OUT)/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(dir $(1)))
include $$(BUILD_PREBUILT)
endef

VENDOR_OTHER_FILES := $(shell find $(LOCAL_PATH)/recovery/root/vendor -mindepth 1 -maxdepth 1 ! -name "bin" -exec find {} -type f \( -name "*gatekeeper*" -o -name "*keymaster*" -o -name "*trustonic*" -o -name "*kmsetkey*" -o -name "*beanpod*" -o -name "*tee*" \) \; 2>/dev/null)
$(foreach f,$(VENDOR_OTHER_FILES),$(eval $(call add-vendor-other-prebuilt,$(f))))

endif
