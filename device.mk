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

# Salin HANYA biner, library, dan driver TEE/dekripsi (abaikan modules & file besar >500KB)
VENDOR_FILES := $(shell find $(LOCAL_PATH)/recovery/root/vendor -type f -size -500k \
    ! -path "*/modules/*" \
    ! -name "*.gitkeep" \
    \( -path "*/bin/*" -o -path "*/lib64/*" -o -path "*/app/mcRegistry/*.drbin" -o -path "*/firmware/*" \) 2>/dev/null)

PRODUCT_COPY_FILES += $(foreach f,$(VENDOR_FILES),\
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/$(patsubst $(LOCAL_PATH)/recovery/root/%,%,$(f)))

# Salin firmware layar sentuh ke dua lokasi standar kernel
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/focaltech_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/focaltech_ts_fw.bin \
    $(LOCAL_PATH)/prebuilt/focaltech_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/focaltech_ts_fw.bin

# Salin file konfigurasi init dan fstab
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6761.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6761.rc \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/recovery.fstab
