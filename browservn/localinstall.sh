#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou
#

BT=$ANDROID_SDK_HOME/bundle-tool/bundletool-all-1.4.0.jar
TARGET=debug
AAB=build/outputs/bundle/${TARGET}/browservn-${TARGET}.aab
APKS=build/outputs/apks/${TARGET}.apks
APK=${APKS}/browservn-${TARGET}.apk

#adb root

java -jar ${BT} install-apks \
	--apks=${APKS}
