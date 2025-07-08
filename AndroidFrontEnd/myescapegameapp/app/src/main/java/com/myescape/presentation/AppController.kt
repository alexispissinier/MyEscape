package com.myescape.presentation

import android.app.Application
import com.myescape.core.util.AuthManager
import dagger.hilt.android.HiltAndroidApp

@HiltAndroidApp
class AppController : Application(){
    override fun onCreate() {
        super.onCreate()
        AuthManager.init(this) // ✅ Initialize AuthManager here
    }
}
