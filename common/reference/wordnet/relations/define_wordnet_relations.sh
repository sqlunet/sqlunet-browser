#!/bin/bash

#
# Copyright (c) 2026. Bernard Bou
#

# WORDNET RELATIONS

export core="hypernym hyponym instance_hypernym instance_hyponym troponym holonym meronym member_holonym member_meronym part_holonym part_meronym substance_holonym substance_meronym antonym"
export verb="causes is_caused_by entails is_entailed_by verb_group"
export adj="similar attribute"
export deriv="derivation derivation_adj participle pertainym"
export both="also"
export domain="domain has_domain domain_topic has_domain_topic domain_region has_domain_region domain_usage has_domain_usage is_exemplified_by exemplifies"
export role="role_agent role_body_part role_by_means_of role_destination role_event role_instrument role_location role_material role_property role_result role_state role_undergoer role_uses role_vehicle"
export collocation="collocation"

# obsoleted="synonym other domain_term has_domain_term"

export all_relations_wn31="${core} ${verb} ${adj} ${deriv} ${both} ${domain}"
export all_relations="${all_relations_wn31} ${collocation} ${role}"
