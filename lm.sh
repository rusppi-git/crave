#!/bin/bash

# cleanup
rm -rf .repo/local_manifests

# init src
repo init -u https://github.com/LumineDroid/platform_manifest -b bellflower --git-lfs

# sync src
/opt/crave/resync.sh || repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
# to be safe
/opt/crave/resync.sh || repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags

# cleanup 2
rm -rf device/xiaomi/fog
rm -rf vendor/xiaomi/fog
rm -rf device/xiaomi/fog-kernel
rm -rf hardware/xiaomi
rm -rf vendor/xiaomi/camera
rm -rf packages/apps/ViPER4AndroidFX
rm -rf packages/apps/Updater
rm -rf vendor/lumine
rm -rf out/target/product/fog

# clone device stuffs and others
git clone https://github.com/rusppi-git/device_xiaomi_fog.git device/xiaomi/fog -b lumine --depth 1
git clone https://github.com/rusppi-git/vendor_xiaomi_fog.git vendor/xiaomi/fog -b 25qx-staging --depth 1
git clone https://github.com/rusppi-git/device_xiaomi_fog-kernel.git device/xiaomi/fog-kernel -b ksu-and-bpf --depth 1
git clone https://github.com/LineageOS/android_hardware_xiaomi.git hardware/xiaomi -b lineage-23.2 --depth 1
git clone https://gitea.com/asterixiverz/vendor_xiaomi_fog-miuicamera.git vendor/xiaomi/camera --depth 1
git clone https://github.com/Evolution-X-Devices/packages_apps_ViPER4AndroidFX.git packages/apps/ViPER4AndroidFX -b bka --depth 1
git clone https://github.com/rusppi-git/lup.git packages/apps/Updater -b fog --depth 1
git clone https://github.com/rusppi-git/platform_vendor_lumine.git vendor/lumine -b bellflower --depth 1

# export flags
export TZ=Asia/Dhaka
export BUILD_USERNAME=rusppi
export BUILD_HOSTNAME=crave
export WITH_GMS=true
export TARGET_BUILD_VARIANT=user

# build ROM
. build/envsetup.sh
lunch fog-bp4a-user
m installclean
mka bacon
