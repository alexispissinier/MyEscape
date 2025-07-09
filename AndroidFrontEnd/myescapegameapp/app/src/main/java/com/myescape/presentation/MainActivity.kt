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
import com.myescape.R
import com.myescape.core.navigation.NavGraph
import com.myescape.core.util.LocationManager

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

        LocationManager.initialize(applicationContext)


        setContent {
            MyEscapeGameTheme {
                MyEscapeGameTheme {
                    NavGraph(splashViewModel = splashViewModel)
                }
            }
        }
    }
}
