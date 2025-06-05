package com.myescape.presentation.statistics

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

@Composable
fun StatsScreen() {
    var selectedTab by remember { mutableStateOf("STATS") }

    Scaffold(
        containerColor = Color.Transparent,
        bottomBar = {
            Spacer(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(1.dp) // You can increase this if needed
                    .navigationBarsPadding()
                    .background(Color.Transparent)
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
        ) {
            // Top Summary Header
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(Color(0xFF7C0A02))
                    .padding(16.dp)
            ) {
                Column {
                    Row(
                        Modifier.fillMaxWidth(),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        TabButton(text = "STATS", selected = selectedTab == "STATS") { selectedTab = it }
                        Spacer(modifier = Modifier.width(16.dp))
                        TabButton(text = "HISTORY", selected = selectedTab == "HISTORY") { selectedTab = it }
                        Spacer(modifier = Modifier.width(16.dp))
                        TabButton(text = "ACHIEVEMENT", selected = selectedTab == "ACHIEVEMENT") { selectedTab = it }
                    }

                    Spacer(modifier = Modifier.height(16.dp))

                    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                        Column(modifier = Modifier.weight(1f)) {
                            StatRow("Games Played", "0")
                            Spacer(modifier = Modifier.height(4.dp))
                            StatRow("Best Time", "0")
                            Spacer(modifier = Modifier.height(4.dp))
                            StatRow("Last Game", "07/09/2024")
                        }
                        Box(
                            modifier = Modifier.size(100.dp),
                            contentAlignment = Alignment.Center
                        ) {
                            Canvas(modifier = Modifier.size(100.dp)) {
                                drawArc(
                                    color = Color.LightGray,
                                    startAngle = 0f,
                                    sweepAngle = 270f,
                                    useCenter = false,
                                    style = Stroke(width = 15f, cap = StrokeCap.Round)
                                )
                            }
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                Text("0%", color = Color.White, fontSize = 18.sp, fontWeight = FontWeight.Bold)
                                Text("Success", color = Color.White, fontSize = 12.sp)
                            }
                        }
                    }
                }
            }

            // Content
            when (selectedTab) {
                "STATS" -> StatsTabContent()
                else -> Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                    Text("Coming Soon", fontSize = 18.sp)
                }
            }
        }
    }
}

@Composable
fun TabButton(text: String, selected: Boolean, onClick: (String) -> Unit) {
    Text(
        text,
        fontWeight = FontWeight.Bold,
        fontSize = 16.sp,
        color = Color.White,
        modifier = Modifier
            .clip(RoundedCornerShape(16.dp))
            .background(if (selected) Color.White else Color.Transparent)
            .clickable { onClick(text) }
            .padding(horizontal = 16.dp, vertical = 6.dp),
        textAlign = TextAlign.Center
    )
}

@Composable
fun StatRow(label: String, value: String) {
    Row(verticalAlignment = Alignment.CenterVertically) {
        Box(
            modifier = Modifier
                .size(16.dp)
                .clip(CircleShape)
                .background(Color(0xFFFFC0CB))
        )
        Spacer(modifier = Modifier.width(8.dp))
        Column {
            Text(label, color = Color.White, fontWeight = FontWeight.Bold)
            Text(value, color = Color.White)
        }
    }
}

@Composable
fun StatsTabContent() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(Color(0xFFF4F4F4))
            .padding(12.dp)
    ) {
        SectionTitle("Game")
        StatGrid(
            listOf(
                Triple("60min", "Time Played", Color(0xFFFFC107)),
                Triple("Logique", "Favorite Theme", Color(0xFF9FA8DA)),
                Triple("0", "Win Streak", Color(0xFF81C784)),
                Triple("0", "Current Streak", Color(0xFFFFB74D)),
                Triple("3", "Teammates", Color(0xFF4FC3F7)),
                Triple("Hard", "Preferred Difficulty", Color(0xFF7986CB))
            )
        )
        Spacer(modifier = Modifier.height(12.dp))
        SectionTitle("Discoveries")
        StatGrid(
            listOf(
                Triple("1", "Visited Locations", Color(0xFFCE93D8)),
                Triple("17%", "Escape Games Played", Color(0xFFEF5350)),
                Triple("1", "", Color(0xFF90CAF9)),
                Triple("0", "", Color(0xFF64B5F6))
            )
        )
    }
}

@Composable
fun SectionTitle(title: String) {
    Text(
        title,
        fontSize = 18.sp,
        fontWeight = FontWeight.Bold,
        color = Color.Black,
        modifier = Modifier.padding(vertical = 8.dp)
    )
}

@Composable
fun StatGrid(stats: List<Triple<String, String, Color>>) {
    LazyVerticalGrid(
        columns = GridCells.Fixed(2),
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 12.dp),
        contentPadding = PaddingValues(bottom = 60.dp)
    ) {
        items(stats.size) { index ->
            val stat = stats[index]
            StatCard(value = stat.first, label = stat.second, iconColor = stat.third)
        }
    }
}

@Composable
fun StatCard(value: String, label: String, iconColor: Color) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .height(100.dp)
            .background(Color.White, shape = RoundedCornerShape(20.dp))
            .padding(12.dp),
        verticalArrangement = Arrangement.Center
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Box(
                modifier = Modifier
                    .size(28.dp)
                    .clip(CircleShape)
                    .background(iconColor)
            )
            Spacer(modifier = Modifier.width(8.dp))
            Text(value, fontWeight = FontWeight.Bold, fontSize = 20.sp)
        }
        if (label.isNotEmpty()) {
            Spacer(modifier = Modifier.height(4.dp))
            Text(label, fontSize = 14.sp, color = Color.Gray)
        }
    }
}