package com.myescape.presentation

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.appcompat.app.AppCompatDelegate
import androidx.core.splashscreen.SplashScreen
import com.myescape.core.theme.MyEscapeGameTheme
import com.myescape.presentation.splash.SplashViewModel
import dagger.hilt.android.AndroidEntryPoint
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import com.auth0.android.Auth0
import com.myescape.R
import com.myescape.core.navigation.NavGraph

@AndroidEntryPoint
class MainActivity : ComponentActivity() {
    private val splashViewModel: SplashViewModel by viewModels()


    override fun onCreate(savedInstanceState: Bundle?) {
        AppCompatDelegate.setDefaultNightMode(AppCompatDelegate.MODE_NIGHT_NO)

        // Shows native splash and delays Compose start
        installSplashScreen().setKeepOnScreenCondition {
            splashViewModel.isLoading.value
        }

        super.onCreate(savedInstanceState)
        val auth0 = Auth0(
            getString(R.string.auth0_client_id), getString(R.string.auth0_domain)
        )
        setContent {
            MyEscapeGameTheme {
                MyEscapeGameTheme {
                    NavGraph(splashViewModel = splashViewModel)
                }
            }
        }
    }
}
