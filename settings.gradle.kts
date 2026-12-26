/*
 * Copyright (c) 2026. Bernard Bou
 */

pluginManagement {
    repositories {
        mavenLocal()
        mavenCentral()
        google()
        gradlePluginPortal()
    }
}
plugins {
    id("org.gradle.toolchains.foojay-resolver-convention") version "1.0.0"
}

rootProject.name = "semantikos"

include(":concurrency")
include(":coroutines")
include(":treeView")
include(":core")
include(":deploy")
include(":download")
include(":download_common")
include(":preference")
include(":speak")
include(":capture")
include(":xNet")
include(":bNC")
include(":propbank")
include(":verbNet")
include(":frameNet")
include(":wordNet")
include(":predicateMatrix")
include(":syntagNet")
include(":common")
include(":stub")
include(":expandableListFragment")
include(":rate")
include(":others")
include(":donate")
include(":test")
include(":browser")
include(":browserfn")
include(":browserwncommon")
include(":browserwn")
include(":browseroewn")
include(":browservn")
include(":browsersn")
include(":assetpacks")
include(":db_wn31_asset")
include(":db_oewn_asset")
include(":dbwn_wn31_asset")
include(":dboewn_oewn_asset")
include(":dbvn_wn31_asset")
include(":dbvn_oewn_asset")
include(":dbfn_wn31_asset")
include(":dbfn_oewn_asset")
include(":dbsn_wn31_asset")
include(":dbsn_oewn_asset")

include(":test-sql")

