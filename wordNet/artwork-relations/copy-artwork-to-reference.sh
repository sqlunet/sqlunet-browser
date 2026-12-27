#!/bin/bash

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  local source_file=${BASH_SOURCE[1]}
  echo "Error in ${source_file}, line ${line_no} (exit code: ${exit_code})."
}
trap on_err ERR

source ./define_colors.sh
source define_relations.sh

thisdir=$(dirname "$(readlink -m "$0")")
thisdir="$(readlink -m "${thisdir}")"
dirdest=../../common/reference/wordnet/relations/artwork
dirsrc=composite

declare -A trans=(
['pos_a']='pos_a'
['pos_n']='pos_n'
['pos_r']='pos_r'
['pos_s']='pos_s'
['pos_v']='pos_v'
['pos']='pos'

['derivation_adj']='derivation_adj'
['has_domain']='has_domain'
['has_domain_region']='has_domain_region'
['has_domain_term']='has_domain_term'
['has_domain_topic']='has_domain_topic'
['domain_term']='domain_term'
['is_exemplified_by']='is_exemplified_by'
['exemplifies']='exemplifies'
['instance_hypernym']='instance_hypernym'
['instance_hyponym']='instance_hyponym'
['member_holonym']='member_holonym'
['member_meronym']='member_meronym'
['part_holonym']='part_holonym'
['part_meronym']='part_meronym'
['substance_holonym']='substance_holonym'
['substance_meronym']='substance_meronym'
['verb_group']='verb_group'

['role_roles']='role_roles'
['relations']='relations'
['other']=''
)

#or k in "${!trans[@]}"
#o
# echo "$k -> ${trans[$k]}"
#one

function process(){
  local dir=$1
  shift
  local p=$1
  shift
  local args=$*
  for f in $args; do
    b=$(basename "${f}")
    t="$b"
    if [[ ${trans[${b}]+_} ]]; then
        t=${trans[${b}]}
    else
        t=${b}
    fi
    if [ -z "${t}" ]; then
      continue
      fi
    if [ -e "${dir}/${p}${t}.svg" ]; then
      cp "${dirsrc}/${b}.svg" "${dir}/${p}${t}.svg"
    else
      echo -e "${R}${p}${t}.svg not overwritten${Z}"
    fi
  done
}

echo -e "${Y}copy to reference${Z} ${K}${dirdest}${Z}"
mkdir -p ${dirdest}
process "${dirdest}" "" ${poses}
process "${dirdest}/relations" "" ${rels}
process "${dirdest}/relations" "role_" ${morphs}
