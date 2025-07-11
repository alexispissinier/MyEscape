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
    )
    {
        composable(com.myescape.core.navigation.Routes.Splash) {
            com.myescape.presentation.splash.SplashScreen()
        }

        composable(com.myescape.core.navigation.Routes.Login) {
            com.myescape.presentation.login.LoginScreen(navController)
        }

        composable(com.myescape.core.navigation.Routes.TabBar) {
            com.myescape.presentation.tabbar.Tabbar(
                navController,
                isGuest = authViewModel.isGuest()
            )
        }
        composable(
            route = "addRoom?roomPlayedJson={roomPlayedJson}",
            arguments = kotlin.collections.listOf(
                androidx.navigation.navArgument("roomPlayedJson") {
                    type = androidx.navigation.NavType.StringType
                    nullable = true
                    defaultValue = null
                }
            )
        ) { backStackEntry ->
            val json = backStackEntry.arguments?.getString("roomPlayedJson")
            val roomPlayed: com.myescape.graphql.UsersQuery.Item1? = json?.let {
                try {
                    com.google.gson.Gson().fromJson(it, com.myescape.graphql.UsersQuery.Item1::class.java)
                } catch (e: Exception) {
                    null
                }
            }

            com.myescape.presentation.room.AddRoom(
                navController = navController,
                roomPlayed = roomPlayed
            )
        }
        composable(
            route = com.myescape.core.navigation.Routes.RoomDetailBase, // <- "roomDetail/{roomJson}"
            arguments = kotlin.collections.listOf(androidx.navigation.navArgument("roomJson") {
                type = androidx.navigation.NavType.StringType
            })
        ) { backStackEntry ->
            val roomJson = backStackEntry.arguments?.getString("roomJson")
            val room = com.google.gson.Gson()
                .fromJson(roomJson, com.myescape.domain.models.EscapeRoomItem::class.java)
            com.myescape.presentation.room.RoomDetail(navController, room)
        }

        composable(
            route = com.myescape.core.navigation.Routes.CompanyDetailBase,
            arguments = kotlin.collections.listOf(androidx.navigation.navArgument("companyJson") {
                type = androidx.navigation.NavType.StringType
            })
        ) { backStackEntry ->
            val companyJson = backStackEntry.arguments?.getString("companyJson")
            val company = com.google.gson.Gson()
                .fromJson(companyJson, com.myescape.domain.models.EscapeRoomCompany::class.java)
            com.myescape.presentation.company.CompanyDetail(navController, company)
        }

        composable(com.myescape.core.navigation.Routes.ProfileScreen) {
            if (authViewModel.isGuest()) {
                androidx.compose.runtime.LaunchedEffect(kotlin.Unit) {
                    navController.navigate(com.myescape.core.navigation.Routes.Login) {
                        popUpTo(com.myescape.core.navigation.Routes.ProfileScreen) {
                            inclusive = true
                        }
                    }
                }
            } else {
                com.myescape.presentation.profile.ProfileScreen(navController)
            }
        }
        composable(Routes.FilterScreen) { backStackEntry ->
            val parentEntry = remember { navController.getBackStackEntry(Routes.TabBar) }
            val viewModel = hiltViewModel<SearchViewModel>(parentEntry)
            SearchFilterScreen(navController, viewModel)
        }
    }
}
