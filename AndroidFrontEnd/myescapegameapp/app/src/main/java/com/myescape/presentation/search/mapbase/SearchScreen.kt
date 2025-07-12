package com.myescape.presentation.search.mapbase

import android.annotation.SuppressLint
import android.content.Context
import android.content.res.Resources
import android.graphics.Bitmap
import android.util.Log
import androidx.annotation.DrawableRes
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.unit.dp
import com.myescape.domain.models.EscapeRoomItem
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.navigation.NavController
import com.google.android.gms.maps.model.LatLng
import com.myescape.R
import com.myescape.presentation.company.RoomItem
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Tune
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import android.graphics.Canvas
import android.graphics.Paint
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.content.ContextCompat
import androidx.hilt.navigation.compose.hiltViewModel
import coil.compose.AsyncImage
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.GoogleMap
import com.google.android.gms.maps.MapView
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.model.BitmapDescriptor
import com.google.android.gms.maps.model.BitmapDescriptorFactory
import com.google.android.gms.maps.model.MapStyleOptions
import com.google.android.gms.maps.model.Marker
import com.google.android.gms.maps.model.MarkerOptions
import com.google.maps.android.clustering.Cluster
import com.google.maps.android.clustering.ClusterItem
import com.google.maps.android.clustering.ClusterManager
import com.google.maps.android.clustering.view.DefaultClusterRenderer
import com.myescape.core.navigation.Routes
import com.myescape.core.theme.AppColor
import com.myescape.core.util.GlobalLoader
import com.myescape.core.util.LocationManager
import com.myescape.presentation.search.filters.SearchQueryManager

@Composable
fun SearchScreen(navController: NavController, viewModel: SearchViewModel = hiltViewModel()) {
    var isMapView by remember { mutableStateOf(true) }
    var searchQuery by remember { mutableStateOf("") }
    val context = LocalContext.current

    val errorMessage by viewModel.error.collectAsState()
    val isLoadingRooms by viewModel.isLoadingRooms.collectAsState()
    val allRoomData by viewModel.allRooms.collectAsState()

    val filteredList = if (searchQuery.isBlank()) {
        allRoomData
    } else {
        allRoomData.filter {
            (it.name ?: "").contains(searchQuery, ignoreCase = true) ||
                    it.themeList.any { theme -> theme.contains(searchQuery, ignoreCase = true) }
        }
    }

    val filteredListMap = viewModel.removeDuplicateRooms(filteredList)

    val centerLatLng = LocationManager.lastLocation?.let {
        LatLng(it.latitude, it.longitude)
    } ?: LatLng(0.0, 0.0)

    val hasLoadedRooms = remember { mutableStateOf(false) }
    LaunchedEffect(isLoadingRooms) {
        if (!isLoadingRooms && !hasLoadedRooms.value) {
            hasLoadedRooms.value = true
        }
    }

    Box(modifier = Modifier.fillMaxSize()) {
        // 🗺️ Always show map as background
        RoomMapView(
            rooms = filteredListMap,
            center = centerLatLng,
            navController = navController,
            shouldAnimateZoom = hasLoadedRooms.value,
            modifier = Modifier.fillMaxSize()
        )

        if (!isMapView) {
            // 🧱 Full white overlay with list view
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .background(Color.White)
                    .systemBarsPadding()
                    .padding(horizontal = 16.dp)
                    .padding(top = 72.dp, bottom = 16.dp)
            ) {
                SearchHeader(
                    searchQuery = searchQuery,
                    onSearchQueryChange = { searchQuery = it },
                    onFilterClick = {
                        SearchQueryManager.initialLoad()
                        viewModel.updateCount()
                        navController.navigate(Routes.FilterScreen)
                    }
                )

                Spacer(modifier = Modifier.height(24.dp))

                Text(
                    text = "Search results",
                    style = MaterialTheme.typography.titleMedium.copy(fontWeight = FontWeight.Bold),
                    modifier = Modifier.padding(bottom = 8.dp)
                )

                LazyColumn(
                    modifier = Modifier.fillMaxSize(),
                    verticalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    items(filteredList) {
                        RoomItem(
                            item = it,
                            userLocation = LocationManager.lastLocation,
                            navController = navController
                        )
                    }
                }
            }
        } else {
            // 🔍 Floating header on top of map
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .align(Alignment.TopCenter)
                    .padding(top = 72.dp)
                    .padding(horizontal = 16.dp)
            ) {
                SearchHeader(
                    searchQuery = searchQuery,
                    onSearchQueryChange = { searchQuery = it },
                    onFilterClick = {
                        SearchQueryManager.initialLoad()
                        viewModel.updateCount()
                        navController.navigate(Routes.FilterScreen)
                    }
                )
            }
        }

        // ⬆️ Toggle switch over everything
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .statusBarsPadding()
                .padding(top = 12.dp)
                .align(Alignment.TopCenter),
            contentAlignment = Alignment.Center
        ) {
            ToggleSwitch(
                isMapView = isMapView,
                onToggle = { isMapView = it }
            )
        }

        // 🔄 Global loader (if needed)
        GlobalLoader(isVisible = isLoadingRooms)

        // ❌ Optional: handle empty state
        if (!isLoadingRooms && allRoomData.isEmpty()) {
            Box(
                modifier = Modifier
                    .fillMaxSize()
                    .background(Color.White)
                    .padding(top = 160.dp),
                contentAlignment = Alignment.TopCenter
            ) {
                Text(
                    text = "No escape rooms found nearby.",
                    style = MaterialTheme.typography.bodyLarge,
                    textAlign = TextAlign.Center
                )
            }
        }
    }
}

@Composable
fun RoomMapView(
    rooms: List<EscapeRoomItem>,
    center: LatLng,
    navController: NavController,
    modifier: Modifier = Modifier,
    shouldAnimateZoom: Boolean = false
) {
    val context = LocalContext.current
    val selectedRoom = remember { mutableStateOf<EscapeRoomItem?>(null) }

    val mapView = remember {
        MapView(context).apply {
            onCreate(null)
            onResume()
        }
    }

    var googleMapRef by remember { mutableStateOf<GoogleMap?>(null) }
    var clusterManager by remember { mutableStateOf<ClusterManager<ClusterItem>?>(null) }
    var isInitialZoomDone by rememberSaveable { mutableStateOf(false) }

    // 1. Initialize GoogleMap and ClusterManager ONCE
    LaunchedEffect(Unit) {
        mapView.getMapAsync { googleMap ->
            googleMapRef = googleMap

            MapsInitializer.initialize(context)
            googleMap.uiSettings.isZoomControlsEnabled = false
            googleMap.uiSettings.isMapToolbarEnabled = false
            googleMap.setInfoWindowAdapter(null)

            try {
                val success = googleMap.setMapStyle(
                    MapStyleOptions.loadRawResourceStyle(context, R.raw.map_style)
                )
                if (!success) Log.e("RoomMapView", "Map style parsing failed.")
            } catch (e: Resources.NotFoundException) {
                Log.e("RoomMapView", "Map style resource not found", e)
            }

            val manager = ClusterManager<ClusterItem>(context, googleMap).also {
                it.renderer = CustomRenderer(context, googleMap, it)

                it.setOnClusterItemClickListener { item ->
                    val match = rooms.find {
                        it.latitude == item.position.latitude && it.longitude == item.position.longitude
                    }
                    selectedRoom.value = match
                    true
                }

                googleMap.setOnCameraIdleListener(it)
                googleMap.setOnMarkerClickListener(it)
            }

            clusterManager = manager
        }
    }

    // 2. Animate zoom once after rooms loaded
    LaunchedEffect(shouldAnimateZoom, googleMapRef) {
        if (shouldAnimateZoom && !isInitialZoomDone && googleMapRef != null) {
            googleMapRef!!.moveCamera(CameraUpdateFactory.newLatLngZoom(center, 5f))
            googleMapRef!!.animateCamera(
                CameraUpdateFactory.newLatLngZoom(center, 12f),
                2000,
                null
            )
            isInitialZoomDone = true
        }
    }

    // 3. Re-cluster pins when rooms change
    LaunchedEffect(rooms, clusterManager) {
        clusterManager?.let { manager ->
            manager.clearItems()
            rooms.forEach { room ->
                val item = object : ClusterItem {
                    override fun getPosition(): LatLng = LatLng(room.latitude ?: 0.0, room.longitude ?: 0.0)
                    override fun getTitle(): String? = room.name
                    override fun getSnippet(): String? = room.companyName
                    override fun getZIndex(): Float? = null
                }
                manager.addItem(item)
            }
            manager.cluster()
        }
    }

    Box(modifier = modifier) {
        AndroidView(
            factory = { mapView },
            modifier = Modifier.fillMaxSize()
        )

        selectedRoom.value?.let { room ->
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .align(Alignment.BottomCenter)
                    .padding(bottom = 16.dp)
            ) {
                RoomItem(
                    item = room,
                    userLocation = LocationManager.lastLocation,
                    navController = navController
                )
            }
        }
    }
}


@Composable
fun ToggleSwitch(
    isMapView: Boolean,
    onToggle: (Boolean) -> Unit
) {
    val selectedColor = Color(0xFF7B0D04)
    val unselectedColor = Color.White
    val borderPadding = 2.dp

    Box(
        modifier = Modifier
            .height(44.dp)
            .width(220.dp)
            .clip(RoundedCornerShape(22.dp))
            .background(unselectedColor)
            .padding(borderPadding) // outer gap between button and container
    ) {
        Row(
            modifier = Modifier
                .fillMaxSize()
                .clip(RoundedCornerShape(20.dp))
                .background(Color(0xFFE0E0E0))
        ) {
            Box(
                modifier = Modifier
                    .weight(1f)
                    .fillMaxHeight()
                    .clip(RoundedCornerShape(18.dp))
                    .background(if (isMapView) selectedColor else Color.Transparent)
                    .clickable { onToggle(true) },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    text = "Map",
                    color = if (isMapView) Color.White else selectedColor,
                    style = MaterialTheme.typography.bodyMedium,
                    fontWeight = FontWeight.Medium
                )
            }

            Box(
                modifier = Modifier
                    .weight(1f)
                    .fillMaxHeight()
                    .clip(RoundedCornerShape(18.dp))
                    .background(if (!isMapView) selectedColor else Color.Transparent)
                    .clickable { onToggle(false) },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    text = "List",
                    color = if (!isMapView) Color.White else selectedColor,
                    style = MaterialTheme.typography.bodyMedium,
                    fontWeight = FontWeight.Medium
                )
            }
        }
    }


}

class CustomRenderer(
    context: Context,
    map: GoogleMap,
    clusterManager: ClusterManager<ClusterItem>
) : DefaultClusterRenderer<ClusterItem>(context, map, clusterManager) {

    private val markerIcon: BitmapDescriptor = bitmapFromVector(context, R.drawable.mappin)

    override fun onBeforeClusterItemRendered(item: ClusterItem, markerOptions: MarkerOptions) {
        markerOptions.icon(markerIcon)
    }

    override fun onBeforeClusterRendered(
        cluster: Cluster<ClusterItem>,
        markerOptions: MarkerOptions
    ) {
        markerOptions.icon(createClusterIcon(cluster.size))
    }

    // ✅ Fix: update cluster icon during zoom transitions
    override fun onClusterUpdated(cluster: Cluster<ClusterItem>, marker: Marker) {
        marker.setIcon(createClusterIcon(cluster.size))
    }

    private fun createClusterIcon(count: Int): BitmapDescriptor {
        val diameter = 100
        val bitmap = Bitmap.createBitmap(diameter, diameter, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)

        // Red circle
        val circlePaint = Paint().apply {
            color = AppColor.PrimaryRed.toArgb()
            isAntiAlias = true
        }
        canvas.drawCircle(diameter / 2f, diameter / 2f, diameter / 2f, circlePaint)

        // White count text
        val textPaint = Paint().apply {
            color = Color.White.toArgb()
            textSize = 36f
            textAlign = Paint.Align.CENTER
            isAntiAlias = true
        }
        canvas.drawText(count.toString(), diameter / 2f, diameter / 2f + 12f, textPaint)

        return BitmapDescriptorFactory.fromBitmap(bitmap)
    }

    private fun bitmapFromVector(context: Context, @DrawableRes vectorResId: Int): BitmapDescriptor {
        val drawable = ContextCompat.getDrawable(context, vectorResId)
            ?: throw IllegalArgumentException("Drawable not found")

        val width = drawable.intrinsicWidth
        val height = drawable.intrinsicHeight

        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        drawable.setBounds(0, 0, canvas.width, canvas.height)
        drawable.draw(canvas)

        return BitmapDescriptorFactory.fromBitmap(bitmap)
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SearchHeader(
    searchQuery: String,
    onSearchQueryChange: (String) -> Unit,
    onFilterClick: () -> Unit
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp)
            .padding(top = 10.dp) // space below the toggle
    ) {
        Text(
            text = "Research",
            style = MaterialTheme.typography.headlineSmall.copy(
                fontWeight = FontWeight.Black
            ),
            modifier = Modifier.padding(bottom = 12.dp)
        )

        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.fillMaxWidth()
        ) {
            TextField(
                value = searchQuery,
                onValueChange = onSearchQueryChange,
                leadingIcon = {
                    Icon(Icons.Default.Search, contentDescription = null, tint = Color.Gray)
                },
                placeholder = {
                    Text("Par lieu, par thématique", color = Color.Gray)
                },
                modifier = Modifier
                    .weight(1f)
                    .height(48.dp),
                shape = RoundedCornerShape(12.dp),
                colors = TextFieldDefaults.textFieldColors(
                    containerColor = Color(0xFFF1F1F1),
                    unfocusedIndicatorColor = Color.Transparent,
                    focusedIndicatorColor = Color.Transparent
                ),
                singleLine = true
            )

            Spacer(modifier = Modifier.width(12.dp))

            IconButton(onClick = onFilterClick) {
                Icon(
                    imageVector = Icons.Default.Tune,
                    contentDescription = "Preferences",
                    tint = Color(0xFF7B0D04),
                    modifier = Modifier.size(24.dp)
                )
            }
        }
    }
}
