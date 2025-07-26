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
import androidx.compose.animation.Animatable
import androidx.compose.animation.core.tween
import androidx.compose.foundation.gestures.Orientation
import androidx.compose.foundation.gestures.draggable
import androidx.compose.foundation.gestures.rememberDraggableState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material.icons.filled.Close
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.content.ContextCompat
import androidx.hilt.navigation.compose.hiltViewModel
import coil.compose.AsyncImage
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.GoogleMap
import com.google.android.gms.maps.MapView
import com.google.android.gms.maps.MapsInitializer
import com.google.android.gms.maps.OnMapReadyCallback
import com.google.android.gms.maps.model.BitmapDescriptor
import com.google.android.gms.maps.model.BitmapDescriptorFactory
import com.google.android.gms.maps.model.CameraPosition
import com.google.android.gms.maps.model.MapStyleOptions
import com.google.android.gms.maps.model.Marker
import com.google.android.gms.maps.model.MarkerOptions
import com.google.maps.android.clustering.Cluster
import com.google.maps.android.clustering.ClusterItem
import com.google.maps.android.clustering.ClusterManager
import com.google.maps.android.clustering.view.DefaultClusterRenderer
import com.myescape.core.navigation.Route
import com.myescape.core.theme.AppColor
import com.myescape.core.util.GlobalLoader
import com.myescape.core.util.LocationManager
import com.myescape.presentation.search.filters.SearchQueryManager
import kotlinx.coroutines.launch
import kotlin.math.roundToInt


@Composable
fun SearchScreen(navController: NavController, viewModel: SearchViewModel = hiltViewModel()) {
    var isMapView by remember { mutableStateOf(true) }
    var searchQuery by remember { mutableStateOf("") }
    val hasZoomedOnce = rememberSaveable { mutableStateOf(false) }
    val savedCameraPosition = rememberSaveable {
        mutableStateOf<CameraPosition?>(null)
    }

    val isLoadingRooms by viewModel.isLoadingRooms.collectAsState()
    val allRoomData by viewModel.allRooms.collectAsState()

    val selectedRoom = remember { mutableStateOf<EscapeRoomItem?>(null) }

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

    val hasLoadedRooms = remember(filteredListMap) { mutableStateOf(filteredListMap.isNotEmpty()) }

    // 👇 Slide sheet animation state (global)
    val coroutineScope = rememberCoroutineScope()
    val sheetOffsetY = remember { androidx.compose.animation.core.Animatable(1000f) }

    // 👇 Compute rooms at same location when selectedRoom changes
    val sameLocationGroupedRooms = remember(selectedRoom.value, allRoomData) {
        selectedRoom.value?.let { selected ->
            val lat = selected.latitude
            val lng = selected.longitude
            allRoomData
                .filter { it.latitude == lat && it.longitude == lng }
                .groupBy { it.companyName.orEmpty() }
        } ?: emptyMap()
    }

    Box(modifier = Modifier.fillMaxSize()) {
        // 🗺️ Map in background
        RoomMapView(
            rooms = filteredListMap,
            center = centerLatLng,
            navController = navController,
            shouldAnimateZoom = !hasZoomedOnce.value,
            selectedRoom = selectedRoom,
            savedCameraPosition = savedCameraPosition.value,
            onCameraIdle = { camera ->
                savedCameraPosition.value = camera
            },
            onRoomSelected = {
                Log.d("Room detail", "SearchScreen: $it")
                selectedRoom.value = it
                coroutineScope.launch { sheetOffsetY.animateTo(0f) }
            },
            onZoomCompleted = {
                hasZoomedOnce.value = true // ✅ persist after first zoom
            },
            modifier = Modifier.fillMaxSize()
        )

        // 🧱 White list view if not map
        if (!isMapView) {
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .background(Color.White)
                    .systemBarsPadding()
                    .padding(16.dp)
                    .padding(top = 52.dp, bottom = 16.dp)
            ) {
                SearchHeader(
                    searchQuery = searchQuery,
                    onSearchQueryChange = { searchQuery = it },
                    onFilterClick = {
                        SearchQueryManager.initialLoad()
                        viewModel.updateCount()
                        navController.navigate(Route.Filter.route)
                    }
                )

                Spacer(modifier = Modifier.height(24.dp))

                Text(
                    text = stringResource(id = R.string.search_results),
                    style = MaterialTheme.typography.titleMedium.copy(fontWeight = FontWeight.Bold),
                    modifier = Modifier.padding(bottom = 8.dp)
                )

                Spacer(modifier = Modifier.height(10.dp))

                LazyColumn(
                    modifier = Modifier.fillMaxSize(),
                    verticalArrangement = Arrangement.spacedBy(12.dp)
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
            // 🔍 Floating search on map
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .align(Alignment.TopCenter)
                    .padding(WindowInsets.statusBars.asPaddingValues())
                    .padding(top = 52.dp, start = 16.dp, end = 16.dp)
            ) {
                SearchHeader(
                    searchQuery = searchQuery,
                    onSearchQueryChange = { searchQuery = it },
                    onFilterClick = {
                        SearchQueryManager.initialLoad()
                        viewModel.updateCount()
                        navController.navigate(Route.Filter.route)
                    }
                )
            }
        }

        // ⬆️ Toggle switch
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

        // ❌ Empty state
//        if (!isLoadingRooms && allRoomData.isEmpty()) {
//            Box(
//                modifier = Modifier
//                    .fillMaxSize()
//                    .background(Color.White)
//                    .padding(top = 160.dp),
//                contentAlignment = Alignment.TopCenter
//            ) {
//                Text(
//                    text = stringResource(id = R.string.no_rooms_found) ,
//                    style = MaterialTheme.typography.bodyLarge,
//                    textAlign = TextAlign.Center
//                )
//            }
//        }
        if (isMapView) {
            // 🔽 Room detail bottom sheet
            selectedRoom.value?.let { room ->
                RoomSelectionDetail(
                    selectedRoom = room,
                    navController = navController,
                    sheetOffsetY = sheetOffsetY,
                    roomGroupedByCompany = sameLocationGroupedRooms,
                    onClose = {
                        selectedRoom.value = null
                    },
                    modifier = Modifier
                        .align(Alignment.BottomCenter)
                )
            }
        }
        GlobalLoader(isVisible = isLoadingRooms)
    }
}


@Composable
fun RoomMapView(
    rooms: List<EscapeRoomItem>,
    center: LatLng,
    navController: NavController,
    modifier: Modifier = Modifier,
    shouldAnimateZoom: Boolean = false,
    savedCameraPosition: CameraPosition? = null,
    onCameraIdle: (CameraPosition) -> Unit = {},
    selectedRoom: MutableState<EscapeRoomItem?>,
    onRoomSelected: (EscapeRoomItem) -> Unit,
    onZoomCompleted: () -> Unit
) {
    val context = LocalContext.current
    val mapView = remember {
        MapView(context).apply {
            onCreate(null)
            onResume()
        }
    }

    var googleMapRef by remember { mutableStateOf<GoogleMap?>(null) }
    var clusterManager by remember { mutableStateOf<ClusterManager<ClusterItem>?>(null) }
    var isInitialZoomDone by rememberSaveable { mutableStateOf(false) }
    val isMapReady = remember { mutableStateOf(false) }
    val currentRoomsState = rememberUpdatedState(rooms)


    // ✅ 1. Initialize map and clusterManager safely
    DisposableEffect (mapView) {
        val mapReadyCallback = OnMapReadyCallback { googleMap ->
            googleMapRef = googleMap
            isMapReady.value = true

            try {
                MapsInitializer.initialize(context)
                googleMap.uiSettings.isZoomControlsEnabled = false
                googleMap.uiSettings.isMapToolbarEnabled = false
                googleMap.setMapStyle(
                    MapStyleOptions.loadRawResourceStyle(context, R.raw.map_style)
                )
            } catch (e: Resources.NotFoundException) {
                Log.e("RoomMapView", "Map style not found", e)
            }

            // ✅ Delay attaching ClusterManager until mapView is properly attached
            mapView.post {
                val manager = ClusterManager<ClusterItem>(context, googleMap).apply {
                    renderer = CustomRenderer(context, googleMap, this)

                    setOnClusterItemClickListener { item ->
                        val match = currentRoomsState.value.find {
                            it.latitude == item.position.latitude &&
                                    it.longitude == item.position.longitude
                        }
                        match?.let {
                            Log.d("RoomMapView", "Pin tapped: $it")
                            onRoomSelected(it)
                        } ?: Log.w("RoomMapView", "❌ No match found for pin at ${item.position}")
                        true
                    }

                    googleMap.setOnCameraIdleListener(this)
                    googleMap.setOnMarkerClickListener(this)
                }

                clusterManager = manager

                // ✅ Set listener AFTER clusterManager is ready
                googleMap.setOnMarkerClickListener(manager)
                googleMap.setOnCameraIdleListener {
                    clusterManager?.onCameraIdle()
                    googleMap.cameraPosition?.let { onCameraIdle(it) }
                }
            }
        }

        mapView.getMapAsync(mapReadyCallback)

        onDispose {
            // Cleanup if needed in future
        }
    }

    // ✅ 2. Animate camera zoom once after map is ready
    LaunchedEffect(isMapReady.value) {
        if (isMapReady.value) {
            googleMapRef?.let { map ->
                if (shouldAnimateZoom) {
                    map.moveCamera(CameraUpdateFactory.newLatLngZoom(center, 5f))
                    map.animateCamera(
                        CameraUpdateFactory.newLatLngZoom(center, 12f),
                        2000,
                        object : GoogleMap.CancelableCallback {
                            override fun onFinish() = onZoomCompleted()
                            override fun onCancel() {}
                        }
                    )
                } else if (savedCameraPosition != null) {
                    map.moveCamera(CameraUpdateFactory.newCameraPosition(savedCameraPosition))
                }
            }
        }
    }


    // ✅ 3. Add markers when map is ready and rooms loaded
    LaunchedEffect(isMapReady.value, rooms, clusterManager) {
        if (isMapReady.value && clusterManager != null && rooms.isNotEmpty()) {
            clusterManager?.let { manager ->
                manager.clearItems()
                rooms.forEach { room ->
                    val item = object : ClusterItem {
                        override fun getPosition(): LatLng =
                            LatLng(room.latitude ?: 0.0, room.longitude ?: 0.0)

                        override fun getTitle(): String? = room.name
                        override fun getSnippet(): String? = room.companyName
                        override fun getZIndex(): Float? = null
                    }
                    manager.addItem(item)
                }
                manager.cluster()
            }
        }
    }

    // ✅ 4. Render map
    AndroidView(
        factory = { mapView },
        modifier = modifier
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
                    text = stringResource(id = R.string.map_segment) ,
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
                    text = stringResource(id = R.string.list_segment) ,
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
            .padding(top = 10.dp)
    ) {
        Text(
            text = stringResource(id = R.string.search_title),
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
                    Text(
                        text = stringResource(id = R.string.search_placeholder),
                        style = MaterialTheme.typography.bodyLarge, // ✅ proper baseline
                        color = Color.Gray
                    )
                },
                textStyle = MaterialTheme.typography.bodyLarge.copy( // ✅ consistent text style
                    lineHeight = 20.sp // optional: increases spacing
                ),
                modifier = Modifier
                    .weight(1f)
                    .heightIn(min = 56.dp) // ✅ standard height
                    .shadow(4.dp, shape = RoundedCornerShape(12.dp), clip = true),
                shape = RoundedCornerShape(12.dp),
                colors = TextFieldDefaults.textFieldColors(
                    containerColor = Color(0xFFF1F1F1),
                    unfocusedIndicatorColor = Color.Transparent,
                    focusedIndicatorColor = Color.Transparent
                ),
                singleLine = true
            )




            Spacer(modifier = Modifier.width(12.dp))

            Surface(
                modifier = Modifier.size(48.dp),
                shape = CircleShape,
                color = Color.White,
                shadowElevation = 6.dp, // 👈 This applies the shadow
            ) {
                IconButton(onClick = onFilterClick, modifier = Modifier.fillMaxSize()) {
                    Icon(
                        imageVector = Icons.Default.Tune,
                        contentDescription = stringResource(id = R.string.search_filter_icon_desc),
                        tint = Color(0xFF7B0D04),
                        modifier = Modifier.size(24.dp)
                    )
                }
            }

        }
    }
}


