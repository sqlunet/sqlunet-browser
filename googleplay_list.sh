#!/bin/bash


#
# Copyright (c) 2026. Bernard Bou
#

source define_colors.sh

packages="
org.sqlunet.browser
org.sqlunet.browser.fn
org.sqlunet.browser.vn
org.sqlunet.browser.wn
org.sqlunet.browser.ewn
org.sqlunet.browser.sn
"

echo -en "${M}"
./find-version.sh
echo -en "${Z}"

source "$DEVTOOLS_HOME/python/.venv_googleplay_api/bin/activate"
for p in ${packages}; do
	echo -e "${YELLOW}${p}${RESET}"
	python googleplay_list.py "${p}"
	echo
done
deactivate