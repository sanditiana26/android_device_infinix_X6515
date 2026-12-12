#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6515

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-impl \
    android.hardware.boot@1.0-service \
    bootctrl.mt6761

# Salin biner TEE & Keymaster
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/vendor/bin/mcDriverDaemon:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/bin/mcDriverDaemon \
    $(LOCAL_PATH)/recovery/root/vendor/bin/hw/android.hardware.gatekeeper@1.0-service:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/bin/hw/android.hardware.gatekeeper@1.0-service \
    $(LOCAL_PATH)/recovery/root/vendor/bin/hw/android.hardware.keymaster@4.1-service.trustonic:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/bin/hw/android.hardware.keymaster@4.1-service.trustonic

# Salin library pendukung (.so)
VENDOR_LIBS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/*.so) $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/hw/*.so)
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_LIBS),\
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(f)))

# Salin file service init (.rc) vendor
VENDOR_INITS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/etc/init/*.rc)
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_INITS),\
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(f)))

# Salin driver & trustlet TEE (.drbin & .tlbin)
VENDOR_DRBINS := \
    $(wildcard $(LOCAL_PATH)/recovery/root/vendor/app/mcRegistry/*.drbin) \
    $(wildcard $(LOCAL_PATH)/recovery/root/vendor/app/mcRegistry/*.tlbin)
PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_DRBINS),\
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(f)))

# Salin firmware layar sentuh ke lokasi standar kernel
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/focaltech_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/focaltech_ts_fw.bin

# Salin file konfigurasi init dan fstab
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6761.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6761.rc \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/recovery.fstab
