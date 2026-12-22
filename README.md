# shiba-patches
Source changes to LineageOS 18.1 for the Google Pixel 8 (shiba). There is a patch per project at `patches/<project path>`. Apply these from the root of a lineage-18.1 branch tree:

```
shiba-patches/shiba-patches/apply.sh .
```

All patches keep the license of the project it applies to.

### Patches applied to the projects

```
bionic       Makes libc compatible with the modern Android vendor.
bootable     Lets recovery install .zip files such as GApps.
external     Adds library and SELinux tooling support for the modern vendor.
frameworks   Connects the framework to the vendor's AIDL hardware services.
hardware     Adjusts HAL libraries and accepts the newer vendor interface.
packages     Fixes NFC and Settings crashes.
system       Adapts core system services and SELinux policy to the modern vendor.
```
