package com.myescape.presentation.ReusableComponents

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.Image
import androidx.compose.ui.draw.clip

@Composable
fun ThemeCard(
    themeItem: ThemeItem,
    modifier: Modifier = Modifier,
    onClick: () -> Unit = {}
) {
    Column(
        modifier = modifier
            .padding(horizontal = 8.dp)
            .width(120.dp)
            .clickable { onClick() },
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Box(
            modifier = Modifier
                .size(110.dp)
                .clip(RoundedCornerShape(12.dp))
                .background(themeItem.backgroundColor),
            contentAlignment = Alignment.Center
        ) {
            Image(
                painter = painterResource(id = themeItem.iconRes),
                contentDescription = themeItem.name,
                modifier = Modifier.size(76.dp)
            )
        }

        Spacer(modifier = Modifier.height(6.dp))

        Text(
            text = themeItem.name,
            style = MaterialTheme.typography.bodySmall,
            fontSize = 14.sp,
            color = Color(0xFF2D3E50), // matches the label color from screenshot
            maxLines = 1
        )
    }
}

data class ThemeItem(
    val name: String,
    val iconRes: Int,
    val backgroundColor: Color
)