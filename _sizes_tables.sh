#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou
#

source define_colors.sh

fromwhere="data2/dist/"

projects="$*"
if [ -z "${projects}" ];then
  projects="top oewn wn vn fn sn"
fi
for project in ${projects}; do
  >&2 echo -e "${M}${project}${Z}"
  if [ "${project}" == "top" ]; then
    tag=
  else
    tag="-${project}"
  fi
  ./_sizes_tables.py "${fromwhere}" "sqlunet${tag}.sqlite"
done
