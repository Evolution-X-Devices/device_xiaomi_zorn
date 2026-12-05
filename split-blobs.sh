#!/bin/bash
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

set -e

ANDROID_ROOT="$(dirname "$0")/../../.."

for f in \
    vendor/xiaomi/zorn/radio/modem.img \
    vendor/xiaomi/zorn/radio/modemfirmware.img \
    vendor/xiaomi/zorn-miuicamera/proprietary/product/priv-app/MiuiCamera/MiuiCamera.apk; do
    f="${ANDROID_ROOT}/${f}"
    if [ "$1" = "--join" ]; then
        [ -f "${f}.part00" ] || continue
        [ -f "${f}" ] && [ -z "$(find "${f}".part* -newer "${f}")" ] && continue
        cat "${f}".part* > "${f}.tmp"
        mv "${f}.tmp" "${f}"
    else
        [ -f "${f}" ] || continue
        rm -f "${f}".part*
        split -b 45m -d -a 2 "${f}" "${f}.part"
    fi
done
