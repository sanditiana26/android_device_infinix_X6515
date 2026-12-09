#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6515

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-impl \
    android.hardware.boot@1.0-service \
    bootctrl.mt6761

PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload

# Salin biner, init rc, dan library dekripsi ke ramdisk vendor
VENDOR_DECRYPT_FILES := $(shell find $(LOCAL_PATH)/recovery/root/vendor -type f \
    \( -name "*gatekeeper*" -o -name "*keymaster*" -o -name "*trustonic*" \
    -o -name "*kmsetkey*" -o -name "*beanpod*" -o -name "*tee*" -o -name "*mobicore*" \
    -o -name "*mcDriver*" -o -name "*.rc" \) 2>/dev/null)

PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_DECRYPT_FILES),\
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(f)))

# Salin file konfigurasi teks (rc, fstab, flags) tanpa memicu error biner
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6761.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6761.rc \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \

