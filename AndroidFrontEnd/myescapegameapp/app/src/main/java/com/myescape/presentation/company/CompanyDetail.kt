package com.myescape.presentation.company
import android.content.Context
import android.content.Intent
import android.content.res.Resources
import android.location.Location
import android.net.Uri
import android.util.Log
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.automirrored.filled.StarHalf
import androidx.compose.material.icons.filled.CameraAlt
import androidx.compose.material.icons.filled.Facebook
import androidx.compose.material.icons.filled.LocationOn
import androidx.compose.material.icons.filled.Phone
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.filled.StarBorder
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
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
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import coil.compose.AsyncImage
import coil.compose.rememberAsyncImagePainter
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.MapView
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.model.LatLng
import com.google.android.gms.maps.model.LatLngBounds
import com.google.android.gms.maps.model.MapStyleOptions
import com.google.android.gms.maps.model.MarkerOptions
import com.google.gson.Gson
import com.google.maps.android.clustering.ClusterItem
import com.google.maps.android.clustering.ClusterManager
import com.myescape.R
import com.myescape.core.navigation.Route
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.CustomTypography
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.LocationManager
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.room.ClosedRoomView
import com.myescape.presentation.search.mapbase.RoomMapView
import kotlin.math.log

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CompanyDetail(
    navController: NavController,
    company: EscapeRoomCompany, // Only ID used
    viewModel: CompanyDetailViewModel = hiltViewModel()
) {
    val scrollState = rememberScrollState()
    val context = LocalContext.current
    val companyDetail by viewModel.companyDetail.collectAsState()
    val typography = adaptiveTypography()
    LaunchedEffect(company.id) {
        viewModel.loadCompanyDetail(company.id)
    }

    Scaffold(
        modifier = Modifier.background(Color.White),
        topBar = {
            TopAppBar(
                title = {},
                navigationIcon = {
                    IconButton(onClick = {
                        navController.popBackStack()
                    }) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back")
                    }
                }
            )
        }
    ) { padding ->
        companyDetail?.let { detail ->
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .verticalScroll(scrollState)
                    .padding(padding)
                    .padding(16.dp)
            ) {
                // Header
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Image(
                        painter = rememberAsyncImagePainter(detail.imageUrl),
                        contentDescription = "Logo",
                        modifier = Modifier
                            .size(64.dp)
                            .clip(RoundedCornerShape(8.dp))
                    )
                    Spacer(modifier = Modifier.width(12.dp))
                    Text(detail.companyName ?: "Company", fontSize = 24.sp, fontWeight = FontWeight.Bold)
                }

                Spacer(modifier = Modifier.height(8.dp))

                if (detail.status == "CLOSED")
                    ClosedCompanyView()

                // Social + Website
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(5.dp)
                ) {
                    detail.websiteURL?.takeIf { it.isNotBlank() }?.let { url ->
                        TextButton(onClick = { openUrl(context, url) }) {
                            Text(
                                text = stringResource(id = R.string.visit_site),
                                style = typography.underlinePlain,
                                color = AppColor.PrimaryRed
                            )
                        }
                    }

                    detail.instagramURL?.takeIf { it.isNotBlank() }?.let { url ->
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

                    detail.facebookURL?.takeIf { it.isNotBlank() }?.let { url ->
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

                    detail.tripadvisorURL?.takeIf { it.isNotBlank() }?.let { url ->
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

                    detail.youtubeURL?.takeIf { it.isNotBlank() }?.let { url ->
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

                    detail.twitterURL?.takeIf { it.isNotBlank() }?.let { url ->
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



                Spacer(modifier = Modifier.height(8.dp))

                // Map or Image

                val roomPins = detail.rooms.mapNotNull { room ->
                    val lat = room.latitude
                    val lon = room.longitude

                    if (lat != null && lon != null) {
                        EscapeRoomItem(
                            id = room.id ?: "",
                            name = room.name ?: "Room",
                            latitude = lat,
                            longitude = lon,
                            imageUrl = room.imageUrl ?: "",
                            minPlayers = room.minPlayers,
                            maxPlayers = room.maxPlayers,
                            difficulty = room.difficulty,
                            isAdaptableDifficulty = room.isAdaptableDifficulty,
                            duration = room.duration,
                            minAge = room.minAge,
                            fouille = room.fouille,
                            manipulation = room.manipulation,
                            reflexion = room.reflexion,
                            price = room.price,
                            priceMax = room.priceMax,
                            numberOfRating = room.numberOfRating,
                            rating = room.rating,
                            themeList = room.themeList,
                            languageList = room.languageList,
                            address = room.address,
                            description = room.description,
                            companyName = detail.companyName,
                            company = null,
                            status = detail.status
                        )
                    } else null
                }.distinctBy { Pair(it.latitude, it.longitude) }
                    .take(10) // Optional: avoid overloading map

                if (roomPins.isNotEmpty()) {
                    val centerLatLng = LatLng(
                        roomPins.first().latitude ?: 0.0,
                        roomPins.first().longitude ?: 0.0
                    )

                    Spacer(modifier = Modifier.height(8.dp))

                    CompanyMapView(
                        rooms = roomPins, // List<EscapeRoomItem> with valid lat/lon
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(200.dp)
                            .clip(RoundedCornerShape(12.dp))
                    )
                }


// Extract and display all distinct room addresses
                detail.rooms
                    .mapNotNull { it.address }
                    .distinct()
                    .forEach { addr ->
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable {
                                    openMap(context, addr)
                                }
                                .padding(vertical = 4.dp)
                        ) {
                            Icon(
                                Icons.Default.LocationOn,
                                tint = AppColor.PrimaryRed,
                                contentDescription = null
                            )
                            Text(addr, color = AppColor.PrimaryRed)
                        }
                    }

                Spacer(modifier = Modifier.height(8.dp))


                detail.phone?.let { phone ->
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        modifier = Modifier
                            .clickable {
                                val intent = Intent(Intent.ACTION_DIAL).apply {
                                    data = Uri.parse("tel:$phone")
                                }
                                context.startActivity(intent)
                            }
                    ) {
                        Icon(Icons.Default.Phone, tint = AppColor.PrimaryRed, contentDescription = null)
                        Text(phone, color = AppColor.PrimaryRed)
                    }
                    Spacer(modifier = Modifier.height(16.dp))
                }


                // About section
                if (!detail.description.isNullOrBlank()) {
                    Text(stringResource(id = R.string.about), fontWeight = FontWeight.Bold, fontSize = 20.sp)
                    Text(detail.description!!, fontSize = 16.sp)
                    Spacer(modifier = Modifier.height(16.dp))
                }

                // All Rooms
                if (detail.rooms.isNotEmpty()) {
                    Text(stringResource(id = R.string.all_rooms), fontWeight = FontWeight.Bold, fontSize = 20.sp)
                    Spacer(modifier = Modifier.height(15.dp))

                    detail.rooms.forEach { room ->
                        RoomItem(
                            item = room,
                            userLocation = LocationManager.lastLocation,
                            navController = navController
                        )
                        Spacer(modifier = Modifier.height(12.dp))
                    }
                }
            }
        }
    }
}
fun openUrl(context: Context, url: String) {
    val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
    context.startActivity(intent)
}

fun openMap(context: Context, address: String) {
    val uri = Uri.parse("geo:0,0?q=${Uri.encode(address)}")
    val intent = Intent(Intent.ACTION_VIEW, uri)
    intent.setPackage("com.google.android.apps.maps")
    if (intent.resolveActivity(context.packageManager) != null) {
        context.startActivity(intent)
    }
}

@Composable
fun ClosedCompanyView() {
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
                text = stringResource(id = R.string.ClosedCompany),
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
fun RoomItem(
    item: EscapeRoomItem,
    userLocation: Location?,
    navController: NavController
) {
    val distanceKm = remember(item.latitude, item.longitude, userLocation) {
        getDistanceInKm(userLocation, item.latitude, item.longitude)
    }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .clickable {
                val roomJson = Uri.encode(Gson().toJson(item))
                navController.navigate(Route.RoomDetail.route + "?roomJson=$roomJson")
            }
//            .padding(vertical = 12.dp)
    ) {
        Spacer(modifier = Modifier.width(15.dp))
        Row(modifier = Modifier.fillMaxWidth()) {
            AsyncImage(
                model = item.imageUrl,
                contentDescription = item.name,
                modifier = Modifier
                    .size(100.dp) // ⬆️ Increased image size
                    .clip(RoundedCornerShape(10.dp)),
                contentScale = ContentScale.Crop
            )

            Spacer(modifier = Modifier.width(12.dp))

            Column(
                modifier = Modifier
                    .weight(1f)
                    .align(Alignment.CenterVertically)
            ) {
                Text(
                    text = item.name ?: "Unnamed",
                    style = MaterialTheme.typography.titleMedium.copy(fontWeight = FontWeight.SemiBold)
                )

                Spacer(modifier = Modifier.height(6.dp)) // ⬆️ More spacing

                Text(
                    text = item.companyName ?: "",
                    style = MaterialTheme.typography.bodySmall,
                    color = Color.Gray
                )

                Spacer(modifier = Modifier.height(5.dp))

                Text(
                    text = item.themeList.joinToString(),
                    style = MaterialTheme.typography.bodySmall,
                    color = Color.Gray
                )

                Spacer(modifier = Modifier.height(5.dp))

                item.difficulty?.let { difficultyStr ->
                    val difficultyEnum = DifficultyEnum.fromRawValue(difficultyStr)
                    difficultyEnum?.let { diff ->
                        Text(
                            text = stringResource(id = diff.displayTitle),
                            style = MaterialTheme.typography.bodySmall,
                            color = Color(diff.color)
                        )
                    }
                }
            }

            Column(
                horizontalAlignment = Alignment.End,
                verticalArrangement = Arrangement.Center,
                modifier = Modifier.align(Alignment.CenterVertically)
            ) {
                Text(
                    text = "${item.numberOfRating ?: 0} avis",
                    style = MaterialTheme.typography.bodySmall,
                    color = Color.Gray
                )

                Spacer(modifier = Modifier.height(3.dp))

                // Stars Row
                Row {
                    repeat(5) { i ->
                        val rating = item.rating ?: 0.0
                        val filled = rating >= (i + 1)
                        val half = rating >= i + 0.5 && rating < i + 1

                        Icon(
                            imageVector = when {
                                filled -> Icons.Filled.Star
                                half -> Icons.AutoMirrored.Filled.StarHalf
                                else -> Icons.Default.StarBorder
                            },
                            contentDescription = null,
                            tint = Color(0xFF7B0D04),
                            modifier = Modifier.size(16.dp)
                        )
                    }
                }

                Spacer(modifier = Modifier.height(6.dp))

                if (distanceKm != null)
                Text(
                    text = "$distanceKm km",
                    style = MaterialTheme.typography.bodySmall.copy(fontWeight = FontWeight.Medium),
                    color = Color(0xFF2B2D3A)
                )
            }
        }

        Spacer(modifier = Modifier.height(15.dp))

        Divider(
            color = Color(0xFFE5E5E5),
            thickness = 1.dp,
            modifier = Modifier.fillMaxWidth()
        )
    }
}




@Composable
fun CompanyMapView(
    rooms: List<EscapeRoomItem>,
    modifier: Modifier = Modifier
) {
    val context = LocalContext.current

    AndroidView(
        modifier = modifier,
        factory = { ctx ->
            val mapView = MapView(ctx)
            mapView.onCreate(null)
            mapView.onResume()

            mapView.getMapAsync { googleMap ->
                MapsInitializer.initialize(ctx)

                googleMap.uiSettings.apply {
                    isZoomControlsEnabled = false
                    isMapToolbarEnabled = false
                    isMyLocationButtonEnabled = false
                }

                // Optional custom style
                try {
                    val success = googleMap.setMapStyle(
                        MapStyleOptions.loadRawResourceStyle(ctx, R.raw.map_style)
                    )
                    if (!success) {
                        Log.e("CompanyMapView", "Map style parsing failed.")
                    }
                } catch (e: Resources.NotFoundException) {
                    Log.e("CompanyMapView", "Map style resource not found", e)
                }

                val boundsBuilder = LatLngBounds.Builder()

                // Add each marker directly without clustering
                rooms.forEach { room ->
                    val lat = room.latitude ?: return@forEach
                    val lon = room.longitude ?: return@forEach
                    val latLng = LatLng(lat, lon)

                    boundsBuilder.include(latLng)

                    googleMap.addMarker(
                        MarkerOptions()
                            .position(latLng)
                            .title(room.name)
                            .snippet(room.companyName ?: "")
                    )
                }

                // Adjust camera to show all markers
                if (rooms.isNotEmpty()) {
                    try {
                        val bounds = boundsBuilder.build()
                        googleMap.moveCamera(CameraUpdateFactory.newLatLngBounds(bounds, 100))
                    } catch (e: Exception) {
                        Log.e("CompanyMapView", "Camera move failed: ${e.message}")
                    }
                }
            }

            mapView
        },
        update = { it.onResume() }
    )
}


enum class DifficultyEnum(val rawValue: String, val displayTitle: Int, val color: Long) {
    Easy("1", R.string.easy, 0xFFF1A2A2),
    Medium("2", R.string.medium, 0xFFDA9E50),
    Hard("3", R.string.hard, 0xFF7B0D04),
    Expert("4", R.string.expert, 0xFF000000);

    companion object {
        fun fromRawValue(value: String): DifficultyEnum? =
            entries.find { it.rawValue == value }
    }
}

fun getDistanceInKm(from: Location?, toLat: Double?, toLon: Double?): String? {
    if (from == null || toLat == null || toLon == null) return null

    val targetLocation = Location("target").apply {
        latitude = toLat
        longitude = toLon
    }

    val distanceInMeters = from.distanceTo(targetLocation)
    val distanceInKm = distanceInMeters / 1000.0
    return String.format("%.1f", distanceInKm)
}
