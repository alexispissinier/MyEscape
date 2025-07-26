package com.myescape.presentation.search.mapbase

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.AnimationVector1D
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.Orientation
import androidx.compose.foundation.gestures.draggable
import androidx.compose.foundation.gestures.rememberDraggableState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import com.myescape.core.util.LocationManager
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.company.RoomItem
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import okhttp3.Dispatcher
import kotlin.math.roundToInt
import androidx.compose.foundation.lazy.items
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalDensity

@Composable
fun RoomSelectionDetail(
    selectedRoom: EscapeRoomItem,
    navController: NavController,
    sheetOffsetY: Animatable<Float, AnimationVector1D>,
    roomGroupedByCompany: Map<String, List<EscapeRoomItem>>,
    onClose: () -> Unit,
    modifier: Modifier = Modifier
) {
    val coroutineScope = rememberCoroutineScope()
    val density = LocalDensity.current
    val screenHeightPx = LocalConfiguration.current.screenHeightDp.dp
    val maxHeight = with(density) { (screenHeightPx * 0.5f).toPx() }

    val companyNames = roomGroupedByCompany.keys.toList()
    var selectedCompany by remember(companyNames) {
        mutableStateOf(companyNames.firstOrNull().orEmpty())
    }

    val roomsForCompany = roomGroupedByCompany[selectedCompany].orEmpty()

    Box(
        modifier = modifier
            .offset { IntOffset(0, sheetOffsetY.value.roundToInt()) }
            .fillMaxWidth()
            .heightIn(max = with(density) { maxHeight.toDp() })
            .background(Color.White, RoundedCornerShape(topStart = 24.dp, topEnd = 24.dp))
            .draggable(
                orientation = Orientation.Vertical,
                state = rememberDraggableState { delta ->
                    coroutineScope.launch {
                        sheetOffsetY.snapTo((sheetOffsetY.value + delta).coerceIn(0f, 1000f))
                    }
                },
                onDragStopped = {
                    coroutineScope.launch {
                        if (sheetOffsetY.value > 200f) {
                            sheetOffsetY.animateTo(1000f)
                            onClose()
                        } else {
                            sheetOffsetY.animateTo(0f)
                        }
                    }
                }
            )
            .padding(horizontal = 16.dp, vertical = 12.dp)
            .padding(bottom = 54.dp) // 👈 safe space for bottom tab bar
    ) {
        Column(modifier = Modifier.fillMaxSize()) {

            // ⬇️ Drag handle
            Box(
                modifier = Modifier
                    .align(Alignment.CenterHorizontally)
                    .padding(top = 5.dp, bottom = 12.dp)
                    .width(40.dp)
                    .height(4.dp)
                    .clip(RoundedCornerShape(2.dp))
                    .background(Color.LightGray)
            )

            // 🏢 Company selector
            LazyRow(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(bottom = 12.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                items(companyNames) { company ->
                    val isSelected = company == selectedCompany
                    Text(
                        text = company,
                        color = if (isSelected) Color.Red else Color.Gray,
                        style = MaterialTheme.typography.bodyLarge,
                        modifier = Modifier
                            .clickable { selectedCompany = company }
                            .background(
                                if (isSelected) Color(0xFFFFEBEE) else Color(0xFFF5F5F5),
                                RoundedCornerShape(12.dp)
                            )
                            .padding(horizontal = 12.dp, vertical = 6.dp)
                    )
                }
            }

            // 🏷️ Room list
            LazyColumn(
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                items(roomsForCompany) { room ->
                    RoomItem(
                        item = room,
                        userLocation = LocationManager.lastLocation,
                        navController = navController
                    )
                }
            }
        }
    }
}

