/*
 * Copyright (c) 2026. Bernard Bou
 */

plugins {
    id("com.android.asset-pack")
}

assetPack {
    packName = "dboewn_oewn_asset" // Directory name for the asset pack
    dynamicDelivery {
        deliveryType = "fast-follow"
    }
}
