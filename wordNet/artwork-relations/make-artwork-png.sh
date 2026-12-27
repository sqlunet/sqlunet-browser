#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

dirtest=test
dirsrc=composite

source lib-artwork.sh

# T E S T

testres=128
echo -e "${Y}Temp${Z} ${B}$r ${testres}${Z}"
dirdest="${dirtest}"
mkdir -p ${dirdest}
lists_svg2png ${testres} "${dirsrc}" "${dirdest}" ""

