package com.myescape.presentation.tabbar

import android.annotation.SuppressLint
import android.net.Uri
import android.util.Log
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.unit.sp
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.Info
import androidx.compose.ui.res.stringResource
import com.myescape.presentation.room.AddRoom
import com.myescape.presentation.favorite.FavoriteScreen
import com.myescape.presentation.home.HomeScreen
import com.myescape.presentation.search.mapbase.SearchScreen
import com.myescape.presentation.statistics.StatsScreen
import com.myescape.R
import androidx.compose.material3.Icon
import androidx.compose.ui.graphics.painter.Painter
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.painterResource
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.NavHostController
import androidx.navigation.NavType
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.navArgument
import com.google.gson.Gson
import com.myescape.core.navigation.AuthState
import com.myescape.core.navigation.Route
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.UsersQuery
import com.myescape.presentation.company.CompanyDetail
import com.myescape.presentation.company.RoomItem
import com.myescape.presentation.login.LoginScreen
import com.myescape.presentation.profile.ProfileScreen
import com.myescape.presentation.room.RoomDetail
import com.myescape.presentation.search.filters.SearchFilterScreen
import com.myescape.presentation.search.mapbase.SearchViewModel

@SuppressLint("UnrememberedGetBackStackEntry")
@Composable
fun Tabbar(navController: NavHostController, isGuest: Boolean = false) {
    val navItemList = listOf(
        BottomNavItem(stringResource(id = R.string.home), painterResource(id = R.drawable.ic_home), Route.Home.route),
        BottomNavItem(stringResource(id = R.string.searchTab), painterResource(id = R.drawable.map_icon), Route.Search.route),
        BottomNavItem(stringResource(id = R.string.room), painterResource(id = R.drawable.ic_add), Route.AddRoom.route),
        BottomNavItem(stringResource(id = R.string.stats), painterResource(id = R.drawable.stats_icon), Route.Stats.route),
        BottomNavItem(stringResource(id = R.string.favorite), painterResource(id = R.drawable.ic_favorite), Route.Favorite.route)
    )

    val noBottomBarRoutes = listOf(
        Route.Filter.route,
        Route.Profile.route,
        Route.Login.route,
        Route.AddRoom.route,
        "addRoomWithPrefill",
        Route.RoomDetail.route,
        Route.CompanyDetail.route
    )

    val currentBackStack by navController.currentBackStackEntryAsState()
    val currentRoute = currentBackStack?.destination?.route

    Scaffold(
        bottomBar = {
            if (noBottomBarRoutes.none { currentRoute?.startsWith(it) == true }) {
                Box {
                    // Custom BottomBar
                    Surface(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(75.dp)
                            .align(Alignment.BottomCenter),
                        color = Color(0xFFFBFBFB),
                        shadowElevation = 6.dp
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxSize()
                                .padding(horizontal = 8.dp),
                            horizontalArrangement = Arrangement.SpaceAround,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            navItemList.forEachIndexed { index, item ->
                                if (index == 2) {
                                    Spacer(modifier = Modifier.weight(1f))
                                } else {
                                    Column(
                                        horizontalAlignment = Alignment.CenterHorizontally,
                                        modifier = Modifier
                                            .weight(1f)
                                            .clickable {
                                                if (currentRoute != item.route) {
                                                    navController.navigate(item.route) {
                                                        popUpTo(navController.graph.startDestinationId) {
                                                            saveState = true
                                                        }
                                                        launchSingleTop = true
                                                        restoreState = true
                                                    }
                                                }
                                            }
                                    ) {
                                        Icon(
                                            painter = item.iconPainter,
                                            contentDescription = item.title,
                                            modifier = Modifier.size(28.dp),
                                            tint = if (currentRoute == item.route) Color(0xFF980722) else Color(0xFF2C3A4B)
                                        )

                                        Text(
                                            text = item.title,
                                            fontSize = 14.sp,
                                            color = if (currentRoute == item.route) Color(0xFF980722) else Color(
                                                0xFF2C3A4B
                                            )
                                        )
                                    }
                                }
                            }
                        }
                    }

                    // Floating Button
                    Box(
                        contentAlignment = Alignment.Center,
                        modifier = Modifier
                            .align(Alignment.TopCenter)
                            .offset(y = (-18).dp)
                            .size(80.dp)
                            .background(Color(0xFFFBFBFB), CircleShape)
                            .padding(10.dp)
                            .shadow(8.dp, CircleShape)
                    ) {
                        FloatingActionButton(
                            onClick = {
                                if (isGuest) {
                                    navController.navigate(Route.Login.route)
                                } else {
                                    val json = ""
                                    navController.navigate(Route.AddRoom.route + "/$json")
                                }
                            },
                            containerColor = Color(0xFF980722),
                            contentColor = Color.White,
                            shape = CircleShape,
                            modifier = Modifier.fillMaxSize()
                        ) {
                            Icon(
                                imageVector = Icons.Filled.Add,
                                contentDescription = stringResource(id = R.string.room),
                                modifier = Modifier.size(36.dp)
                            )
                        }
                    }
                }
            }
        },
        modifier = Modifier.navigationBarsPadding()
    ) { innerPadding ->
        NavHost(
            navController = navController,
            startDestination = Route.Home.route,
            modifier = Modifier.fillMaxSize()//Modifier.padding(innerPadding)
        ) {
            Log.d("TAG", "Tabbar: $innerPadding")
            composable(Route.Home.route) {
                HomeScreen(
                    navController = navController,
                    onSelectSearchTab = {
                        navController.navigate(Route.Search.route) {
                            popUpTo(navController.graph.startDestinationId) {
                                saveState = true
                            }
                            launchSingleTop = true
                            restoreState = true
                        }
                    }
                )
            }
            composable(Route.Search.route) {
                SearchScreen(navController = navController)
            }

            composable(
                route = Route.AddRoom.route + "/{roomJson}",
                arguments = listOf(
                    navArgument("roomJson") {
                        type = NavType.StringType
                        defaultValue = ""
                        nullable = true
                    }
                )
            ) { backStackEntry ->
                val roomJson = backStackEntry.arguments?.getString("roomJson")
                val room = remember(roomJson) {
                    roomJson?.let {
                        try {
                            Gson().fromJson(it,  UsersQuery.Item1::class.java)
                        } catch (e: Exception) {
                            null
                        }
                    }
                }
                if (room == null) {
                    AddRoom(navController = navController)
                } else {
                    AddRoom(navController = navController, roomPlayed = room)
                }
            }
            composable(
                route = "addRoomWithPrefill?selectedRoomJson={selectedRoomJson}",
                arguments = listOf(
                    navArgument("selectedRoomJson") {
                        type = NavType.StringType
                        nullable = true
                        defaultValue = ""
                    }
                )
            ) { backStackEntry ->
                val selectedRoomJson = backStackEntry.arguments?.getString("selectedRoomJson")
                val selectedRoom = selectedRoomJson?.takeIf { it.isNotBlank() }?.let {
                    runCatching { Gson().fromJson(it, EscapeRoomItem::class.java) }.getOrNull()
                }

                AddRoom(
                    navController = navController,
                    preselectedRoom = selectedRoom // ✅ only for this flow
                )
            }

            composable(Route.Stats.route) {
                if (isGuest) {
                    AuthState.disableGuestMode()
                } else {
                    StatsScreen(navController, hiltViewModel())
                }
            }
            composable(Route.Favorite.route) {
                if (isGuest) {
                    AuthState.disableGuestMode()
                } else {
                    FavoriteScreen(navController)
                }
            }
            composable(Route.Login.route) {
                AuthState.disableGuestMode()
            }
            composable(Route.Filter.route) {
                val parentEntry = remember {
                    navController.getBackStackEntry(Route.Search.route)
                }
                val viewModel = hiltViewModel<SearchViewModel>(parentEntry)
                SearchFilterScreen(navController = navController, viewModel = viewModel)
            }
            composable(Route.Profile.route) {
                if (isGuest) {
                    AuthState.disableGuestMode()
                } else {
                    ProfileScreen(navController)
                }
            }

            composable(
                route = Route.RoomDetail.route + "?roomJson={roomJson}",
                arguments = listOf(navArgument("roomJson") {
                    type = NavType.StringType
                    defaultValue = ""
                    nullable = true
                })
            ) { backStackEntry ->
                val roomJson = backStackEntry.arguments?.getString("roomJson")
                val room = remember(roomJson) {
                    roomJson?.let {
                        try {
                            Gson().fromJson(it, EscapeRoomItem::class.java)
                        } catch (e: Exception) {
                            null
                        }
                    }
                }

                if (room != null) {
                    RoomDetail(navController = navController, room = room)
                }
            }

            composable(
                route = Route.CompanyDetail.route + "/{companyJson}",
                arguments = listOf(navArgument("companyJson") {
                    type = NavType.StringType
                    defaultValue = ""
                    nullable = true
                })
            ) { backStackEntry ->
                val companyJson = backStackEntry.arguments?.getString("companyJson")
                val company = remember(companyJson) {
                    companyJson?.let {
                        try {
                            Gson().fromJson(it, EscapeRoomCompany::class.java)
                        } catch (e: Exception) {
                            null
                        }
                    }
                }

                if (company != null) {
                    CompanyDetail(navController = navController, company = company)
                }
            }


        }
    }
}

data class BottomNavItem(
    val title: String,
    val iconPainter: Painter,
    val route: String
)