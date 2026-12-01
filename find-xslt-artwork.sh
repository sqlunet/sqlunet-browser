#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou
#

thisdir=$(dirname "$(readlink -m "$0")")
thisdir=$(readlink -m "${thisdir}")

res=$(find . -type d -path './*/src/main/resources')

source define_colors.sh

for r in ${res}; do

	scripts=$(find "${r}" -name '*.xsl')
	for s in ${scripts}; do
		d=$(dirname "$s")
		echo -e "${MAGENTA}${d}${RESET}"
		echo -e "${YELLOW}${s}${RESET}"
		grep -o '[^\"]*png' "${s}" | sort -u
	done

done

