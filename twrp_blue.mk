$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/xiaomi/blue/device.mk)

PRODUCT_DEVICE := blue
PRODUCT_NAME := twrp_blue
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi A3
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
