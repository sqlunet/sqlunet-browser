/*
 * Copyright (c) 2026. Bernard Bou
 */

package org.sqlunet.wordnet.settings

private const val PREFIX = "pref_"

const val rolePlaceHolderRelation = "_roles_"

/**
 * Relation reference
 *
 * @param key preference key
 */
enum class RelationReference(
    @JvmField val key: String,
) {

    HYPERNYM("hypernym"), // 0
    HYPONYM("hyponym"), // 1
    HYPERNYM_INSTANCE("instance hypernym"), // 2
    HYPONYM_INSTANCE("instance hyponym"), // 3
    HOLONYM_MEMBER("member holonym"), // 4
    HOLONYM_SUBSTANCE("substance holonym"), // 5
    HOLONYM_PART("part holonym"), // 6
    MERONYM_MEMBER("member meronym"), // 7
    MERONYM_SUBSTANCE("substance meronym"), // 8
    MERONYM_PART("part meronym"), // 9

    ENTAILS("entails"), // 10
    CAUSES("causes"), // 11
    IS_ENTAILED_BY("is entailed by"), // 12
    IS_CAUSED_BY("is caused by"), // 13

    ANTONYM("antonym"), // 14
    SIMILAR("similar"), // 15
    ALSO("also"), // 16
    ATTRIBUTE("attribute"), // 17
    PERTAINYM("pertainym"), // 18
    IS_PERTAINYM("is pertainym of"), // 19
    DERIVATION("derivation"), // 20
    VERB_GROUP("verb group"), // 21
    PARTICIPLE("participle"), // 22

    USAGE_MEMBER("exemplifies"), // 23
    USAGE("is exemplified by"), // 24
    TOPIC("domain topic"), // 25
    TOPIC_MEMBER("has domain topic"), // 26
    REGION("domain region"), // 27
    REGION_MEMBER("has domain region"), // 28

    COLLOCATION("collocation"), // 29

    OTHER("other"), // 30

    // GROUPS
    ROLES("roles"), // 31 state->body part
    ;

    /**
     * Preference key
     */
    val pref: String
        get() = PREFIX + key.replace(' ', '_')

    /**
     *
     */
    val relation: String
        get() = key

    /**
     * Mask
     *
     * @return mask
     */
    fun mask(): Long {
        return 1L shl ordinal
    }

    /**
     * Test mask against long value
     *
     * @param aggregate bitmap long value
     * @return true if bit is set
     */
    fun test(aggregate: Long): Boolean {
        return (aggregate and (1L shl ordinal)) != 0L
    }

    companion object {

        /**
         * Role relation NIDs (hardwired from database)
         */
        val roleRelationIds = arrayOf(
            "state",
            "result",
            "event",
            "property",
            "location",
            "destination",
            "agent",
            "undergoer",
            "uses",
            "instrument",
            "by means of",
            "material",
            "vehicle",
            "body part",
            "is event of",
            "is agent of",
        )

        /**
         * Default filter
         */
        @JvmField
        val FILTER_DEFAULT: Long = (1L shl RelationReference.entries.size) - 1
        /*
                HYPERNYM.mask() or HYPONYM.mask() or
                HOLONYM_MEMBER.mask() or HOLONYM_SUBSTANCE.mask() or HOLONYM_PART.mask() or
                MERONYM_MEMBER.mask() or MERONYM_SUBSTANCE.mask() or MERONYM_PART.mask() or
                CAUSES.mask() or IS_CAUSED_BY.mask() or ENTAILS.mask() or IS_ENTAILED_BY.mask() or
                SIMILAR.mask() or
                ANTONYM.mask()
         */
    }
}
