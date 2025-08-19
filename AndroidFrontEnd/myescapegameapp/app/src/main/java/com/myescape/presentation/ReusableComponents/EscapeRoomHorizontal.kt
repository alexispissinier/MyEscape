package com.myescape.presentation.ReusableComponents

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import coil.compose.rememberAsyncImagePainter
import com.myescape.core.util.LocationManager
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.company.getDistanceInKm

object EscapeRoomHorizontal {

    @Composable
    fun RoomCard(
        roomItem: EscapeRoomItem,
        modifier: Modifier = Modifier,
        onClick: () -> Unit = {}
    ) {
        Box(
            modifier = modifier
                .clip(RoundedCornerShape(16.dp))
                .width(180.dp)
                .height(140.dp)
                .clickable { onClick() }
        ) {
            Image(
                painter = rememberAsyncImagePainter(roomItem.imageUrl),
                contentDescription = null,
                contentScale = ContentScale.Crop,
                modifier = Modifier.fillMaxSize()
            )

            // Dark overlay
            Box(
                modifier = Modifier
                    .fillMaxSize()
                    .background(Color.Black.copy(alpha = 0.4f))
            )

            // Genre tag
            Box(
                modifier = Modifier
                    .align(Alignment.TopEnd)
                    .padding(8.dp)
                    .background(Color.White.copy(alpha = 0.9f), RoundedCornerShape(8.dp))
                    .padding(horizontal = 8.dp, vertical = 4.dp)
            ) {
                Text(
                    text = roomItem.themeList.joinToString(separator = "|"),
                    style = MaterialTheme.typography.labelSmall,
                    color = Color.DarkGray,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }

            // Title and Bottom Details
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(12.dp),
                verticalArrangement = Arrangement.Bottom
            ) {
                Spacer(modifier = Modifier.height(8.dp))

                Text(
                    text = roomItem.name ?: "",
                    style = MaterialTheme.typography.bodyLarge.copy(fontWeight = FontWeight.Bold),
                    color = Color.White,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    Text(
                        text = roomItem.companyName ?: "",
                        style = MaterialTheme.typography.bodySmall,
                        color = Color.White.copy(alpha = 0.9f),
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )

                    val distanceKm = remember(roomItem.latitude, roomItem.longitude, LocationManager.lastLocation) {
                        getDistanceInKm(
                            LocationManager.lastLocation,
                            roomItem.latitude,
                            roomItem.longitude
                        )
                    }

                    val displayDistance = distanceKm?.toDoubleOrNull()?.let {
                        if (it < 1.0) "${(it * 1000).toInt()} m" else String.format("%.1f km", it)
                    } ?: "–"

                    Text(
                        text = displayDistance,
                        style = MaterialTheme.typography.bodySmall.copy(fontWeight = FontWeight.Medium),
                        color = Color.White.copy(alpha = 0.9f),
                        textAlign = TextAlign.End
                    )
                }
            }
        }
    }
}
