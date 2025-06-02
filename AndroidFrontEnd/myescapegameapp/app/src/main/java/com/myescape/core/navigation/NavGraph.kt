package com.myescape.core.navigation

import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.myescape.presentation.auth.AuthViewModel
import com.myescape.presentation.splash.SplashScreen
import com.myescape.presentation.splash.SplashViewModel
import com.myescape.presentation.home.HomeScreen
import com.myescape.presentation.login.LoginScreen
import com.myescape.presentation.profile.ProfileScreen
import com.myescape.presentation.room.AddRoom
import com.myescape.presentation.tabbar.Tabbar
import okhttp3.Route


@Composable
fun NavGraph(
    navController: NavHostController = rememberNavController(),
    splashViewModel: SplashViewModel = hiltViewModel(),
    authViewModel: AuthViewModel = hiltViewModel()
) {
    val isLoading by splashViewModel.isLoading.collectAsState()

    LaunchedEffect(isLoading) {
        if (!isLoading) {
            if (authViewModel.isAuthenticated()) {
                navController.navigate(Routes.TabBar) {
                    popUpTo(Routes.Splash) { inclusive = true }
                }
            } else {
                navController.navigate(Routes.Login) {
                    popUpTo(Routes.Splash) { inclusive = true }
                }
            }
        }
    }

    NavHost(
        navController = navController,
        startDestination = Routes.Splash
    ) {
        composable(Routes.Splash) { SplashScreen() }
        composable(Routes.Login) { LoginScreen(navController) }
        composable(Routes.Home) { HomeScreen(navController) }
        composable(Routes.TabBar) { Tabbar(navController) }
        composable(Routes.AddRoom) { AddRoom(navController) }
        composable(Routes.ProfileScreen) { ProfileScreen(navController) }
    }
}
