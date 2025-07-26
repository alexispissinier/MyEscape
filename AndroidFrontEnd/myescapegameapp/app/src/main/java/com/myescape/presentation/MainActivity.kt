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
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import com.myescape.core.navigation.AppEntryPoint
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
        enableEdgeToEdge()
//// Set immersive mode globally
//        WindowCompat.setDecorFitsSystemWindows(window, false)
//        WindowInsetsControllerCompat(window, window.decorView).apply {
//            hide(WindowInsetsCompat.Type.systemBars())
//            systemBarsBehavior = WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
//        }
        LocationManager.initialize(applicationContext)


        setContent {
            MyEscapeGameTheme {
                MyEscapeGameTheme {
//                    NavGraph(splashViewModel = splashViewModel)
                    AppEntryPoint()
                }
            }
        }
    }
}
