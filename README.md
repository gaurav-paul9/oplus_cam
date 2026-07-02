# vendor_oplus_cam
OOS Camera + Gallery module for OnePlus 12R (aston) on Lunaris AOSP.

## Usage in device.mk
```makefile
$(call inherit-product, vendor/oplus/camera/camera-vendor.mk)
```

## What this provides
- OplusCamera APK + OppoGallery2 APK
- Camera SDK JARs and permissions
- Oplus-fwk.jar (AlphaDroid 346KB version)
- cameraserver binary (patched: monotonic fix + deadlock fix + ext factory)
- libstagefright.so (patched: OPLUSHDR)
- 65 system/lib64 SOs (APS, camera processing, HIDL deps)
- 82 system_ext/lib64 SOs (camera support)
- 258 ODM patched SOs (5 need libui_oplus.so)
- 769 ODM camera configs
- 22 ODM init scripts
- 17 VINTF manifests
- 18 ODM HAL binaries
- libapsfixup.so (P010 interposer)
- libui_oplus.so (small-ABI ColorOS libui)
- libOplusSecurity.so (config decryption)
- 179+ sepolicy rules
- public.libraries.txt additions (19 camera libs)
- System camera properties

## Blob fixups applied
1. libui_oplus.so repointing (5 ODM blobs)
2. libAlgoProcess.so: graphics common V3→V7 + libapsfixup
3. libstdc++→libstdc++_vendor (4 blobs)
4. Symbol version clears (4 blobs)
5. graphics.allocator V1→V2 (4 blobs)
6. CameraHWConfiguration.config SystemCamera fix
7. libtinyxml2→v34 for provider
