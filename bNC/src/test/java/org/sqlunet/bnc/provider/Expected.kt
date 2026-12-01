/*
 * Copyright (c) 2019-2026. Bernard Bou
 */
package org.sqlunet.bnc.provider

/**
 * Queries factory, which will execute on the development machine (host).
 */
object Expected {

    fun expected(code: Int, uriLast: String, projection: Array<String>, selection0: String?, selectionArgs: Array<String>?): BNCControl.Result? {
        val table: String
        var selection = selection0
        val groupBy: String? = null
        when (code) {
            BNCControl.BNC -> {
                table = Q.BNCS.TABLE
                if (selection != null) {
                    selection += " AND "
                } else {
                    selection = ""
                }
                selection += Q.BNCS.SELECTION
            }

            BNCControl.WORDS_BNC -> table = Q.WORDS_BNCS.TABLE

            else -> return null
        }
        return BNCControl.Result(table, projection, selection, selectionArgs, groupBy)
    }
}