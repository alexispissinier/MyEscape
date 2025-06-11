package com.myescape.presentation.statistics

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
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
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.painter.Painter
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.capitalize
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.util.capitalizeFirstChar

@Composable
fun StatsScreen(
    viewModel: StatsViewModel = androidx.hilt.navigation.compose.hiltViewModel()
) {
    // State to manage the selected tab
    var selectedTab by remember { mutableStateOf("STATS") }
    val gameStats by viewModel.gameStats.collectAsState()
    val roomUserItems by viewModel.roomUserItems.collectAsState()
    val isLoading by viewModel.isLoading.collectAsState()
    val error by viewModel.error.collectAsState()

    // Fetch statistics and played history when the screen is launched
    LaunchedEffect(Unit) {
        viewModel.getStatistics(userId = "yourUserId")
        viewModel.getPlayedHistory(userId = "yourUserId")
    }
    Scaffold(
        containerColor = AppColor.PrimaryRed,
        bottomBar = {
            Spacer(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(1.dp)
                    .navigationBarsPadding()
                    .background(Color.Transparent)
            )
        }
    ) { innerPadding ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding),
            contentPadding = PaddingValues(bottom = 60.dp)
        ) {
            // Top Summary Header
            item {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(AppColor.PrimaryRed)
                        .padding(16.dp)
                ) {
                    Column {
                        Row(
                            Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceAround
                        ) {
                            TabButton(
                                text = stringResource(id = R.string.stats).uppercase(),
                                selected = selectedTab == stringResource(id = R.string.stats).uppercase()
                            ) { selectedTab = it }

                            Spacer(modifier = Modifier.width(16.dp))

                            TabButton(
                                text = stringResource(id = R.string.history).uppercase(),
                                selected = selectedTab == stringResource(id = R.string.history).uppercase()
                            ) { selectedTab = it }

                            Spacer(modifier = Modifier.width(16.dp))

                            TabButton(
                                text = "ACHIEVEMENT",
                                selected = selectedTab == "ACHIEVEMENT"
                            ) { selectedTab = it }
                        }

                        Spacer(modifier = Modifier.height(16.dp))

                        Row(
                            Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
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
                                    Text(
                                        "0%",
                                        color = Color.White,
                                        fontSize = 18.sp,
                                        fontWeight = FontWeight.Bold
                                    )
                                    Text("Success", color = Color.White, fontSize = 12.sp)
                                }
                            }
                        }
                    }
                }
            }

            // Tab-specific content
            item {
                when (selectedTab) {
                    "STATS" -> StatsTabContent()
                    else -> Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(16.dp),
                        contentAlignment = Alignment.Center
                    ) {
                        Text("Coming Soon", fontSize = 18.sp, color = Color.White)
                    }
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
        color = if (selected) AppColor.homeTitle else Color.White,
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
        SectionTitle(stringResource(id = R.string.game).capitalizeFirstChar())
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
        Spacer(modifier = Modifier.height(16.dp))
        // Row 1: Two charts - Line Chart
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 12.dp),
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            ChartColumn(title = "Game Progress", isSquareChart = false) {
                CurvedLineChartWithLegend(
                    modifier = Modifier.fillMaxSize(),
                    data1 = listOf(5f, 15f, 10f, 20f, 25f, 10f),
                    data2 = listOf(10f, 20f, 15f, 10f, 30f, 5f),
                    label1 = "Test",
                    label2 = "Test1",
                    color1 = Color.Blue,
                    color2 = Color.Red
                )
            }

        }
        // Row 2: Donut Chart
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 12.dp, vertical = 16.dp),
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            ChartColumn(
                title = "Completion Rate",
                isSquareChart = true,
                content = {
                    DonutChartPlaceholder(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(180.dp)
                    )
                }
            )
        }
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
    val rows = stats.chunked(2)
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 12.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        rows.forEach { rowItems ->
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(20.dp)
            ) {
                rowItems.forEach { stat ->
                    StatCard(
                        value = stat.first,
                        label = stat.second,
                        iconColor = stat.third,
                        modifier = Modifier.weight(1f)
                    )
                }
                // Fill remaining space if only one item in row
                if (rowItems.size < 2) {
                    Spacer(modifier = Modifier.weight(1f))
                }
            }
        }
    }
}

@Composable
fun StatCard(
    value: String,
    label: String,
    iconColor: Color,
    painter: Painter? = null,
    modifier: Modifier = Modifier
) {
    Box(
        modifier = modifier
            .heightIn(min = 80.dp)
            .background(Color.White, shape = RoundedCornerShape(20.dp))
            .padding(start = 20.dp, top = 16.dp, bottom = 16.dp, end = 12.dp)
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.fillMaxSize()
        ) {
            Box(
                modifier = Modifier
                    .size(35.dp)
                    .background(iconColor, shape = CircleShape),
                contentAlignment = Alignment.Center
            ) {
                painter?.let {
                    Icon(
                        painter = it,
                        contentDescription = null,
                        tint = Color.White,
                        modifier = Modifier.size(20.dp)
                    )
                }
            }

            Spacer(modifier = Modifier.width(24.dp))

            Column(
                verticalArrangement = Arrangement.Center,
                modifier = Modifier
                    .fillMaxHeight()
                    .weight(1f) // Ensures content scales within available width
            ) {
                Text(
                    text = value,
                    fontWeight = FontWeight.Bold,
                    fontSize = 20.sp,
                    maxLines = 1,
                    softWrap = false,
                    overflow = TextOverflow.Ellipsis
                )
                if (label.isNotEmpty()) {
                    Text(
                        text = label,
                        fontSize = 14.sp,
                        maxLines = 2,
                        softWrap = true,
                        overflow = TextOverflow.Ellipsis,
                        color = Color.Gray
                    )
                }
            }
        }
    }

}

@Composable
fun ChartColumn(
    title: String,
    chartHeight: Dp = 180.dp,
    isSquareChart: Boolean = false,
    content: @Composable BoxScope.() -> Unit
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .background(Color.White, RoundedCornerShape(20.dp))
            .padding(12.dp)
    ) {
        // Title above the chart
        Text(
            text = title,
            fontWeight = FontWeight.Bold,
            fontSize = 16.sp,
            color = Color.Black,
            textAlign = TextAlign.Center,
            modifier = Modifier
                .fillMaxWidth()
                .padding(bottom = 12.dp)
        )

        if (isSquareChart) {
            // Centered donut chart
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.Center
            ) {
                Box(
                    modifier = Modifier.size(chartHeight),
                    contentAlignment = Alignment.Center,
                    content = content
                )
            }
        } else {
            // Full-width line chart
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(chartHeight),
                contentAlignment = Alignment.Center,
                content = content
            )
        }
    }
}


@Composable
fun CurvedLineChartWithLegend(
    modifier: Modifier = Modifier,
    data1: List<Float>,
    data2: List<Float>,
    label1: String,
    label2: String,
    color1: Color = Color(0xFF81C784),
    color2: Color = Color(0xFFEF5350),
    lineWidth: Float = 4f,
    referenceLineCount: Int = 4,
    referenceLineColor: Color = Color.LightGray
) {
    if (data1.isEmpty() || data2.isEmpty()) return

    var highlightedIndex by remember { mutableStateOf<Int?>(null) }

    Column(
        modifier = modifier.fillMaxWidth()
    ) {
        // Top Legend Row
        Row(
            modifier = Modifier
                .padding(start = 16.dp, top = 8.dp)
                .fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(16.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            LegendIndicator(label = label1, color = color1)
            LegendIndicator(label = label2, color = color2)
        }

        Spacer(modifier = Modifier.height(16.dp))

        // Chart Canvas
        Canvas(modifier = Modifier
            .fillMaxWidth()
            .height(220.dp)
            .pointerInput(Unit) {
                detectTapGestures { offset ->
                    val width = size.width
                    val spacing = width / (maxOf(data1.size, data2.size) - 1).coerceAtLeast(1)
                    val index = (offset.x / spacing)
                        .toInt()
                        .coerceIn(0, data1.lastIndex)
                    highlightedIndex = index
                }
            }
        ) {
            val width = size.width
            val height = size.height

            val maxY = (data1 + data2).maxOrNull() ?: 1f
            val xSpacing = width / (maxOf(data1.size, data2.size) - 1).coerceAtLeast(1)
            // Horizontal reference lines
            for (i in 0..referenceLineCount) {
                val y = height * (i / referenceLineCount.toFloat())
                drawLine(
                    color = referenceLineColor,
                    start = Offset(0f, y),
                    end = Offset(width, y),
                    strokeWidth = 1.dp.toPx()
                )
            }

            // Draw X-axis line
//            drawLine(
//                color = Color.Gray,
//                start = Offset(0f, height),
//                end = Offset(width, height),
//                strokeWidth = 2f
//            )

//            // Draw Y-axis only when tapped
//            highlightedIndex?.let {
//                drawLine(
//                    color = Color.Gray,
//                    start = Offset(0f, 0f),
//                    end = Offset(0f, height),
//                    strokeWidth = 2f
//                )
//            }

            // Draw X-axis labels
            val labelPaint = android.graphics.Paint().apply {
                color = android.graphics.Color.GRAY
                textSize = 24f
            }
            data1.indices.forEach { i ->
                val x = i * xSpacing
                drawContext.canvas.nativeCanvas.drawText(
                    i.toString(),
                    x,
                    height + 24f,
                    labelPaint
                )
            }

            // Smooth line path function
            fun createSmoothPath(data: List<Float>): Path {
                val path = Path()
                if (data.size < 2) return path

                path.moveTo(0f, height - (data[0] / maxY) * height)

                for (i in 1 until data.size) {
                    val x1 = (i - 1) * xSpacing
                    val y1 = height - (data[i - 1] / maxY) * height
                    val x2 = i * xSpacing
                    val y2 = height - (data[i] / maxY) * height
                    val midX = (x1 + x2) / 2
                    path.cubicTo(midX, y1, midX, y2, x2, y2)
                }

                return path
            }

            // Draw data lines
            drawPath(
                path = createSmoothPath(data1),
                color = color1,
                style = Stroke(width = 4f, cap = StrokeCap.Round)
            )

            drawPath(
                path = createSmoothPath(data2),
                color = color2,
                style = Stroke(width = 4f, cap = StrokeCap.Round)
            )

            // Draw tap marker and Y values
            highlightedIndex?.let { index ->
                val x = index * xSpacing
                val y1 = height - (data1.getOrNull(index) ?: 0f) / maxY * height
                val y2 = height - (data2.getOrNull(index) ?: 0f) / maxY * height

                drawCircle(color1, radius = 6f, center = Offset(x, y1))
                drawCircle(color2, radius = 6f, center = Offset(x, y2))

                drawContext.canvas.nativeCanvas.drawText(
                    "Y1: ${data1.getOrNull(index)?.toInt()}",
                    x + 10f,
                    y1 - 10f,
                    labelPaint
                )
                drawContext.canvas.nativeCanvas.drawText(
                    "Y2: ${data2.getOrNull(index)?.toInt()}",
                    x + 10f,
                    y2 + 30f,
                    labelPaint
                )
            }
        }
    }
}

@Composable
fun LegendIndicator(label: String, color: Color) {
    Row(
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(width = 22.dp, height = 6.dp)
                .background(color, RoundedCornerShape(3.dp))
        )
        Spacer(modifier = Modifier.width(6.dp))
        Text(label, fontSize = 12.sp, color = Color.Black)
    }
}

@Composable
fun DonutChartPlaceholder(modifier: Modifier = Modifier) {
    Canvas(modifier = modifier) {
        val size = size.minDimension
        val thickness = size * 0.2f
        val radius = size / 2

        drawArc(
            color = Color.Green,
            startAngle = 0f,
            sweepAngle = 270f,
            useCenter = false,
            style = Stroke(width = thickness)
        )
        drawArc(
            color = Color.LightGray,
            startAngle = 270f,
            sweepAngle = 90f,
            useCenter = false,
            style = Stroke(width = thickness)
        )
    }
}
