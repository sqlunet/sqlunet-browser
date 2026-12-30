#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

#$1==:browser: :browserfn: :browservn: :browserwn: :browseroewn: :browsersn: or null

WARNINGS='--warning-mode all'

function rungradle(){
        export JAVA_HOME=/mnt/data/devtools/jdk-17
        ./gradlew $WARNINGS "$@"
}

# start
case "$1" in
-z)
	shift
	echo "stop daemon"
	rungradle --stop
	echo "clean task"
	rungradle clean
	;;
*)
	echo "using current daemon"
	;;
esac

# determine which project
which=
if [[ "$1" == "--*" ]]; then
        which=$1
        shift
fi

echo "project=${which} args=$*"
if rungradle "${which}bundleRelease" "$@"; then
	echo "success"
else
	echo "failed"
fi

