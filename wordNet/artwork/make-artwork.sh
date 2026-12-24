#!/bin/bash

source "./lib-artwork.sh"

relation_list='
agent
also
antonym
attribute
body_part
by_means_of
causes
derivation
destination
domain
domain_region
domain_topic
entails
event
exemplifies
has_domain
has_domain_region
has_domain_topic
hypernym
hyponym
instance_hypernym
instance_hyponym
instrument
is_caused_by
is_entailed_by
is_exemplified_by
location
material
member_holonym
member_meronym
other
part_holonym
part_meronym
participle
pertainym
property
relations
result
similar
state
substance_holonym
substance_meronym
undergoer
uses
vehicle
verb_group
'
extra_relation_list='
derivation_adj
domain_term
has_domain_term
holonym
meronym
pos
pos_a
pos_n
pos_r
pos_s
pos_v
'

top_list="up.svg down.svg"
icon_list="wordnet.svg synset.svg synsetmember.svg lexdomain.svg morph.svg adjposition.svg verbtemplate.svg verbframe.svg external.svg usage.svg ili.svg wikidata.svg error.svg"
link_list="ic_link_relation.svg"
settings_list="ic_settings_wordnet.svg"
asset_list="closed.svg open.svg pointer.svg"
asset_list_wordnet="wordnet.svg synset.svg lexdomain.svg"
for r in ${relation_list} ${extra_relation_list}; do
  asset_list_wordnet="${asset_list_wordnet} ${r}.svg"
done
asset_list_xnet="pos.svg member.svg definition.svg sample.svg"
search_list="ic_search_wnword.svg ic_search_wndefinition.svg ic_search_wnsample.svg"

make_res "${top_list}" 20
make_res "${icon_list}" 16
make_res "${link_list}" 16
make_res "${settings_list}" 24
make_res "${search_list}" 32

make_clear_asset "${asset_list}" 16 "${dirassets}/images"
make_clear_asset "${asset_list_wordnet}" 16 "${dirassets}/images/wordnet"
make_clear_asset "${asset_list_xnet}" 16 "${dirassets}/images/xnet"

#generated elsewhere

res_list=""
for r in ${relation_list}; do
  res_list="${res_list} ic_${r}"
done
touch_res "${res_list}"

check

