package com.myescape.presentation.search.mapbase

import android.content.res.Resources
import android.util.Log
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.viewinterop.AndroidView
import androidx.hilt.navigation.compose.hiltViewModel
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.MapView
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.model.MapStyleOptions
import com.google.maps.android.clustering.ClusterItem
import com.google.maps.android.clustering.ClusterManager
import com.myescape.core.util.GlobalLoader
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SearchScreen(navController: NavController, viewModel: SearchViewModel = hiltViewModel()) {
    var isMapView by remember { mutableStateOf(true) }
    var searchQuery by remember { mutableStateOf("") }
    val context = LocalContext.current

    val errorMessage by viewModel.error.collectAsState()
    val isLoadingRooms by viewModel.isLoadingRooms.collectAsState()
    val roomData by viewModel.allRooms.collectAsState()

    // Filter list based on query
    val filteredList = if (searchQuery.isBlank()) {
        roomData
    } else {
        roomData.filter {
            (it.name ?: "").contains(searchQuery, ignoreCase = true) ||
                    it.themeList.any { theme -> theme.contains(searchQuery, ignoreCase = true) }
        }
    }

    // Fetch location on first launch
    LaunchedEffect(Unit) {
        viewModel.getAllRooms()
    }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(Color.White)
    ) {
        // 🗺️ Main content
        when {
            isLoadingRooms -> {
                // No UI content, just show loader
            }

            roomData.isEmpty() -> {
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(horizontal = 24.dp)
                        .padding(top = 96.dp),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.Top
                ) {
                    Text(
                        text = "No escape rooms found nearby.",
                        style = MaterialTheme.typography.bodyLarge,
                        textAlign = TextAlign.Center
                    )
                }
            }

            else -> {
                if (isMapView) {
                    val centerLatLng = LatLng(
                        roomData.first().latitude ?: 0.0,
                        roomData.first().longitude ?: 0.0
                    )
                    RoomMapView(
                        rooms = roomData,
                        center = centerLatLng,
                        modifier = Modifier.fillMaxSize()
                    )
                } else {
                    Column(
                        modifier = Modifier
                            .fillMaxSize()
                            .padding(horizontal = 16.dp)
                            .padding(top = 72.dp, bottom = 16.dp)
                            .systemBarsPadding()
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
                                onValueChange = { searchQuery = it },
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

                            IconButton(onClick = { /* Preferences */ }) {
                                Icon(
                                    imageVector = Icons.Default.Tune,
                                    contentDescription = "Preferences",
                                    tint = Color(0xFF7B0D04),
                                    modifier = Modifier.size(24.dp)
                                )
                            }
                        }

                        Spacer(modifier = Modifier.height(24.dp))

                        Text(
                            text = "Search results",
                            style = MaterialTheme.typography.titleMedium.copy(
                                fontWeight = FontWeight.Bold
                            ),
                            modifier = Modifier.padding(bottom = 8.dp)
                        )

                        LazyColumn(
                            modifier = Modifier.fillMaxSize(),
                            verticalArrangement = Arrangement.spacedBy(6.dp)
                        ) {
                            items(filteredList) {
                                RoomItem(
                                    title = it.name ?: "",
                                    genre = it.themeList.joinToString(" | "),
                                    difficulty = it.difficulty ?: "",
                                    distance = "3.2 km"
                                )
                            }
                        }
                    }
                }
            }
        }

        // 🔄 Loader (shown over any content if loading)
        GlobalLoader(isVisible = isLoadingRooms)

        // ⬆️ Top toggle button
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
    }
}



@Composable
fun RoomMapView(
    rooms: List<EscapeRoomItem>,
    center: LatLng,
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

                googleMap.uiSettings.isZoomControlsEnabled = false
                googleMap.uiSettings.isMapToolbarEnabled = false

                // Optional: apply custom map style
                try {
                    val success = googleMap.setMapStyle(
                        MapStyleOptions.loadRawResourceStyle(ctx, R.raw.map_style)
                    )
                    if (!success) {
                        Log.e("RoomMapView", "Map style parsing failed.")
                    }
                } catch (e: Resources.NotFoundException) {
                    Log.e("RoomMapView", "Map style resource not found", e)
                }

                // Setup ClusterManager
                val clusterManager = ClusterManager<ClusterItem>(ctx, googleMap)

                // Add markers as anonymous ClusterItem objects
                rooms.forEach { room ->
                    val item = object : ClusterItem {
                        override fun getPosition(): LatLng = LatLng(room.latitude ?: 0.0, room.longitude ?: 0.0)
                        override fun getTitle(): String? = room.name  // ✅ Nullable return type
                        override fun getSnippet(): String? = room.companyName  // ✅ Nullable return type
                        override fun getZIndex(): Float? = null // Required to compile
                    }
                    clusterManager.addItem(item)
                }

                // Optional: handle cluster item clicks
                clusterManager.setOnClusterItemClickListener { item ->
                    Log.d("Map", "Clicked: ${item.title}")
                    false // return true if you handle it
                }

                googleMap.setOnCameraIdleListener(clusterManager)
                googleMap.setOnMarkerClickListener(clusterManager)

                clusterManager.cluster()

                // Move camera to center
                googleMap.moveCamera(
                    CameraUpdateFactory.newLatLngZoom(center, 13f)
                )
            }

            mapView
        },
        update = { it.onResume() }
    )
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

