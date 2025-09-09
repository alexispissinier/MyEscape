package com.myescape.presentation.room

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.util.Log
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.automirrored.filled.StarHalf
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.ArrowBackIosNew
import androidx.compose.material.icons.filled.CameraAlt
import androidx.compose.material.icons.filled.Facebook
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material.icons.filled.LocationOn
import androidx.compose.material.icons.filled.Phone
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.filled.StarBorder
import androidx.compose.material.icons.filled.StarHalf
import androidx.compose.material.icons.filled.StarOutline
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import coil.compose.rememberAsyncImagePainter
import com.google.gson.Gson
import com.myescape.R
import com.myescape.core.navigation.AuthState
import com.myescape.core.navigation.Route
import com.myescape.core.theme.AppColor
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.company.openUrl
import com.myescape.presentation.favorite.FavoriteManager
import com.myescape.presentation.home.HomeViewModel
import kotlinx.coroutines.launch

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RoomDetail(
    navController: NavController,
    room: EscapeRoomItem, // Only ID used
    viewModel: RoomDetailViewModel = hiltViewModel()
) {
    val roomDetail by viewModel.roomDetail.collectAsState()
    val isLoading by viewModel.isLoadingRoomDetail.collectAsState()
    val scrollState = rememberScrollState()
    val context = LocalContext.current

    // Fetch room detail on first launch
    LaunchedEffect(room.id) {
        viewModel.loadRoomDetail(room.id)
    }

    Scaffold(
        modifier = Modifier.background(Color.White),
        topBar = {
            TopAppBar(
                title = { /* Optional Title */ },
                navigationIcon = {
                    IconButton(onClick = { navController.popBackStack() }) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back")
                    }
                }
            )
        },
    ) { padding ->
        if (isLoading || roomDetail == null) {
            Box(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(padding),
                contentAlignment = Alignment.Center
            ) {
                CircularProgressIndicator(
                    color = Color(0xFF980722)
                )
            }
        } else {
            val detail = roomDetail!!

            Column(
                modifier = Modifier
                    .padding(padding)
                    .verticalScroll(scrollState)
                    .padding(horizontal = 16.dp, vertical = 2.dp)
                    .background(Color.White)
            ) {
                Text(detail.name ?: "NA", fontSize = 24.sp, fontWeight = FontWeight.Bold)

                if (detail.status == "CLOSED")
                    ClosedRoomView()

                TextButton(onClick = {
                    val companyJson = Uri.encode(Gson().toJson(detail.company))
                    navController.navigate(Route.CompanyDetail.route + "/$companyJson")
                }, contentPadding = PaddingValues(0.dp)) {
                    Text(
                        text = detail.companyName ?: "NA",
                        color = Color.Black,
                        fontSize = 24.sp,
                        fontWeight = FontWeight.Bold,
                        textDecoration = TextDecoration.Underline
                    )
                }

                Row(
                    horizontalArrangement = Arrangement.spacedBy(5.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    detail.company?.websiteURL?.takeIf { it.isNotBlank() }?.let { url ->
                        TextButton(
                            onClick = { openUrl(context, url) },
                            contentPadding = PaddingValues(0.dp)
                        ) {
                            Text(
                                text = stringResource(id = R.string.visit_site),
                                color = AppColor.PrimaryRed,
                                fontSize = 16.sp,
                                fontWeight = FontWeight.Medium,
                                textDecoration = TextDecoration.Underline
                            )
                        }
                    }

                    detail.company?.instagramURL?.takeIf { it.isNotBlank() }?.let { url ->
                        IconButton(
                            onClick = { openUrl(context, url) },
                            modifier = Modifier.size(32.dp)
                        ) {
                            Icon(
                                painter = painterResource(id = R.drawable.instagram),
                                contentDescription = "Instagram",
                                tint = Color.Unspecified
                            )
                        }
                    }

                    detail.company?.facebookURL?.takeIf { it.isNotBlank() }?.let { url ->
                        IconButton(
                            onClick = { openUrl(context, url) },
                            modifier = Modifier.size(32.dp)
                        ) {
                            Icon(
                                painter = painterResource(id = R.drawable.facebook),
                                contentDescription = "Facebook",
                                tint = Color.Unspecified
                            )
                        }
                    }

                    detail.company?.tripadvisorURL?.takeIf { it.isNotBlank() }?.let { url ->
                        IconButton(
                            onClick = { openUrl(context, url) },
                            modifier = Modifier.size(32.dp)
                        ) {
                            Icon(
                                painter = painterResource(id = R.drawable.tripadvisor),
                                contentDescription = "TripAdvisor",
                                tint = Color.Unspecified
                            )
                        }
                    }

                    detail.company?.youtubeURL?.takeIf { it.isNotBlank() }?.let { url ->
                        IconButton(
                            onClick = { openUrl(context, url) },
                            modifier = Modifier.size(32.dp)
                        ) {
                            Icon(
                                painter = painterResource(id = R.drawable.youtube),
                                contentDescription = "YouTube",
                                tint = Color.Unspecified
                            )
                        }
                    }

                    detail.company?.twitterURL?.takeIf { it.isNotBlank() }?.let { url ->
                        IconButton(
                            onClick = { openUrl(context, url) },
                            modifier = Modifier.size(32.dp)
                        ) {
                            Icon(
                                painter = painterResource(id = R.drawable.x),
                                contentDescription = "Twitter",
                                tint = Color.Unspecified
                            )
                        }
                    }
                }


                // Tapable address row
                detail.address?.let { addr ->
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        modifier = Modifier.clickable {
                            openMap(context, addr)
                        }
                    ) {
                        Icon(Icons.Default.LocationOn, tint = AppColor.PrimaryRed, contentDescription = null)
                        Text(addr, color = AppColor.PrimaryRed)
                    }
                }

                Spacer(Modifier.height(8.dp))

                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(180.dp)
                        .clip(RoundedCornerShape(8.dp))
                ) {
                    Image(
                        painter = rememberAsyncImagePainter(detail.imageUrl),
                        contentDescription = null,
                        modifier = Modifier.fillMaxSize(),
                        contentScale = ContentScale.Crop
                    )
                    Column(modifier = Modifier.padding(8.dp)) {
                        detail.themeList.forEach {
                            GenreChip(it)
                            Spacer(Modifier.height(6.dp))
                        }
                    }
                    FavoriteToggleButton(
                        roomId = room.id ?: "",
                        viewModel = viewModel,
                        modifier = Modifier.align(Alignment.TopEnd)
                    )
                }

                Spacer(Modifier.height(12.dp))

                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .horizontalScroll(rememberScrollState()), // Enable horizontal scrolling
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    detail.duration?.let {
                        InfoChip("$it min", Color(0xFF980722)) // Dark Red
                    }

                    detail.minPlayers?.let {
                        InfoChip("$it ${stringResource(id = R.string.players)}", Color(0xFFA33E51)) // Maroon
                    }

                    detail.price?.takeIf { it.isNotBlank() }?.let {
                        InfoChip(it, Color(0xFFEF9292)) // Soft Pink
                    }

                    detail.minAge?.let {
                        InfoChip("$it ${stringResource(id = R.string.min_years)}", Color(0xFFFF8BA1)) // Light Pink
                    }
                }


                Spacer(Modifier.height(20.dp))

                detail.fouille?.let { value ->
                    RoomProgressItem(title = stringResource(id = R.string.Fouille), progress = value)
                }

                detail.manipulation?.let { value ->
                    RoomProgressItem(title = stringResource(id = R.string.handling), progress = value)
                }

                detail.reflexion?.let { value ->
                    RoomProgressItem(title = stringResource(id = R.string.reflection), progress = value)
                }

                Spacer(Modifier.height(20.dp))
                if (detail.languageList.isNotEmpty()) {
                    Text(stringResource(id = R.string.available_languages), fontWeight = FontWeight.Bold)
                    Spacer(Modifier.height(5.dp))
                    val flagMap = mapOf(
                        "en" to "\uD83C\uDDEC\uD83C\uDDE7", // 🇬🇧 UK (English)
                        "fr" to "\uD83C\uDDEB\uD83C\uDDF7", // 🇫🇷 France
                        "de" to "\uD83C\uDDE9\uD83C\uDDEA", // 🇩🇪 Germany
                        "es" to "\uD83C\uDDEA\uD83C\uDDF8", // 🇪🇸 Spain
                        "it" to "\uD83C\uDDEE\uD83C\uDDF9", // 🇮🇹 Italy
                        "pt" to "\uD83C\uDDF5\uD83C\uDDF9", // 🇵🇹 Portugal
                        "gb" to "\uD83C\uDDEC\uD83C\uDDE7"  // 🇬🇧 UK
                    )

                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        detail.languageList.forEach { code ->
                            val flag = flagMap[code.lowercase()] ?: code.uppercase()
                            Text(flag, fontSize = 20.sp)
                        }
                    }

                    Spacer(Modifier.height(8.dp))
                }
                if (detail.isAdaptableDifficulty ?: false) {
                    Text( stringResource(id = R.string.adjustable_difficulty), fontWeight = FontWeight.Bold)
                }
                Spacer(Modifier.height(20.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    val rating = (detail.rating ?: 0.0).coerceIn(0.0, 5.0)
                    val fullStars = rating.toInt()
                    val hasHalfStar = (rating - fullStars) >= 0.5
                    val emptyStars = 5 - fullStars - if (hasHalfStar) 1 else 0

                    repeat(fullStars) {
                        Icon(Icons.Default.Star, contentDescription = null, tint = AppColor.PrimaryRed)
                    }
                    if (hasHalfStar) {
                        Icon(Icons.AutoMirrored.Filled.StarHalf, contentDescription = null, tint = AppColor.PrimaryRed)
                    }
                    repeat(emptyStars) {
                        Icon(Icons.Default.StarOutline, contentDescription = null, tint = AppColor.PrimaryRed)
                    }
                    Spacer(Modifier.width(8.dp))
                    Text("${detail.numberOfRating?.toInt() ?: 0} ${stringResource(id = R.string.reviews)}")
                }

                Spacer(Modifier.height(20.dp))

                // Reserve Button
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 40.dp), // 40dp leading & trailing
                    horizontalArrangement = Arrangement.spacedBy(12.dp),
                ) {
                    val websiteUrl = detail.company?.websiteURL

                    if (!websiteUrl.isNullOrBlank()) {
                        // Website button
                        Button(
                            onClick = { openUrl(context, websiteUrl) },
                            modifier = Modifier
                                .weight(1f)
                                .height(48.dp),
                            colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF8B0013))
                        ) {
                            Text(stringResource(id = R.string.reserve), color = Color.White)
                        }

                        // Add Game button
                        Button(
                            onClick = {
                                val json = Uri.encode(Gson().toJson(room)) // EscapeRoomItem
                                navController.navigate("addRoomWithPrefill?selectedRoomJson=$json")
                            },
                            modifier = Modifier
                                .weight(1f)
                                .height(48.dp),
                            colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF8B0013))
                        ) {
                            Text(stringResource(id = R.string.add_a_game), color = Color.White)
                        }
                    } else {
                        // Only Add Game button (full width)
                        Button(
                            onClick = {
                                val json = Uri.encode(Gson().toJson(room)) // EscapeRoomItem
                                navController.navigate("addRoomWithPrefill?selectedRoomJson=$json")
                            },
                            modifier = Modifier
                                .weight(1f)
                                .height(48.dp),
                            colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF8B0013))
                        ) {
                            Text(stringResource(id = R.string.add_a_game), color = Color.White)
                        }
                    }
                }


                HorizontalDivider(
                    color = Color.LightGray,
                    thickness = 1.dp,
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(vertical = 20.dp)
                )

                Text(stringResource(id = R.string.description), fontSize = 20.sp, fontWeight = FontWeight.Bold)
                Spacer(Modifier.height(4.dp))
                Text(
                    text = detail.description ?: stringResource(id = R.string.no_description),
                    fontSize = 16.sp
                )

                Spacer(modifier = Modifier.height(80.dp))
            }
        }
    }

}
fun openUrl(context: Context, url: String) {
    val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
    context.startActivity(intent)
}

fun openMap(context: Context, address: String) {
    val mapUri = Uri.parse("geo:0,0?q=${Uri.encode(address)}")
    val intent = Intent(Intent.ACTION_VIEW, mapUri)
    intent.setPackage("com.google.android.apps.maps")
    if (intent.resolveActivity(context.packageManager) != null) {
        context.startActivity(intent)
    } else {
        // fallback if no Maps app
        context.startActivity(Intent(Intent.ACTION_VIEW, mapUri))
    }
}


@Composable
fun GenreChip(text: String) {
    Surface(
        shape = RoundedCornerShape(16.dp),
        color = Color.White.copy(alpha = 0.85f),
        border = BorderStroke(1.dp, Color.LightGray),
        modifier = Modifier.padding(end = 4.dp)
    ) {
        Text(
            text,
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 4.dp),
            fontSize = 12.sp
        )
    }
}

@Composable
fun InfoChip(text: String, backgroundColor: Color) {
    Surface(
        shape = RoundedCornerShape(20.dp),
        color = backgroundColor
    ) {
        Text(
            text,
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp),
            color = Color.White,
            fontSize = 14.sp
        )
    }
}

@Composable
fun RoomProgressItem(title: String, progress: Int) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 8.dp)
    ) {
        Text(title, fontWeight = FontWeight.Medium)

        Spacer(modifier = Modifier.height(2.dp))

        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
            modifier = Modifier.fillMaxWidth()
        ) {
            LinearProgressIndicator(
                progress = { (progress / 100f).coerceIn(0f, 1f) }, // NEW API
                modifier = Modifier
                    .weight(1f)
                    .height(6.dp)
                    .clip(RoundedCornerShape(4.dp)),
                color = Color(0xFF980722)
            )

            Spacer(Modifier.width(6.dp))

            Text("$progress%", fontWeight = FontWeight.Medium)
        }
    }
}

@Composable
fun ClosedRoomView() {
    Box(
        modifier = Modifier
            .height(68.dp)
            .fillMaxWidth()
            .padding( vertical = 10.dp)
            .border(
                width = 1.dp,
                color = Color(0xFFE22323),
                shape = RoundedCornerShape(6.dp)
            ),
        contentAlignment = Alignment.Center
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.Center
        ) {
            Image(
                painter = painterResource(id = R.drawable.closedroom),
                contentDescription = "Closed Room",
                modifier = Modifier.size(20.dp)
            )

            Spacer(modifier = Modifier.width(8.dp))

            Text(
                text = stringResource(id = R.string.ClosedRoom),
                fontSize = 16.sp,
                fontWeight = FontWeight.Bold,
                color = Color(0xFFE22323)
            )

            Spacer(modifier = Modifier.width(8.dp))

            Image(
                painter = painterResource(id = R.drawable.closedroom),
                contentDescription = "Closed Room",
                modifier = Modifier.size(20.dp)
            )
        }
    }
}


@Composable
fun FavoriteToggleButton(
    roomId: String,
    viewModel: RoomDetailViewModel,
    modifier: Modifier = Modifier
) {
    val favoriteIds by viewModel.favoriteRoomIds.collectAsState()
    val isFavorite = favoriteIds.contains(roomId)
    val context = LocalContext.current
    val scope = rememberCoroutineScope()

    // Logging
    LaunchedEffect(favoriteIds, roomId) {
        Log.d("FavoriteToggle", "Room ID: $roomId")
        Log.d("FavoriteToggle", "Favorites Loaded: ${favoriteIds} items")
        Log.d("FavoriteToggle", "Is favorite: $isFavorite")
    }

    IconButton(
        onClick = {
            if (AuthState.isGuestEnabled.value) {
                AuthState.disableGuestMode()
            } else {
                scope.launch {
                    viewModel.toggleFavorite(
                        context = context,
                        roomId = roomId
                    )
                }
            }
        },
        modifier = modifier
    ) {
        Icon(
            imageVector = Icons.Default.Favorite,
            contentDescription = if (isFavorite) "Remove from favorites" else "Add to favorites",
            tint = if (isFavorite) AppColor.PrimaryRed else Color.White
        )
    }
}


