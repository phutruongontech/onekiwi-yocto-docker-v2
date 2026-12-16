#!/bin/bash

cd openwrt

# Put the board config (e.g. from EMEC) at ../config/ls1012a.config
# Otherwise run: make menuconfig
#   Target System  : NXP Layerscape
#   Subtarget      : ARMv8 64-bit based boards
#   Target Profile : LS1012A RDB
if [ -f ../config/ls1012a.config ]; then
    cp ../config/ls1012a.config .config
fi

make defconfig
make download -j8
make -j$(nproc) || make -j1 V=s
