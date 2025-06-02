package com.myescape.presentation.home

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import coil.compose.rememberAsyncImagePainter
import com.myescape.R
import com.myescape.core.navigation.Routes
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.CustomTypography
import com.myescape.core.theme.MyEscapeTypoGraphy

@OptIn(ExperimentalMaterial3Api::class)

@Composable
fun HomeScreen(navController: NavController) {
    Scaffold(
        topBar = {
            TopAppBar(
                title = {
                    Text(
                        text = "Hello Kshitij",
                        modifier = Modifier.padding(start = 16.dp),
                        color = AppColor.homeTitle,
                        style = CustomTypography.homeHeader
                    )
                },
                actions = {
                    IconButton(
                        onClick = {
                            navController.navigate(
                                Routes.ProfileScreen
                            )
                        }, modifier = Modifier.padding(end = 16.dp)
                    ) {
                        // Check if imageUrl is null or empty
                        val imageUrl: String? = null // replace with dynamic value later

                        if (imageUrl.isNullOrBlank()) {
                            Box(
                                modifier = Modifier
                                    .size(32.dp)
                                    .clip(CircleShape)
                                    .background(Color.Red),
                                contentAlignment = Alignment.Center
                            ) {
                                Text(
                                    text = "K", // First letter of name
                                    color = Color.White,
                                    style = MaterialTheme.typography.bodyMedium
                                )
                            }
                        } else {
                            Image(
                                painter = rememberAsyncImagePainter(imageUrl),
                                contentDescription = "Profile",
                                modifier = Modifier
                                    .size(45.dp)
                                    .clip(CircleShape)
                            )
                        }
                    }
                },
                colors = TopAppBarDefaults.topAppBarColors(
                    containerColor = Color.Transparent,
                    scrolledContainerColor = Color.Transparent
                )
            )
        },
        containerColor = Color.White
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .padding(innerPadding)
                .padding(horizontal = 16.dp)
                .verticalScroll(rememberScrollState())
        ) {
            Spacer(modifier = Modifier.height(16.dp))

            SearchBar()

            Spacer(modifier = Modifier.height(24.dp))

            Section(title = stringResource(id = R.string.nearby)) {
                HorizontalItemList(
                    items = listOf("La Faille", "Les Profondeurs", "Extra Room"),
                    navController = navController
                )
            }

            Section(title = stringResource(id = R.string.popular_themes)) {
                HorizontalThemeList(
                    items = listOf("Aventure", "Cambriolage", "Enquête", "Frisson"),
                    navController = navController
                )
            }

            Section(title = stringResource(id = R.string.recommended_for_you)) {
                HorizontalItemList(
                    items = listOf("Horreur | Frisson", "Enquête | Frisson"),
                    navController = navController
                )
            }
            Spacer(modifier = Modifier.height(80.dp))

        }
    }
}

@Composable
fun SearchBar() {
    OutlinedTextField(
        value = "",
        onValueChange = {},

        placeholder = {  stringResource(id = R.string.find_a_room_near_you) },
        modifier = Modifier
            .fillMaxWidth()
            .background(AppColor.searchBarBg, shape = RoundedCornerShape(12.dp)),
        leadingIcon = { Icon(Icons.Default.Search, contentDescription = "Search") },
        shape = RoundedCornerShape(12.dp),
        colors = OutlinedTextFieldDefaults.colors(
            unfocusedBorderColor = Color.Transparent,
            focusedBorderColor = Color.Gray
        )
    )
}

@Composable
fun Section(title: String, content: @Composable () -> Unit) {
    Text(
        text = title,
        style = CustomTypography.homeSectionHeader,
        color = AppColor.homeSectionTitle,
    )
    Spacer(modifier = Modifier.height(24.dp))
    content()
    Spacer(modifier = Modifier.height(24.dp))
}

@Composable
fun HorizontalItemList(items: List<String>, navController: NavController) {
    LazyRow {
        items(items) { item ->
            Card(
                shape = RoundedCornerShape(12.dp),
                modifier = Modifier
                    .padding(end = 12.dp)
                    .size(width = 200.dp, height = 160.dp)
                    .clickable {
//                        navController.navigate(Sc.RoomDetail.createRoute(item))
                    }
            ) {
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .background(Color.Gray),
                    contentAlignment = Alignment.Center
                ) {
                    Text(item, color = Color.White)
                }
            }
        }
    }
}

@Composable
fun HorizontalThemeList(items: List<String>, navController: NavController) {
    LazyRow {
        items(items) { theme ->
            Box(
                modifier = Modifier
                    .padding(end = 12.dp)
                    .background(Color(0xFFFFCDD2), RoundedCornerShape(12.dp))
                    .size(width = 100.dp, height = 100.dp)
                    .clickable {
//                        navController.navigate(Screen.ThemeDetail.createRoute(theme))
                    },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    theme,
                    style = MaterialTheme.typography.bodyMedium,
                    textAlign = TextAlign.Center
                )
            }
        }
    }
}