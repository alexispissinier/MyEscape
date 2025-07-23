package com.myescape.presentation

import android.app.Application
import com.myescape.core.navigation.AuthState
import com.myescape.core.util.AuthManager
import dagger.hilt.android.HiltAndroidApp
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

@HiltAndroidApp
class AppController : Application(){
    override fun onCreate() {
        super.onCreate()
        AuthManager.init(this) // ✅ Initialize AuthManager here
        CoroutineScope(Dispatchers.Default).launch {
            val userId = AuthManager.getUserId()
            if (userId != null) {
                AuthState.login()
            } else {
                AuthState.logout()
            }
        }

    }
}
