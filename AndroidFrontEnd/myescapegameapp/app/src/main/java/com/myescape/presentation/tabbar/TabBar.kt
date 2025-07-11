package com.myescape.presentation.tabbar

import android.annotation.SuppressLint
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
import androidx.navigation.NavController
import com.myescape.presentation.room.AddRoom
import com.myescape.presentation.favorite.FavoriteScreen
import com.myescape.presentation.home.HomeScreen
import com.myescape.presentation.search.mapbase.SearchScreen
import com.myescape.presentation.statistics.StatsScreen
import com.myescape.R
import androidx.compose.material3.Icon
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.hilt.navigation.compose.hiltViewModel
import com.myescape.core.navigation.Routes
import com.myescape.presentation.statistics.StatsViewModel

@SuppressLint("UnrememberedGetBackStackEntry")
@Composable
fun Tabbar(navController: NavController, isGuest: Boolean = false) {
    val navItemList = listOf(
        BottomNavItem(stringResource(id = R.string.home), Icons.Filled.Home, "home"),
        BottomNavItem(stringResource(id = R.string.search), Icons.Filled.Search, "search"),
        BottomNavItem(stringResource(id = R.string.room), Icons.Filled.Add, "add"),
        BottomNavItem(stringResource(id = R.string.stats), Icons.Filled.Info, "stats"),
        BottomNavItem(stringResource(id = R.string.favorite), Icons.Filled.Favorite, "favourite")
    )

    val tabBarBackStackEntry = navController.getBackStackEntry(Routes.TabBar)

    val savedStateHandle = remember(tabBarBackStackEntry) {
        tabBarBackStackEntry.savedStateHandle
    }

    val selectedItem = rememberSaveable {
        mutableStateOf(savedStateHandle.get<Int>("selected_tab") ?: 0)
    }

    // Update saved tab index on change
    LaunchedEffect(selectedItem.value) {
        savedStateHandle["selected_tab"] = selectedItem.value
    }

    Scaffold(
        bottomBar = {
            Box {
                // Tab Bar Background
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
                                Spacer(modifier = Modifier.weight(1f)) // Space for center FAB
                            } else {
                                Column(
                                    horizontalAlignment = Alignment.CenterHorizontally,
                                    modifier = Modifier
                                        .weight(1f)
                                        .clickable {
                                            selectedItem.value = index
                                        }
                                ) {
                                    Icon(
                                        imageVector = item.icon,
                                        contentDescription = item.title,
                                        modifier = Modifier.size(28.dp),
                                        tint = if (selectedItem.value == index) Color(0xFF980722) else Color(0xFF2C3A4B)
                                    )
                                    Text(
                                        text = item.title,
                                        fontSize = 14.sp,
                                        color = if (selectedItem.value == index) Color(0xFF980722) else Color(0xFF2C3A4B)
                                    )
                                }
                            }
                        }
                    }
                }

                // Floating Action Button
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
                                navController.navigate(Routes.Login) {
                                    popUpTo(Routes.AddRoom) { inclusive = true }
                                }
                            } else {
                                navController.navigate(Routes.AddRoom)
                                // ❌ No selectedItem change
                            }
                        },
                        containerColor = Color(0xFF980722),
                        contentColor = Color(0xFF980722),
                        shape = CircleShape,
                        modifier = Modifier.fillMaxSize()
                    ) {
                        Icon(
                            imageVector = Icons.Filled.Add,
                            contentDescription = stringResource(id = R.string.room),
                            modifier = Modifier.size(36.dp),
                            tint = Color.White
                        )
                    }
                }
            }
        }
    ) { innerPadding ->
        ContentScreen(
            modifier = Modifier.padding(innerPadding),
            selectedItem = selectedItem, // now passing the whole state
            navController = navController,
            isGuest = isGuest
        )

    }
}


@Composable
fun ContentScreen(
    modifier: Modifier = Modifier,
    selectedItem: MutableState<Int>,
    navController: NavController,
    isGuest: Boolean = false
) {
    when (selectedItem.value) {
        0 -> HomeScreen(
            navController = navController,
            onSelectSearchTab = {
                selectedItem.value = 1
            } // ✅ Switch to Search tab
        )

        1 -> SearchScreen(navController)

        2 -> if (isGuest) {
            LaunchedEffect(Unit) {
                navController.navigate(Routes.Login) {
                    popUpTo(Routes.AddRoom) { inclusive = true }
                }
            }
        } else {
            AddRoom(navController) // Direct usage from tab
        }
        3 -> if (isGuest) {
            LaunchedEffect(Unit) {
                navController.navigate(Routes.Login) {
                    popUpTo(Routes.AddRoom) { inclusive = true }
                }
            }
        } else {
            val statsViewModel: StatsViewModel = hiltViewModel()
            StatsScreen(navController, statsViewModel)
        }

        4 -> if (isGuest) {
            LaunchedEffect(Unit) {
                navController.navigate(Routes.Login) {
                    popUpTo(Routes.AddRoom) { inclusive = true }
                }
            }
        } else {
            FavoriteScreen(navController)
        }
    }
}

data class BottomNavItem(val title: String, val icon: ImageVector, val route: String)
