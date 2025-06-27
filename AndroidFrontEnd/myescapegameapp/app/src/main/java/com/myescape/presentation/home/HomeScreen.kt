package com.myescape.presentation.home

import android.util.Log
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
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
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.snapshotFlow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import com.google.accompanist.permissions.ExperimentalPermissionsApi
import com.google.accompanist.permissions.isGranted
import com.google.accompanist.permissions.rememberPermissionState
import com.myescape.core.util.LocationStatus
import com.myescape.core.util.rememberLocationManager
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.presentation.ReusableComponents.EscapeRoomHorizontal
import com.myescape.presentation.ReusableComponents.EscapeRoomItem
import com.myescape.presentation.ReusableComponents.ThemeCard
import com.myescape.presentation.ReusableComponents.ThemeItem
import com.myescape.presentation.ReusableComponents.shimmerEffect
import kotlinx.coroutines.flow.filterNotNull

@OptIn(ExperimentalMaterial3Api::class, ExperimentalPermissionsApi::class)
@Composable
fun HomeScreen(
    navController: NavController,
    // ViewModel is passed as a dependency, Hilt will provide it
    viewModel: HomeViewModel = hiltViewModel()
) {
    // Observe the state flows from the ViewModel
    val isLoadingRecomendation by viewModel.isLoadingRecomendation.collectAsState()
    val recommendationsRoomsData by viewModel.recommendationsRoom.collectAsState()
    val errorMessage by viewModel.error.collectAsState()

    val isLoadingTheme by viewModel.isLoadingTheme.collectAsState()
    val themeData by viewModel.themes.collectAsState()

    val context = LocalContext.current
    val locationStatus by rememberLocationManager(context)
    val permissionState = rememberPermissionState(android.Manifest.permission.ACCESS_FINE_LOCATION)
    val showLocationDialog = remember { mutableStateOf(false) }

    // ✅ Trigger on first appearance
    LaunchedEffect(Unit) {
        if ((locationStatus is LocationStatus.Idle || locationStatus is LocationStatus.Error) &&
            !permissionState.status.isGranted
        ) {
//            showLocationDialog.value = true
        }
        viewModel.getRecommendations("google-oauth2|118338039035205348081")
        viewModel.getThemes()
    }

    // ✅ Request permission via up-to-date lambda (fix stale reference bug)
    val onContinue = {
        Log.d("dsds", "✅ HomeScreen: onContinue called")
        showLocationDialog.value = false
//        permissionState.launchPermissionRequest()
    }

    // ✅ Show permission prompt dialog
    if ((locationStatus is LocationStatus.Idle || locationStatus is LocationStatus.Error) &&
        !permissionState.status.isGranted &&
        showLocationDialog.value
    ) {
        Log.d("dsds", "🚨 Showing LocationPermissionPrompt")
//        LocationPermissionPrompt(
//            onContinue = {
//                Log.d("dsds", "✅ onContinue CALLED")
//
//                try {
//                    showLocationDialog.value = false
//                    permissionState.launchPermissionRequest()
//                    Log.d("dsds", "📢 launchPermissionRequest called")
//                } catch (e: Exception) {
//                    Log.e("dsds", "❌ Exception: ${e.message}", e)
//                }
//            }
//        )

    } else {
        Log.d("dsds", "ℹ️ HomeScreen: Skipping location dialog")
    }

    // ✅ React to location success
    LaunchedEffect(locationStatus) {
        if (locationStatus is LocationStatus.Success) {
            val loc = locationStatus as LocationStatus.Success
            Log.d("dsds", "✅ HomeScreen: Location received: ${loc.lat}, ${loc.lon}")
//            viewModel.getNearbyRooms(lat = loc.lat, lon = loc.lon)
        }
    }
    Box(modifier = Modifier.fillMaxSize()) {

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
                    when {
                        isLoadingTheme -> {
                            LazyRow(
                                modifier = Modifier
                                    .fillMaxWidth()
//                                .padding(horizontal = 1.dp)
                            ) {
                                items(3) {
                                    SkeletonRoomCard()
                                }
                            }

                        }
                        // If data is received and no error, we simply acknowledge the API call was made
                        // No data is displayed on the UI as per the request.
                        else -> {
                            // This block will be reached if data is loaded successfully or if there are no recommendations
                            // and no loading/error state. No UI elements for recommendations will be shown.
                            HorizontalThemeList(
                                items = themeData ?: emptyList(),
                                navController = navController
                            )
                        }
                    }
                }

                // Handle API call state, but do not display data
                Section(title = stringResource(id = R.string.recommended_for_you)) {
                    when {
                        isLoadingRecomendation -> {
                            LazyRow(
                                modifier = Modifier
                                    .fillMaxWidth()
//                                .padding(horizontal = 1.dp)
                            ) {
                                items(3) {
                                    SkeletonRoomCard()
                                }
                            }

                        }

                        errorMessage != null -> {
                            // Show error message if API call fails
//                        Log.d("errorMessage", "errorMessage: $isLoading")
                            Column(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalAlignment = Alignment.CenterHorizontally
                            ) {
                                Text(
                                    text = "Error: $errorMessage",
                                    color = Color.Red,
                                    textAlign = TextAlign.Center,
                                    modifier = Modifier.padding(bottom = 8.dp)
                                )
                                Button(onClick = { viewModel.getRecommendations("someUserId") }) {
                                    Text("Retry")
                                }
                            }
                        }
                        // If data is received and no error, we simply acknowledge the API call was made
                        // No data is displayed on the UI as per the request.
                        else -> {
                            // This block will be reached if data is loaded successfully or if there are no recommendations
                            // and no loading/error state. No UI elements for recommendations will be shown.
                            HorizontalRoomList(
                                items = recommendationsRoomsData ?: emptyList(),
                                navController = navController
                            )
                        }
                    }
                }
                Spacer(modifier = Modifier.height(80.dp))

            }
        }

        // Show location popup only if needed
//        if (!permissionState.status.isGranted) {
//            LocationPermissionPrompt {
//                permissionState.launchPermissionRequest()
//            }
//        }

    }
}

fun mapToRecommendationItem(data: ExecutegetRecommendationQuery.ExecutegetRecommendation): EscapeRoomItem {
    return EscapeRoomItem(
        id = data.id.toString(),
        title = data.RoomName ?: "",
        genre = data.Themes ?: "",
        subtitle = data.CompanyName ?: "",
        distance =  // Optional fallback in case latitude/longitude is missing
        (0..10000).random().toDouble(), // TODO: Replace with real distance calculation
        imageUrl = data.URLmedia ?: "" // optional: use Coil if loading from URL
    )
}

@Composable
fun SkeletonRoomCard() {
    Box(
        modifier = Modifier
            .padding(end = 12.dp)
            .size(180.dp, 140.dp)
            .clip(RoundedCornerShape(16.dp))
            .shimmerEffect()
    )
}

@Composable
fun SearchBar() {
    OutlinedTextField(
        value = "",
        onValueChange = {},

        placeholder = { Text(stringResource(id = R.string.find_a_room_near_you)) },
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
fun HorizontalThemeList(items: List<ThemeItem>, navController: NavController) {
    LazyRow(contentPadding = PaddingValues(horizontal = 1.dp)) {
        items(items) { item ->
            ThemeCard(
                themeItem = item,
                modifier = Modifier.padding(end = 12.dp),
                onClick = {

                }
            )
        }
    }
}

@Composable
fun HorizontalRoomList(items: List<EscapeRoomItem>, navController: NavController) {
    LazyRow(contentPadding = PaddingValues(horizontal = 1.dp)) {
        items(items) { item ->
            EscapeRoomHorizontal.RoomCard(
                roomItem = item,
                modifier = Modifier.padding(end = 12.dp),
                onClick = {
                    navController.navigate(Routes.RoomDetail)
                }
            )
        }
    }
}

@Composable
fun LocationPermissionPrompt(onContinue: () -> Unit) {
    val updatedOnContinue by rememberUpdatedState(onContinue)

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(Color(0xAA000000)),
        contentAlignment = Alignment.Center
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 32.dp)
                .background(Color.White, shape = RoundedCornerShape(24.dp))
                .padding(vertical = 32.dp, horizontal = 24.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Icon(
                painter = painterResource(id = R.drawable.localation),
                contentDescription = null,
                tint = Color.Unspecified,
                modifier = Modifier.size(120.dp)
            )

            Spacer(modifier = Modifier.height(24.dp))

            Text(
                text = stringResource(id = R.string.Activer_votre_localisation_title),
                fontSize = 20.sp,
                fontWeight = FontWeight.Bold,
                color = Color(0xFF001945),
                textAlign = TextAlign.Center
            )

            Spacer(modifier = Modifier.height(12.dp))

            Text(
                text = stringResource(id = R.string.Activer_votre_localisation_description),
                fontSize = 14.sp,
                color = Color.Black,
                textAlign = TextAlign.Center
            )

            Spacer(modifier = Modifier.height(24.dp))

            Button(
                onClick = {
                    Log.d("Test", "Clicked!")
                    updatedOnContinue() // ✅ THIS will always call latest logic
                },
                colors = ButtonDefaults.buttonColors(containerColor = Color(0xFFB0002D)),
                shape = RoundedCornerShape(50),
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 12.dp)
                    .height(48.dp)
            ) {
                Text(
                    text = "OK",
                    color = Color.White,
                    fontWeight = FontWeight.Bold
                )
            }
        }
    }
}



