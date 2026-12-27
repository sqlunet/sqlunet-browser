#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

whereto=$1
whereto=$(readlink -m "${whereto}")

mkdir -p "${whereto}/images"
mkdir -p "${whereto}/relations/images"

for d in xnet wordnet verbnet propbank framenet bnc syntagnet; do
	./make-artwork.sh "$d" "${whereto}/images"
done

