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
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import com.google.gson.Gson
import com.myescape.core.util.GlobalLoader
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.UsersQuery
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
import com.myescape.presentation.search.filters.SearchFilterScreen
import com.myescape.presentation.search.mapbase.SearchViewModel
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
            Tabbar(navController, isGuest = authViewModel.isGuest())
        }
        composable(
            route = "addRoom?roomPlayedJson={roomPlayedJson}",
            arguments = listOf(
                navArgument("roomPlayedJson") {
                    type = NavType.StringType
                    nullable = true
                    defaultValue = null
                }
            )
        ) { backStackEntry ->
            val json = backStackEntry.arguments?.getString("roomPlayedJson")
            val roomPlayed: UsersQuery.Item1? = json?.let {
                try {
                    Gson().fromJson(it, UsersQuery.Item1::class.java)
                } catch (e: Exception) {
                    null
                }
            }

            composable(
                route = Routes.RoomDetailBase, // <- "roomDetail/{roomJson}"
                arguments = listOf(navArgument("roomJson") { type = NavType.StringType })
            ) { backStackEntry ->
                val roomJson = backStackEntry.arguments?.getString("roomJson")
                val room = Gson().fromJson(roomJson, EscapeRoomItem::class.java)
                RoomDetail(navController, room)
            }

            composable(
                route = Routes.CompanyDetailBase,
                arguments = listOf(navArgument("companyJson") { type = NavType.StringType })
            ) { backStackEntry ->
                val companyJson = backStackEntry.arguments?.getString("companyJson")
                val company = Gson().fromJson(companyJson, EscapeRoomCompany::class.java)
                CompanyDetail(navController, company)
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

            composable(Routes.FilterScreen) { backStackEntry ->
                val parentEntry = remember { navController.getBackStackEntry(Routes.TabBar) }
                val viewModel = hiltViewModel<SearchViewModel>(parentEntry)
                SearchFilterScreen(navController, viewModel)
            }
        }
    }
}
