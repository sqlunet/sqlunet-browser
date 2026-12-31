#!/bin/bash

declare -A relations
export relations=(

[gen]="
relations"

[sem]="
hypernym
hyponym
troponym
instance_hypernym
instance_hyponym
holonym
meronym
part_holonym
part_meronym
member_holonym
member_meronym
substance_holonym
substance_meronym
causes
is_caused_by
entails
is_entailed_by
attribute
similar
verb_group"

[lex]="
antonym
participle
pertainym
derivation
derivation_adj"

[collocation]="
collocation"

[both]="
also
other"

[dom]="
domain
has_domain
domain_topic
has_domain_topic
domain_region
has_domain_region
domain_term
has_domain_term
domain_usage
has_domain_usage
exemplifies
is_exemplified_by"

[role]="
state
result
event
property
location
destination
agent
undergoer
uses
instrument
by_means_of
material
vehicle
body_part
all_roles"

[pos]="
pos_n
pos_v
pos_a
pos_r
pos_s
pos"
)

export poses="${relations['pos']}"
export roles="${relations['role']}"
export rels="
${relations['gen']}
${relations['sem']}
${relations['lex']}
${relations['both']}
${relations['dom']}
${relations['collocation']}
"