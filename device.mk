LOCAL_PATH := device/infinix/X6515

# API Level (wajib untuk kecocokan FBE v2 / Keymaster Android 12)
PRODUCT_SHIPPING_API_LEVEL := 31

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Boot control HAL (hanya versi minimal recovery untuk ganti slot A/B)
PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-service \
    bootctrl.mt6761.recovery

# Fstab
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/vendor/etc/recovery.fstab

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

#VENDOR_DRM_LIBS := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib64/drm/*)
#PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_DRM_LIBS), \
#  $(f):recovery/root/vendor/lib64/drm/$(notdir $(f)))


# Salin seluruh firmware Trustonic (.drbin, .tlbin, .tabin) & layar sentuh FocalTech
VENDOR_MCREGISTRY := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/app/mcRegistry/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_MCREGISTRY), \
    $(f):recovery/root/vendor/app/mcRegistry/$(notdir $(f)))

VENDOR_FIRMWARES := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/firmware/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_FIRMWARES), \
    $(f):recovery/root/vendor/firmware/$(notdir $(f)))

# Kernel modules (jika ada)
VENDOR_MODULES := $(wildcard $(LOCAL_PATH)/recovery/root/vendor/lib/modules/*)
PRODUCT_COPY_FILES += $(foreach f, $(VENDOR_MODULES), \
    $(f):recovery/root/vendor/lib/modules/$(notdir $(f)))
