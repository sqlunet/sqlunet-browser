#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

in=$1
out=$2
xsl=$3
html=$4
dtd=$5
#echo "$in -> $out ($xsl)" 
java -classpath "XsltTransformer.jar" bsys.xml.transformer.Main "$in" "$out" "$xsl" "$html" "$dtd"
