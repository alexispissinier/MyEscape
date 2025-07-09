package com.myescape.presentation.home

import android.Manifest
import android.net.Uri
import android.util.Log
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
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
import com.google.gson.Gson
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.LocationManager
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.domain.models.toEscapeRoomItem
//import com.myescape.Manifest
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.presentation.ReusableComponents.EscapeRoomHorizontal
import com.myescape.presentation.ReusableComponents.ThemeCard
import com.myescape.presentation.ReusableComponents.ThemeItem
import com.myescape.presentation.ReusableComponents.shimmerEffect
import kotlinx.coroutines.flow.filterNotNull

@OptIn(ExperimentalMaterial3Api::class, ExperimentalPermissionsApi::class)
@Composable
fun HomeScreen(
    navController: NavController,
    onSelectSearchTab: () -> Unit,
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
//    val locationStatus by rememberLocationManager(context)
    val permissionState = rememberPermissionState(Manifest.permission.ACCESS_FINE_LOCATION)
    val showLocationDialog = remember { mutableStateOf(true) }

    val isLoadingNearBy by viewModel.isLoadingNearbyRooms.collectAsState()
    val nearByRoomsData by viewModel.nearbyRooms.collectAsState()
    val typography = adaptiveTypography()
    val userInfo by viewModel.userInfo.collectAsState()
    val locationPermissionLauncher = rememberLauncherForActivityResult (
        contract = ActivityResultContracts.RequestPermission()
    ) { isGranted ->
        Log.d("dsds", "📢 Permission result: $isGranted")
        if (isGranted) {
           // Toast.makeText(context, "Permission granted", Toast.LENGTH_SHORT).show()
            // Start location updates here if needed
            LocationManager.getCurrentLocation { location ->
                if (location != null) {
                    Log.d("dsds", "Fetched: ${location.latitude}, ${location.longitude}")
                    viewModel.getNearbyRooms(lat = location.latitude, lon = location.longitude)
                }
            }
        } else {
            //Toast.makeText(context, "Permission denied", Toast.LENGTH_SHORT).show()
        }
    }

    // ✅ Trigger on first appearance
    LaunchedEffect(Unit) {
        if (permissionState.status.isGranted) {
            LocationManager.getCurrentLocation { location ->
                if (location != null) {
                    Log.d("dsds", "Fetched: ${location.latitude}, ${location.longitude}")
                    viewModel.getNearbyRooms(lat = location.latitude, lon = location.longitude)
                }
            }
        }
        viewModel.getRecommendations("google-oauth2|118338039035205348081")
        viewModel.getThemes()
    }

    Box(modifier = Modifier.fillMaxSize()) {

        Scaffold(
            topBar = {
                TopAppBar(
                    title = {
                        Text(
                            text = stringResource(id = R.string.greeting) + " " + (userInfo?.name ?: ""),
                            modifier = Modifier.padding(start = 16.dp),
                            color = AppColor.homeTitle,
                            style = typography.homeHeader
                        )
                    },
                    actions = {
                        IconButton(
                            onClick = {
                                navController.navigate(Routes.ProfileScreen)
                            },
                            modifier = Modifier.padding(end = 16.dp)
                        ) {
                            val userInfo = viewModel.userInfo.collectAsState().value // Or pass it directly
                            val imageUrl = userInfo?.profilePicture?.let { picture ->
                                if ("gravatar.com" in picture) {
                                    Uri.parse(picture).getQueryParameter("d")
                                } else picture
                            }
                            val fallbackInitial = userInfo?.name
                                ?.trim()
                                ?.takeIf { it.isNotBlank() }
                                ?.firstOrNull()
                                ?.uppercaseChar()
                                ?.toString()
                                ?: "M"

                            if (imageUrl.isNullOrBlank()) {
                                Box(
                                    modifier = Modifier
                                        .size(40.dp)
                                        .clip(CircleShape)
                                        .background(AppColor.PrimaryRed),
                                    contentAlignment = Alignment.Center
                                ) {
                                    Text(
                                        text = fallbackInitial,
                                        color = Color.White,
                                        style = MaterialTheme.typography.bodyMedium
                                    )
                                }
                            } else {
                                Image(
                                    painter = rememberAsyncImagePainter(imageUrl),
                                    contentDescription = "Profile",
                                    modifier = Modifier
                                        .size(40.dp)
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

                SearchBar(onClick = {
                    onSelectSearchTab()
                })

                Spacer(modifier = Modifier.height(24.dp))

                Section(title = stringResource(id = R.string.nearby)) {
                    when {
                        isLoadingNearBy -> {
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
                            HorizontalRoomList(
                                items = nearByRoomsData ?: emptyList(),
                                navController = navController
                            )
                        }
                    }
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
        if (!permissionState.status.isGranted &&
            showLocationDialog.value
        ) {
            LocationPermissionPrompt {
                Log.d("Test", "action on continue!")
                showLocationDialog.value = false
                Log.d("dsds", "Permission granted? ${permissionState.status.isGranted}")

                Log.d("dsds", "📍 Requesting location permission via launcher")
                locationPermissionLauncher.launch(Manifest.permission.ACCESS_FINE_LOCATION)
            }
        }

    }
}

fun mapToRecommendationItem(data: ExecutegetRecommendationQuery.ExecutegetRecommendation): EscapeRoomItem {
    val latitude = data.latitude?.toDoubleOrNull() ?: 0.0
    val longitude = data.longitude?.toDoubleOrNull() ?: 0.0

    val themeList = data.Themes
        ?.split(",")
        ?.map { it.trim() }
        ?.filter { it.isNotEmpty() }
        ?: emptyList()

    return EscapeRoomItem(
        id = data.id.toString(),
        name = data.RoomName ?: "",
        imageUrl = data.URLmedia ?: "",
        companyName = data.CompanyName ?: "",
        latitude = latitude,
        longitude = longitude,
        minPlayers = 2, // Default value since not present in API
        difficulty = data.Difficulty ?: "",
        priceMax = 0.0, // Default/fallback, unless price is added to API
        rating = data.AvgRating?.toDouble(), // Convert Int? to Double?
        themeList = themeList,
        maxPlayers = 0,
        isAdaptableDifficulty = false,
        duration = 0,
        minAge = 0,
        fouille = 0,
        manipulation = 0,
        reflexion = 0,
        price = "",
        languageList = emptyList(),
        address = "",
        description = "",
        company = null,
        numberOfRating = data.NbOfRating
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
fun SearchBar(onClick: () -> Unit) {
    Box(
        modifier = Modifier
            .fillMaxWidth()
            .background(Color(0xFFEEEEEE), shape = RoundedCornerShape(12.dp))
            .clickable {
                Log.d("SearchBar", "Search clicked")
                onClick()
            }
            .padding(12.dp)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(
                imageVector = Icons.Default.Search,
                contentDescription = null,
                tint = Color.Gray
            )
            Spacer(modifier = Modifier.width(8.dp))
            Text(
                text = stringResource(id = R.string.find_a_room_near_you),
                color = Color.Gray
            )
        }
    }
}


@Composable
fun Section(title: String, content: @Composable () -> Unit) {
    val typography = adaptiveTypography()

    Text(
        text = title,
        style = typography.homeSectionHeader,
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
                    val roomJson = Uri.encode(Gson().toJson(item)) // Replace `room` with your EscapeRoomItem instance
                    navController.navigate(Routes.RoomDetailRoute(roomJson))
                    //navController.navigate(Routes.RoomDetail)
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



