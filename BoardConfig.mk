DEVICE_PATH := device/xiaomi/blue

# Build flags
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true

# Architecture (64-bit GKI kernel)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

# Boot / Recovery (v2 hanya untuk build ramdisk; repack akhir tetap v4 di vendor_boot_a)
TARGET_NO_BOOTLOADER := true
TARGET_NO_KERNEL := false
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_FLASH_BLOCK_SIZE := 262144

# Dynamic Partitions (Redmi A3 blue)
BOARD_SUPER_PARTITION_SIZE := 4563402752
BOARD_SUPER_PARTITION_GROUPS := xiaomi_dynamic_partitions
BOARD_XIAOMI_DYNAMIC_PARTITIONS_SIZE := 4559208448
BOARD_XIAOMI_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    system system_ext vendor product vendor_dlkm odm_dlkm

# Filesystems & Metadata
BOARD_USES_METADATA_PARTITION := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab
TARGET_OTA_ASSERT_DEVICE := blue,blue_id

# Display, Backlight & Thermal
TARGET_SCREEN_WIDTH := 720
TARGET_SCREEN_HEIGHT := 1650
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TW_THEME := portrait_hdpi
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 2047
TW_DEFAULT_BRIGHTNESS := 1024
TW_SCREEN_BLANK_ON_BOOT := false
TW_CUSTOM_CPU_TEMP_PATH := "/tmp/cpu_temp"
TW_NO_HAPTICS := true

# USB ConfigFS (fix ADB Sideload & MTP)
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_NO_LEGACY_PROPS := true

# TWRP Features
TW_USE_TOOLBOX := true
TW_HAS_MTP := true
TW_INCLUDE_FASTBOOTD := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_REPACKTOOLS := true
TW_DEVICE_VERSION := blue-bringup-v2

# Hindari bentrok symlink root/vendor vs direktori recovery/root/vendor saat rsync
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
