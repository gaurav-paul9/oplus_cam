# vendor_oplus_cam/camera-vendor.mk
# OOS Camera + Gallery for OnePlus 12R (aston) on Lunaris AOSP
# Inherits from device/oneplus/aston/device.mk via:
#   $(call inherit-product, vendor/oplus/camera/camera-vendor.mk)

PRODUCT_PACKAGES += \
    OplusCamera \
    OppoGallery2 \
    libapsfixup

# Camera system properties
PRODUCT_PRODUCT_PROPERTIES += \
    persist.vendor.camera.provider.package.name=com.oplus.camera \
    persist.vendor.camera.privapp.list=com.oplus.camera \
    vendor.camera.aux.packagelist2=com.oplus.camera,com.android.camera.cts \
    vendor.camera.aux.packagelist=com.oplus.camera \
    persist.vendor.camera.appearance.val=0 \
    persist.vendor.camera.privapp.list=com.oplus.camera \
    persist.vendor.camera.stats.battery.stats.fps.on=2 \
    vendor.qti.camera.aux.packagelist=com.oplus.camera

# ODM permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/system/product/etc/permissions/com.oplus.camera.unit.sdk_product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.oplus.camera.unit.sdk_product.xml

# System sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(LOCAL_PATH)/sepolicy/vendor

# Camera service extension support
PRODUCT_PACKAGES += \
    com.oplus.camera.unit.sdk \
    com.oplus.camera.unit.sdk.adapter

# Add camera libs to vendor public.libraries for sphal namespace access
$(warning vendor_oplus_cam: camera libs added to public.libraries.txt via overlay)
