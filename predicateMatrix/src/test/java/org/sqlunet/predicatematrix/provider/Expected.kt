/*
 * Copyright (c) 2019-2026. Bernard Bou
 */
package org.sqlunet.predicatematrix.provider

/**
 * Queries factory, which will execute on the development machine (host).
 */
object Expected {

    fun expected(code: Int, uriLast: String, projection: Array<String>, selection: String?, selectionArgs: Array<String>?): PredicateMatrixControl.Result? {
        val groupBy: String? = null
        val table: String = when (code) {
            PredicateMatrixControl.PM -> Q.PM.TABLE
            PredicateMatrixControl.PM_X -> Q.PM_X.TABLE
            else -> return null
        }
        return PredicateMatrixControl.Result(table, projection, selection, selectionArgs, groupBy)
    }
}