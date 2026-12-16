#!/bin/bash

# OpenWrt 23.05.5 (kernel 5.15.167) - same base as EMEC NEXATUS V2.0 firmware
git clone https://git.openwrt.org/openwrt/openwrt.git
cd openwrt
git checkout v23.05.5

./scripts/feeds update -a
./scripts/feeds install -a

echo "Sources for OpenWrt 23.05.5 (NXP LS1012A) downloaded."
