package com.myescape.core.navigation

import android.app.Activity
import androidx.compose.runtime.Composable
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalContext
import androidx.core.view.WindowCompat
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.compose.rememberNavController
import com.myescape.presentation.auth.AuthViewModel
import com.myescape.presentation.login.LoginScreen
import com.myescape.presentation.tabbar.Tabbar

@Composable
fun AppEntryPoint() {
    val isAuthenticated by AuthState.isAuthenticated.collectAsState()
    val isGuest by AuthState.isGuestEnabled.collectAsState()

//    val navController =
    SetStatusBarColor(color = Color.Black, darkIcons = false)
    // 🔁 Use key() to force recomposition with a new scope when auth state changes
    val rootKey = remember(isAuthenticated, isGuest) {
        "root_${isAuthenticated}_${isGuest}"
    }

    key(rootKey) {
        if (isAuthenticated || isGuest) {
            if (isAuthenticated) {
                Tabbar(rememberNavController(), isGuest = false)
            } else {
                Tabbar(rememberNavController(), isGuest = true)
            }

        } else {
            LoginScreen(rememberNavController())
        }
    }
}


sealed class Route(val route: String) {
    object Splash : Route("splash")
    object Login : Route("login")
    object Home : Route("home")
    object Search : Route("search")
    object AddRoom : Route("AddRoom?roomJson={roomJson}")
    object Stats : Route("StatsScreen")
    object Favorite : Route("FavoriteScreen")
    object Profile : Route("ProfileScreen")
    object Filter : Route("FilterScreen")
    object TabBar : Route("tabbar")

    object RoomDetail : Route("roomDetail/{roomJson}") {
        fun createRoute(roomJson: String) = "roomDetail/$roomJson"
    }

    object CompanyDetail : Route("CompanyDetail/{companyJson}") {
        fun createRoute(companyJson: String) = "CompanyDetail/$companyJson"
    }
}

@Composable
fun SetStatusBarColor(
    color: Color = Color.Black,
    darkIcons: Boolean = false
) {
    val activity = LocalContext.current as Activity
    SideEffect {
        val window = activity.window
        window.statusBarColor = color.toArgb()

        WindowCompat.getInsetsController(window, window.decorView)
            ?.isAppearanceLightStatusBars = darkIcons.not() // false = white icons
    }
}