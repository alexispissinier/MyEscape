package com.myescape.core.navigation

import android.util.Log
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.myescape.presentation.auth.AuthViewModel
import com.myescape.presentation.company.CompanyDetail
import com.myescape.presentation.favorite.FavoriteScreen
import com.myescape.presentation.splash.SplashScreen
import com.myescape.presentation.splash.SplashViewModel
import com.myescape.presentation.home.HomeScreen
import com.myescape.presentation.login.LoginScreen
import com.myescape.presentation.profile.ProfileScreen
import com.myescape.presentation.room.AddRoom
import com.myescape.presentation.room.RoomDetail
import com.myescape.presentation.statistics.StatsScreen
import com.myescape.presentation.tabbar.Tabbar
import okhttp3.Route

@Composable
fun NavGraph(
    navController: NavHostController = rememberNavController(),
    splashViewModel: SplashViewModel = hiltViewModel(),
    authViewModel: AuthViewModel = hiltViewModel()
) {
    val isLoading by splashViewModel.isLoading.collectAsState()
    var hasNavigated by remember { mutableStateOf(false) }

    LaunchedEffect(isLoading) {
        if (!isLoading && !hasNavigated) {
            hasNavigated = true
            val isAuthenticated = authViewModel.isAuthenticated()
            val isGuest = authViewModel.isGuest()

            if (isAuthenticated || isGuest) {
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
        composable(Routes.Splash) {
            SplashScreen()
        }

        composable(Routes.Login) {
            LoginScreen(navController)
        }

        composable(Routes.TabBar) {
            Tabbar(navController)
        }

        composable(Routes.Home) {
            HomeScreen(
                navController,
                onSelectSearchTab = {
                    Log.d("Tabbar", "Switching tab to Search (index 1)")

                }
            )
        }

        composable(Routes.RoomDetail) {
            RoomDetail(navController)
        }

        composable(Routes.CompanyDetail) {
            CompanyDetail(navController)
        }
        composable(Routes.AddRoom) {
            if (authViewModel.isGuest()) {
                // Don't allow guest, redirect once
                LaunchedEffect(Unit) {
                    navController.navigate(Routes.Login) {
                        popUpTo(Routes.AddRoom) { inclusive = true }
                    }
                }
            } else {
                AddRoom(navController)
            }
        }

        composable(Routes.StatsScreen) {
            if (authViewModel.isGuest()) {
                // Don't allow guest, redirect once
                LaunchedEffect(Unit) {
                    navController.navigate(Routes.Login) {
                        popUpTo(Routes.AddRoom) { inclusive = true }
                    }
                }
            } else {
                StatsScreen(viewModel())
            }
        }

        composable(Routes.FavoriteScreen) {
            if (authViewModel.isGuest()) {
                // Don't allow guest, redirect once
                LaunchedEffect(Unit) {
                    navController.navigate(Routes.Login) {
                        popUpTo(Routes.AddRoom) { inclusive = true }
                    }
                }
            } else {
                FavoriteScreen()
            }
        }

        composable(Routes.ProfileScreen) {
            if (authViewModel.isGuest()) {
                LaunchedEffect(Unit) {
                    navController.navigate(Routes.Login) {
                        popUpTo(Routes.ProfileScreen) { inclusive = true }
                    }
                }
            } else {
                ProfileScreen(navController)
            }
        }
    }
}
