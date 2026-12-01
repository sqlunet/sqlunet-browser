/*
 * Copyright (c) 2019-2026. Bernard Bou
 */
package org.sqlunet.predicatematrix.provider

/**
 * Queries factory, which will execute on the development machine (host).
 */
object Expected {

    fun expected(code: Int, uriLast: String, projection0: Array<String>, selection0: String?, selectionArgs0: Array<String>?): PredicateMatrixControl.Result? {
        val table: String
        val projection = projection0
        val selection = selection0
        val selectionArgs = selectionArgs0
        val groupBy: String? = null

        table = when (code) {
            PredicateMatrixControl.PM -> Q.PM.TABLE
            PredicateMatrixControl.PM_X -> Q.PM_X.TABLE
            else -> return null
        }
        return PredicateMatrixControl.Result(table, projection, selection, selectionArgs, groupBy)
    }
}