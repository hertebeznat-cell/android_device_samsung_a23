#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/a23

# API levels
PRODUCT_SHIPPING_API_LEVEL := 31

# ART
# The 4.19 kernel lacks some of the mremap features the userfaultfd GC needs.
PRODUCT_ENABLE_UFFD_GC := false

PRODUCT_DEXPREOPT_SPEED_APPS += \
    NexusLauncherRelease \
    SettingsGoogle \
    SystemUIGoogle

# Audio
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_ODM)/etc/audio_policy_configuration.xml \
    $(DEVICE_PATH)/configs/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_ODM)/etc/audio_policy_configuration_a2dp_offload_disabled.xml \
    $(DEVICE_PATH)/configs/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_ODM)/etc/audio_policy_volumes.xml \
    $(DEVICE_PATH)/configs/audio/bluetooth_audio_policy_configuration.xml:$(TARGET_COPY_OUT_ODM)/etc/bluetooth_audio_policy_configuration.xml \
    $(DEVICE_PATH)/configs/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_ODM)/etc/default_volume_tables.xml \
    $(DEVICE_PATH)/configs/audio/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_ODM)/etc/r_submix_audio_policy_configuration.xml

# Bluetooth
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/vintf/odm_bluetooth_audio.xml:$(TARGET_COPY_OUT_ODM)/etc/vintf/manifest/android.hardware.bluetooth.audio@2.0.xml

# Call audio (tells the stock audio HAL which SIM a call is on)
PRODUCT_PACKAGES += \
    A23CallAudio

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_SUPER_PARTITION := false

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd

# Fingerprint
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.fingerprint.xml

# Init
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/etc/fstab.default:$(TARGET_COPY_OUT_RAMDISK)/fstab.default \
    $(DEVICE_PATH)/rootdir/etc/init/init.a23.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.a23.rc \
    $(DEVICE_PATH)/rootdir/etc/init/init.a23.perf.rc:$(TARGET_COPY_OUT_ODM)/etc/init/init.a23.perf.rc

# Media
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/seccomp/samsung.software.media.c2-base-policy:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/seccomp_policy/samsung.software.media.c2-base-policy

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResA23 \
    WifiResA23

# RIL (tells the stock RIL that the framework is ready to receive SMS)
PRODUCT_PACKAGES += \
    A23SehRadio

# Sensors (proximity from the touch controller's ear detection)
PRODUCT_PACKAGES += \
    sensors.a23_proximity

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/sensors/hals.conf:$(TARGET_COPY_OUT_ODM)/etc/sensors/hals.conf

# SELinux (the stock vendor policy targets API 30)
PRODUCT_PACKAGES += \
    plat_30.0.cil \
    system_ext_30.0.cil \
    product_30.0.cil \
    30.0.compat.cil \
    system_ext_30.0.compat.cil

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# VINTF
PRODUCT_PACKAGES += \
    framework_compatibility_matrix.5.xml

# VNDK
PRODUCT_EXTRA_VNDK_VERSIONS := 30

# zram
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/zram/fstab.ramplus:$(TARGET_COPY_OUT_ODM)/etc/fstab.ramplus

# Inherit from the proprietary version
$(call inherit-product, vendor/samsung/a23/a23-vendor.mk)
