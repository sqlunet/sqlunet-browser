#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

source "./lib-artwork.sh"

if [ -z "$1" ]; then
	echo "Specify dir"
	exit 1
fi
wherefrom="$1/artwork"
wherefrom=$(readlink -m "${wherefrom}")

whereto="$2"
if [ -z "${whereto}" ]; then
	whereto="${wherefrom}/../images"
fi
whereto=$(readlink -m "${whereto}")

pushd "${wherefrom}" > /dev/null || exit
echo -n 'from '
pwd
mkdir -p "${whereto}"
for f in *.svg; do
	make_icon "${f}" 32 "${whereto}" h
done
popd > /dev/null || exit

