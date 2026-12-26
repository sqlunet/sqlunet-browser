#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou
#

RELEASE_NAME="$1"
if [ -z "${RELEASE_NAME}" ]; then
	V=$(./find-version.sh)
	RELEASE_NAME="I${V}"
	echo "Version name ${RELEASE_NAME}"
fi
RECENT_CHANGES="$2"
if [ -z "${RECENT_CHANGES}" ]; then
	RECENT_CHANGES="Fixes"
fi
DIR=dist/releases
PACKAGE=org.sqlunet.browser.ewn
AAB=browseroewn

source define_colors.sh

echo -e "${Y}${PACKAGE}${Z}"
source "$DEVTOOLS_HOME/python/.venv_googleplay_api/bin/activate"
python googleplay_upload_aab.py \
	${PACKAGE} \
	"${RELEASE_NAME}" \
	"${RECENT_CHANGES}" \
	${DIR}/${AAB}-release.aab
deactivate
