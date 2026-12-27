#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

source define_colors.sh
source find-script-artwork.sh

MAKE=true
if [ "$1" == "-C" ]; then
	MAKE=
fi

thisdir="$(dirname "$(readlink -m "$0")")"
thisdir="$(readlink -m "${thisdir}")"

if [ -n "${MAKE}" ]; then
  echo "M A K I N G"
	for s in ${scripts}; do
		d=$(dirname "$s")
		echo -e "${Y}${d}${Z}"
		pushd "${d}" > /dev/null || exit
		./make-artwork.sh
		popd > /dev/null || exit
	done
fi

source ./lib-artwork.sh

echo "C H E C K I N G"
modules=$(for s in ${scripts}; do readlink -m "$(dirname "$s")"/..; done | sort -u)
for m in ${modules}; do
	if [[ "${m}" =~ .*common/reference.* ]]; then
		continue
	fi
	echo -e "${B}${m}${Z}"
	d=$m/src/main
	if [ ! -e "${d}" ]; then
		echo -e "${d} ${R}!EXISTS${Z}"
		continue
	fi
	find "${d}" -name 'selector*.png' -exec touch {} \;
	find "${d}" -name 'drawer*.png' -exec touch {} \;
	check_dir "${d}"
done

