plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
    alias(libs.plugins.kotlin.compose)
    alias(libs.plugins.hilt.plugin)
    alias(libs.plugins.kotlin.kapt)
    alias(libs.plugins.apollo)
}

android {
    namespace = "com.myescape"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.myescape"
        minSdk = 31
        targetSdk = 35
        versionCode = 1
        versionName = "1.0"

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"

        manifestPlaceholders["auth0Domain"] = "dev-bj2yzfekcc3lydv8.us.auth0.com"
        manifestPlaceholders["auth0Scheme"] = "com.MyEscape"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
    kotlinOptions {
        jvmTarget = "11"
    }
    buildFeatures {
        compose = true
    }
}
apollo {
    service("service") {
        packageName.set("com.myescape.graphql")
    }
}

dependencies {

    implementation(libs.androidx.core.ktx)
    implementation(libs.androidx.lifecycle.runtime.ktx)
    implementation(libs.androidx.activity.compose)
    implementation(platform(libs.androidx.compose.bom))
    implementation(libs.androidx.ui)
    implementation(libs.androidx.ui.graphics)
    implementation(libs.androidx.ui.tooling.preview)
    implementation(libs.androidx.material3)
    testImplementation(libs.junit)
    androidTestImplementation(libs.androidx.junit)
    androidTestImplementation(libs.androidx.espresso.core)
    androidTestImplementation(platform(libs.androidx.compose.bom))
    androidTestImplementation(libs.androidx.ui.test.junit4)
    debugImplementation(libs.androidx.ui.tooling)
    debugImplementation(libs.androidx.ui.test.manifest)
    implementation("androidx.compose.ui:ui-tooling-preview")
    implementation(libs.compose.material.icons.extended)
    implementation(libs.material)

    // Needed only for preview support
    debugImplementation("androidx.compose.ui:ui-tooling")
    //Splash screen
    implementation(libs.androidx.core.splashscreen)

    //Hilt
    implementation(libs.hilt.android)
    kapt(libs.hilt.compiler)

    //Navigation
    implementation(libs.hilt.navigation)

    //retrofit
    implementation(libs.bundles.retrofit)

    //lifecycle compose
    implementation(libs.lifecycle.compose)

    //Auth0
    implementation(libs.auth0)

    //Coil
    implementation(libs.coil.compose)

    //AppCompat
    implementation(libs.androidx.appcompat)

    //Apollo
    implementation(libs.apollo.runtime)
    implementation(libs.apollo.normalized.cache)
    implementation(libs.apollo.normalized.cache.sql)

    //Location
    implementation(libs.accompanist.permissions)
    implementation(libs.play.services.location)

    //Google maps
    implementation(libs.google.maps)
    implementation(libs.maps.utils)

    //Compose Maps
    implementation(libs.mpandroidchart)

    implementation(libs.navigation.compose)

    implementation(libs.accompanist.swiperefresh)

}