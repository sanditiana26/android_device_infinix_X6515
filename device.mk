#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X6515

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    lk \
    logo \
    md1img \
    odmdtbo \
    product \
    spmfw \
    sspm \
    system \
    tee \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-service

PRODUCT_PACKAGES += \
    bootctrl.mt6761 \
    bootctrl.mt6761.recovery

# Update engine
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

PRODUCT_PACKAGES_DEBUG += \
    update_engine_client

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Health HAL
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service

# API level
PRODUCT_SHIPPING_API_LEVEL := 31
BOARD_SHIPPING_API_LEVEL := 31

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Fstab & TWRP flags
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/vendor/etc/recovery.fstab \
    $(LOCAL_PATH)/twrp.flags:recovery/root/system/etc/twrp.flags \
    $(LOCAL_PATH)/twrp.flags:recovery/root/vendor/etc/twrp.flags

# Init RC recovery
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6761.rc:recovery/root/init.recovery.mt6761.rc

# Salin vendor/bin (file utama & sub-folder hw secara terpisah)
VENDOR_BINS := $(filter-out %/hw, $(wildcard $(LOCAL_PATH)/recovery/root/vendor/bin/*))
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_BINS), \
    $(f):recovery/root/vendor/bin/$(notdir $(f)))

VENDOR_HW_BINS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/bin/hw/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_HW_BINS), \
    $(f):recovery/root/vendor/bin/hw/$(notdir $(f)))

# Salin vendor/lib64 (file utama & sub-folder hw / drm secara terpisah)
VENDOR_LIBS := $(filter-out %/hw %/drm, $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/*))
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_LIBS), \
    $(f):recovery/root/vendor/lib64/$(notdir $(f)))

VENDOR_HW_LIBS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/hw/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_HW_LIBS), \
    $(f):recovery/root/vendor/lib64/hw/$(notdir $(f)))

VENDOR_DRM_LIBS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/drm/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_DRM_LIBS), \
    $(f):recovery/root/vendor/lib64/drm/$(notdir $(f)))

# Salin firmware Trustonic (.drbin) & layar sentuh FocalTech
VENDOR_DRBINS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/app/mcRegistry/*.drbin)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_DRBINS), \
    $(f):recovery/root/vendor/app/mcRegistry/$(notdir $(f)))

VENDOR_FIRMWARES := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/firmware/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_FIRMWARES), \
    $(f):recovery/root/vendor/firmware/$(notdir $(f)))

# Kernel modules (jika ada)
VENDOR_MODULES := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib/modules/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_MODULES), \
    $(f):recovery/root/vendor/lib/modules/$(notdir $(f)))
