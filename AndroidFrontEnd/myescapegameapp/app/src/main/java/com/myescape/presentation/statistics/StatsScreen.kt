package com.myescape.presentation.statistics

import android.graphics.Typeface
import android.net.Uri
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowForwardIos
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.Close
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
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.util.capitalizeFirstChar
import com.myescape.domain.models.GameData
import com.myescape.domain.models.GraphByDifficulty
import com.myescape.presentation.ReusableComponents.shimmerEffect
import com.myescape.presentation.home.SkeletonRoomCard
import java.text.SimpleDateFormat
import java.util.Locale
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.automirrored.filled.ArrowForwardIos
import android.graphics.Color as AndroidColor
import androidx.compose.runtime.Composable
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.capitalize
import androidx.compose.ui.viewinterop.AndroidView
import com.github.mikephil.charting.charts.PieChart
import com.github.mikephil.charting.data.PieData
import com.github.mikephil.charting.data.PieDataSet
import com.github.mikephil.charting.data.PieEntry
import androidx.compose.ui.viewinterop.AndroidView
import androidx.compose.ui.window.Dialog
import androidx.core.app.ComponentActivity
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavController
import com.github.mikephil.charting.charts.LineChart
import com.github.mikephil.charting.components.Legend
import com.github.mikephil.charting.components.XAxis
import com.github.mikephil.charting.components.YAxis
import com.github.mikephil.charting.data.*
import com.github.mikephil.charting.formatter.DefaultValueFormatter
import com.github.mikephil.charting.formatter.PercentFormatter
import com.github.mikephil.charting.formatter.ValueFormatter
import com.google.gson.Gson
import com.myescape.core.navigation.Route
import com.myescape.core.theme.CustomTypography
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.DifficultyEnum
import com.myescape.domain.models.GraphByDate
import com.myescape.domain.models.KPIs
import java.text.ParseException
import java.time.LocalDate
import java.time.YearMonth
import java.time.format.DateTimeFormatter
import java.util.Calendar
import kotlin.math.roundToInt

@Composable
fun StatsScreen(
    navController: NavController,
    viewModel: StatsViewModel = hiltViewModel()
) {
    // State to manage the selected tab
    var selectedTab by rememberSaveable { mutableStateOf("STATS") }
    val gameStats by viewModel.gameStats.collectAsState()
    val roomUserItems by viewModel.roomUserItems.collectAsState()
    val isLoading by viewModel.isLoading.collectAsState()
    val error by viewModel.error.collectAsState()
    val kpis = gameStats?.kpis
    val formattedDate = convertDateFormat(kpis?.lastGameDate)
    var showDialog by remember { mutableStateOf(false) }
    val typography = adaptiveTypography()



    // Fetch statistics and played history when the screen is launched
    LaunchedEffect(Unit) {
        viewModel.getStatisticsFromCredentials()
        viewModel.getPlayedHistoryFromCredentials()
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

        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
        ) {
            Column(modifier = Modifier.fillMaxSize()) {

                // ✅ FIXED HEADER
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(AppColor.PrimaryRed)
                        .padding(8.dp)
                ) {
                    Column {
                        // ⬆ Tab Selection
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
                                text = stringResource(id = R.string.achievement),
                                selected = false, // Always false to avoid selecting
                                onClick = {
                                    showDialog = true
                                }
                            )

                        }

                        Spacer(modifier = Modifier.height(16.dp))

                        // ⬆ KPI HEADER
                        Box(
                            modifier = Modifier
                                .fillMaxWidth()
                                .height(140.dp) // ✅ fixed height
                        ) {
                            Row(
                                Modifier
                                    .fillMaxSize()
                                    .padding(end = 8.dp),
                                verticalAlignment = Alignment.Top
                            ) {
                                val iconColor = Color(0xFFFFC0CB)

                                // LEFT: Stat Info
                                Column(
                                    modifier = Modifier
                                        .weight(0.6f)
                                        .padding(end = 8.dp)
                                ) {
                                    StatRow(
                                        label = stringResource(id = R.string.games_played).capitalizeFirstChar(),
                                        value = "${kpis?.nbGame ?: 0}",
                                        iconColor = iconColor,
                                        showIcon = true
                                    )
                                    Spacer(modifier = Modifier.height(4.dp))

                                    StatRow(
                                        label = stringResource(id = R.string.victories).capitalizeFirstChar(),
                                        value = "${kpis?.nbGameWin ?: 0}",
                                        showIcon = false
                                    )
                                    Spacer(modifier = Modifier.height(4.dp))

                                    StatRow(
                                        label = stringResource(id = R.string.losses).capitalizeFirstChar(),
                                        value = "${kpis?.nbGameLost ?: 0}",
                                        showIcon = false
                                    )
                                    Spacer(modifier = Modifier.height(12.dp))

                                    StatRow(
                                        label = stringResource(id = R.string.best_time).capitalizeFirstChar(),
                                        value = "${kpis?.bestTime ?: 0}",
                                        iconColor = iconColor,
                                        showIcon = true
                                    )
                                    Spacer(modifier = Modifier.height(8.dp))

                                    StatRow(
                                        label = stringResource(id = R.string.last_game).capitalizeFirstChar(),
                                        value = formattedDate,
                                        iconColor = iconColor,
                                        showIcon = true
                                    )
                                }
                                Spacer(modifier = Modifier.width(8.dp))
                                // RIGHT: Progress Loader
                                Box(
                                    modifier = Modifier
                                        .height(120.dp)
                                        .aspectRatio(1f)
                                ) {
                                    val successRate = kpis?.successRate?.coerceIn(0, 100) ?: 0

                                    val cutPercent = 20f
                                    val missingAngle = 360f * (cutPercent / 100f)     // 72°
                                    val arcSweep = 360f - missingAngle                // 288°
                                    val arcStart = -90f - (arcSweep / 2f)              // 👈 center the cut at the bottom
                                    val filledSweep = arcSweep * (successRate / 100f)

                                    Canvas(modifier = Modifier.fillMaxSize()) {
                                        val strokeWidth = 24.dp.toPx()

                                        // Background arc
                                        drawArc(
                                            color = Color.LightGray,
                                            startAngle = arcStart,
                                            sweepAngle = arcSweep,
                                            useCenter = false,
                                            style = Stroke(width = strokeWidth, cap = StrokeCap.Round)
                                        )

                                        // Foreground arc (progress)
                                        drawArc(
                                            color = Color.White,
                                            startAngle = arcStart,
                                            sweepAngle = filledSweep,
                                            useCenter = false,
                                            style = Stroke(width = strokeWidth, cap = StrokeCap.Round)
                                        )
                                    }

                                    Column(
                                        modifier = Modifier
                                            .fillMaxSize()
                                            .padding(12.dp),
                                        verticalArrangement = Arrangement.Center,
                                        horizontalAlignment = Alignment.CenterHorizontally
                                    ) {
                                        Text(
                                            "$successRate%",
                                            style = typography.statsPercentageLabel
                                        )
                                        Text(
                                            stringResource(id = R.string.success_rate).capitalizeFirstChar(),
                                            style = typography.statsPercentageSubLabel
                                        )
                                    }
                                }
                            }
                        }
                    }
                }

                // ✅ SCROLLABLE TAB CONTENT
                when (selectedTab) {
                    stringResource(id = R.string.stats).uppercase() -> {
                        if (isLoading) {
                            SkeletonStatsScreen()
                        } else {
                            val safeStats = gameStats ?: emptyGameData()
                            StatsTabContent(safeStats)
                        }
                    }

                    stringResource(id = R.string.history).uppercase() -> {
                        if (isLoading) {
                            LazyColumn(
                                modifier = Modifier
                                    .fillMaxSize()
                                    .background(Color(0xFFF4F4F4)),
                                contentPadding = PaddingValues(16.dp)
                            ) {
                                items(3) {
                                    SkeletonRoomRow()
                                }
                            }
                        } else if (roomUserItems.isEmpty()) {
                            Box(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .background(Color(0xFFF4F4F4))
                                    .padding(16.dp),
                                contentAlignment = Alignment.Center
                            ) {
                                Text("No History Found", color = Color.Gray)
                            }
                        } else {
                            LazyColumn(
                                modifier = Modifier
                                    .fillMaxSize()
                                    .background(Color(0xFFF4F4F4)),
                                // optional: contentPadding = PaddingValues(bottom = 50.dp) also works
                            ) {
                                items(roomUserItems) { item ->
                                    val isWin = item.gameResult == "WIN"
                                    HistoryItem(
                                        isWin = isWin,
                                        companyName = item.room.company?.CompanyName ?: "Unknown",
                                        gameName = item.room.RoomName ?: "Unknown Game",
                                        gameDate = item.gameDate?.toString() ?: "",
                                        address = item.room.location?.address ?: "Unknown Address",
                                        onClick = {
                                            val json = Uri.encode(Gson().toJson(item))
                                            navController.navigate(Route.AddRoom.route + "/$json")
                                        }
                                    )
                                }

                                // ✅ This adds 50dp space after the last item
                                item {
                                    Spacer(modifier = Modifier.height(100.dp))
                                }
                            }

                        }
                    }
                }
            }
        }
        if (showDialog) {
            Dialog(onDismissRequest = { showDialog = false }) {
                Box(
                    modifier = Modifier
                        .fillMaxWidth(0.7f) // 70% of screen width
                        .wrapContentHeight()
                        .background(Color.White, RoundedCornerShape(8.dp)),
                    contentAlignment = Alignment.Center
                ) {
                    Column(
                        modifier = Modifier
                            .padding(24.dp),
                        horizontalAlignment = Alignment.CenterHorizontally
                    ) {
                        Text(
                            text = stringResource(id = R.string.feature_coming_soon_title).capitalizeFirstChar(),
                            fontSize = 20.sp,
                            fontWeight = FontWeight.Bold
                        )
                        Spacer(modifier = Modifier.height(12.dp))

                        Text(
                            text = stringResource(id = R.string.feature_coming_soon_message).capitalizeFirstChar(),
                            textAlign = TextAlign.Start
                        )

                        Spacer(modifier = Modifier.height(20.dp))

                        Button(
                            onClick = { showDialog = false },
                            colors = ButtonDefaults.buttonColors(containerColor = AppColor.PrimaryRed) // or any custom color
                        ) {
                            Text("OK", color = Color.White)
                        }
                    }
                }
            }

        }
        }
}
fun emptyGameData(): GameData {
    return GameData(
        id = "0",
        kpis = KPIs(
            nbGame = 0,
            nbGameWin = 0,
            nbGameLost = 0,
            bestTime = 0,
            lastGameDate = "n/a",
            successRate = 0,
            totalTime = 0,
            nbCompany = 0,
            city = 0,
            favoriteTheme = "n/a",
            difficulty = "n/a",
            winSerie = 0,
            currentWinSerie = 0,
            nbTeammate = 0,
            nbDepartment = 0,
            territoryRate = 0
        ),
        graphByDate = emptyList(),
        graphByDifficulty = emptyList()
    )
}

@Composable
fun SkeletonRoomRow() {
    Box(
        modifier = Modifier
            .fillMaxWidth() // ✅ Stretch to full width
            .height(140.dp) // ✅ Maintain height
            .padding(vertical = 8.dp)
            .clip(RoundedCornerShape(16.dp))
            .shimmerEffect()
    )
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
            .padding(horizontal = 10.dp, vertical = 6.dp),
        textAlign = TextAlign.Center
    )
}

@Composable
fun StatRow(
    label: String,
    value: String,
    iconColor: Color = Color(0xFFFFC0CB),
    showIcon: Boolean = true
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 8.dp), // optional padding
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(6.dp, Alignment.Start)
    ) {
        val typography = adaptiveTypography()

        // Icon Box or Spacer
        if (showIcon) {
            Box(
                modifier = Modifier
                    .size(width = 30.dp, height = 20.dp)
                    .clip(RoundedCornerShape(10.dp))
                    .background(iconColor)
            )
        } else {
            Spacer(modifier = Modifier.width(30.dp))
        }

        // Label and Value
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(start = 4.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                text = label,
                style = typography.statsHeaderBold,
                modifier = Modifier
                    .weight(1f)
                    .padding(end = 8.dp),
                textAlign = TextAlign.Start,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
            Text(
                text = value,
                style = typography.statsValueNormal,
                textAlign = TextAlign.End,
                modifier = Modifier.widthIn(min = 40.dp)
            )
        }
    }
}






@Composable
fun StatsTabContent(gameStats: GameData?) {
    if (gameStats == null) return

    val monthFormatter = SimpleDateFormat("MMM yyyy", Locale.getDefault()) // For labels like "Jun 2025"
    val parseFormatter = SimpleDateFormat("yyyy-MM", Locale.getDefault()) // Matches your input format: "2025-06"

    val groupedByMonth = gameStats.graphByDate
        ?.groupBy { entry ->
            val date = parseFormatter.parse(entry.date)
            val calendar = Calendar.getInstance().apply { time = date!! }
            calendar.set(Calendar.DAY_OF_MONTH, 1) // Normalize to start of month
            calendar.time
        }
        ?.toSortedMap()
        ?.map { (monthDate, entries) ->
            monthFormatter.format(monthDate) to entries
        }
        ?: emptyList()

    val xLabels = groupedByMonth.map { it.first }
    val wins = groupedByMonth.map { it.second.sumOf { it.nbPlayedWin ?: 0 }.toFloat() }
    val losses = groupedByMonth.map { it.second.sumOf { it.nbPlayedLost ?: 0 }.toFloat() }




    // This should be inside a scrollable container to avoid overflow!
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState()) // ✅ enables scroll
            .background(Color(0xFFF4F4F4))
            .padding(12.dp)
    ) {
        // 🎯 Section: Game KPIs
        SectionTitle(stringResource(id = R.string.game).capitalizeFirstChar())
        StatGrid(
            listOf(
                Triple("${gameStats.kpis?.totalTime ?: 0}min", stringResource(id = R.string.time_played).capitalizeFirstChar(), painterResource(id = R.drawable.totaltime)),
                Triple(gameStats.kpis?.favoriteTheme ?: "n/a", stringResource(id = R.string.favorite_theme).capitalizeFirstChar(), painterResource(id = R.drawable.favtheme)),
                Triple("${gameStats.kpis?.winSerie ?: 0}", stringResource(id = R.string.win_streak).capitalizeFirstChar(), painterResource(id = R.drawable.winseries)),
                Triple(
                    "${gameStats.kpis?.currentWinSerie ?: 0}",
                    stringResource(id = R.string.current_streak).capitalizeFirstChar(), painterResource(id = R.drawable.currentwinseries)
                ),
                Triple("${gameStats.kpis?.nbTeammate ?: 0}", stringResource(id = R.string.teammates_stat).capitalizeFirstChar(), painterResource(id = R.drawable.nbteammate)),
                Triple(
                    gameStats.kpis?.difficulty ?: "n/a",
                    stringResource(id = R.string.difficulty).capitalizeFirstChar(), painterResource(id = R.drawable.difficulty)
                )
            )
        )

        Spacer(modifier = Modifier.height(12.dp))

        // 🎯 Section: Discoveries
        SectionTitle(stringResource(id = R.string.discoveries).capitalizeFirstChar())
        StatGrid(
            listOf(
                Triple("${gameStats.kpis?.nbCompany ?: 0}", stringResource(id = R.string.visited_locations).capitalizeFirstChar(), painterResource(id = R.drawable.nbcompany)),
                Triple(
                    "${gameStats.kpis?.territoryRate ?: 0}%",
                    stringResource(id = R.string.escape_games_played).capitalizeFirstChar(), painterResource(id = R.drawable.territoryrate)
                ),
                Triple("${gameStats.kpis?.nbDepartment ?: 0}", stringResource(id = R.string.regions).capitalizeFirstChar(), painterResource(id = R.drawable.nbdept)),
                Triple("${gameStats.kpis?.city ?: 0}", stringResource(id = R.string.cities_visited).capitalizeFirstChar(), painterResource(id = R.drawable.nbcity))
            )
        )

        Spacer(modifier = Modifier.height(16.dp))

        // 🎯 Section: Game Progress Chart
        ChartColumn(title = stringResource(id = R.string.games_played_per_month).capitalizeFirstChar(), isSquareChart = false) {
            CurvedLineChartWithLegend(
                data1 = wins,
                data2 = losses,
                label1 = stringResource(id = R.string.victories).capitalizeFirstChar(),
                label2 = stringResource(id = R.string.losses).capitalizeFirstChar(),
                color1 = AppColor.PrimaryRed,
                color2 = AppColor.PrimaryPink,
                xLabels = xLabels
            )
        }

        Spacer(modifier = Modifier.height(16.dp))

        // 🎯 Section: Completion Rate Pie Chart
        ChartColumn(
            title = stringResource(id = R.string.games_played_per_difficulty).capitalizeFirstChar(),
            isSquareChart = true
        ) {
            DonutChartFromGameData(
                graphByDifficulty = gameStats.graphByDifficulty.orEmpty(),
                totalGames = gameStats.kpis?.nbGame ?: 0
            )
        }

        Spacer(modifier = Modifier.height(100.dp)) // Bottom padding
    }
}
fun formatDateToMonthYear(raw: String?): String {
    if (raw.isNullOrBlank()) return ""

    return try {
        val inputFormatter = DateTimeFormatter.ofPattern("yyyy-MM", Locale.US)
        val outputFormatter = DateTimeFormatter.ofPattern("MMM-yy", Locale.US)
        val parsedDate = YearMonth.parse(raw, inputFormatter)
        parsedDate.format(outputFormatter)
    } catch (e: Exception) {
        ""
    }
}
@Composable
fun DonutChartFromGameData(
    graphByDifficulty: List<GraphByDifficulty>,
    totalGames: Int,
    modifier: Modifier = Modifier
        .fillMaxWidth()
        .aspectRatio(1f)
        .padding(8.dp)
) {
    if (graphByDifficulty.isEmpty() || totalGames == 0) return

    val entries = graphByDifficulty.mapNotNull {
        val value = it.nbPlayed?.toFloat() ?: return@mapNotNull null
        val label = DifficultyEnum.fromValue(it.difficulty ?: "")?.displayTitle ?: "Unknown"
        PieEntry(value, label)
    }

    if (entries.isEmpty()) return

    val colors = graphByDifficulty.map {
        getColorForDifficulty(it.difficulty).toArgb()
    }

    AndroidView(
        modifier = modifier,
        factory = { context ->
            PieChart(context).apply {
                description.isEnabled = false
                isDrawHoleEnabled = true
                holeRadius = 45f
                transparentCircleRadius = 50f
                setUsePercentValues(false)
                setDrawEntryLabels(false)
                setEntryLabelColor(AndroidColor.WHITE)
                setEntryLabelTextSize(14f)
                legend.isEnabled = true
                centerText = "Total:$totalGames"
                setCenterTextSize(20f)
                setCenterTextColor(AndroidColor.BLACK)
                setCenterTextTypeface(Typeface.DEFAULT_BOLD)
                animateY(800)
            }
        },
        update = { chart ->
            val dataSet = PieDataSet(entries, "").apply {
                setColors(colors)
                valueTextColor = AndroidColor.WHITE
                valueTextSize = 15f
                sliceSpace = 2f
            }

            val pieData = PieData(dataSet)
            pieData.setValueFormatter(DefaultValueFormatter(0)) // show raw values
            chart.data = pieData
            chart.invalidate()
        }
    )
}


fun getColorForDifficulty(difficulty: String?): Color {
    return DifficultyEnum.fromValue(difficulty ?: "")?.difficultyColor ?: Color.Gray
}

fun getDisplayTitleForDifficulty(difficulty: String?): String {
    return DifficultyEnum.fromValue(difficulty ?: "")?.displayTitle ?: "Unknown"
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
fun StatGrid(stats: List<Triple<String, String, Painter>>) {
    val rows = stats.chunked(2)
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 4.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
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
                        icon = stat.third,
                        modifier = Modifier.weight(1f)
                    )
                }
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
    icon: Painter,
    modifier: Modifier = Modifier
) {
    val baseFontSize = 15.sp
    val labelLengthThreshold = 30
    val isLongLabel = label.length > labelLengthThreshold
    val typography = adaptiveTypography()

    Box(
        modifier = modifier
            .height(100.dp)
            .background(Color.White, shape = RoundedCornerShape(20.dp))
            .padding(horizontal = 8.dp)
            .padding(
                top = 16.dp,
                bottom = if (isLongLabel) 6.dp else 16.dp // reduce padding if label is long
            )
    ) {

        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier.fillMaxSize()
        ) {
            Icon(
                painter = icon,
                contentDescription = null,
                modifier = Modifier
                    .padding(start = 8.dp, end = 8.dp)
                    .size(35.dp),
                tint = Color.Unspecified
            )

            Spacer(modifier = Modifier.width(8.dp))

            Column(
                verticalArrangement = Arrangement.Center,
                modifier = Modifier
                    .fillMaxHeight()
                    .weight(1f)
            ) {
                Text(
                    text = value,
                    style = typography.statsTitleBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )

                Spacer(modifier = Modifier.height(4.dp))

                Text(
                    text = label,
                    fontSize = if (isLongLabel) baseFontSize * 0.85 else baseFontSize,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis,
                    color = Color.Gray,
                    lineHeight = 18.sp // helps give space between lines
                )
            }
        }
    }
}




@Composable
fun SkeletonStatsScreen() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(Color(0xFFF4F4F4))
            .padding(12.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        // 🔺 Top header section shimmer (includes stats + arc)
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .height(200.dp) // match your real header height
                .clip(RoundedCornerShape(16.dp))
                .shimmerEffect()
        )

        // 🔻 Bottom section shimmer (charts, grids)
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .height(500.dp) // rough estimate of lower content
                .clip(RoundedCornerShape(16.dp))
                .shimmerEffect()
        )
    }
}


@Composable
fun HistoryItem(
    isWin: Boolean,
    gameName: String,
    companyName: String,
    gameDate: String,
    address: String,
    onClick: () -> Unit
) {
    val typography = adaptiveTypography()

    Box(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .clickable { onClick() }
            .padding(vertical = 6.dp)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(start = 12.dp, end = 16.dp, top = 4.dp, bottom = 4.dp),
            verticalAlignment = Alignment.CenterVertically // ✅ Ensures vertical alignment
        ) {
            // Icon + Thread Line
            Column(
                horizontalAlignment = Alignment.CenterHorizontally,
                modifier = Modifier
                    .padding(end = 12.dp)
                    .width(30.dp)
            ) {
                // Circle icon
                Box(
                    modifier = Modifier
                        .size(30.dp)
                        .background(
                            color = if (isWin) Color(0xFF2F6926) else Color(0xFFB00020),
                            shape = CircleShape
                        ),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = if (isWin) Icons.Default.Check else Icons.Default.Close,
                        contentDescription = null,
                        tint = Color.White,
                        modifier = Modifier.size(16.dp)
                    )
                }

                Spacer(modifier = Modifier.height(4.dp))

                // Vertical thread line
                Spacer(
                    modifier = Modifier
                        .width(4.dp)
                        .height(70.dp) // Adjust if needed
                        .background(
                            color = if (isWin) Color(0xFF2F6926) else Color(0xFFB00020)
                        )
                )
            }

            // Main content
            Column(
                modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(4.dp)
            ) {
                Text(
                    text = gameName,
                    style = typography.historyHeader,
                )
                Text(
                    text = companyName.capitalize(),
                    style = typography.historySubheader,
                )
                Text(
                    text = formatDate(gameDate),
                    style = typography.historySubheader,
                    )
                Text(
                    text = address,
                    style = typography.historySubheader,
                )
            }

            Spacer(modifier = Modifier.width(8.dp))

            // Forward arrow icon (centered vertically via Row)
            Icon(
                imageVector = Icons.AutoMirrored.Filled.ArrowForwardIos,
                contentDescription = null,
                tint = AppColor.PrimaryRed,
                modifier = Modifier.size(24.dp)
            )
        }
    }
}



fun formatDate(input: String?): String {
    if (input == null) return "N/A"
    return try {
        val parser = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.getDefault())
        val formatter = SimpleDateFormat("dd/MM/yyyy", Locale.getDefault())
        formatter.format(parser.parse(input) ?: return "N/A")
    } catch (e: Exception) {
        "N/A"
    }
}
//For last date
fun convertDateFormat(inputDate: String?): String {
    // Check for null or blank input
    if (inputDate.isNullOrBlank()) {
        return "n/a"
    }

    val inputFormat = SimpleDateFormat("yyyy-MM-dd", Locale.US)
    val outputFormat = SimpleDateFormat("dd/MM/yyyy", Locale.US)

    return try {
        val date = inputFormat.parse(inputDate)
        if (date != null) {
            outputFormat.format(date)
        } else {
            "n/a"
        }
    } catch (e: ParseException) {
        "n/a"
    }
}


//Charts
@Composable
fun ChartColumn(
    title: String,
    isSquareChart: Boolean = false,      // kept for API compatibility (ignored – we always draw square box)
    content: @Composable () -> Unit
) {
    val typography = adaptiveTypography()

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 12.dp)    // only top / bottom spacing
    ) {

        // ── Title ────────────────────────────────────────────────────────────────
        Text(
            text = title,
            style = typography.statsValueNormal,
            color = Color.DarkGray,
            textAlign = TextAlign.Center,
            modifier = Modifier
                .fillMaxWidth()
                .padding(bottom = 12.dp)
        )

        // ── Chart container (square, red‑bordered) ──────────────────────────────
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .fillMaxHeight()// use all available width
                .aspectRatio(1f)
                .background(Color.White) // ✅ Corrected background color
                .border(
                    width = 2.dp, color = AppColor.PrimaryRed, shape = RoundedCornerShape(12.dp)
                )
                .padding(12.dp),          // inner padding inside red border
            contentAlignment = Alignment.Center
        ) {
            content()
        }
    }
}



@Composable
fun CurvedLineChartWithLegend(
    data1: List<Float>,
    data2: List<Float>,
    xLabels: List<String>, // e.g. Jul-24, Aug-24, ...
    label1: String,
    label2: String,
    color1: Color = Color(0xFF81C784),
    color2: Color = Color(0xFFEF5350),
    modifier: Modifier = Modifier
) {
    if (data1.isEmpty() && data2.isEmpty()) return

    val maxY = (data1 + data2).maxOrNull()?.takeIf { it > 0 } ?: 1f
    val stepY = when {
        maxY <= 5 -> 1f
        maxY <= 25 -> 5f
        else -> (maxY / 5f).let { roundToNearest(it, listOf(5f, 10f, 25f, 50f)) }
    }

    val screenWidth = LocalConfiguration.current.screenWidthDp.dp
    val minChartWidth = screenWidth
    val chartWidth = maxOf((xLabels.size * 60).dp, minChartWidth)

    AndroidView(
        modifier = modifier
            .width(chartWidth)
            .height(chartWidth),
        factory = { context ->
            LineChart(context).apply {
                description.isEnabled = false
                setTouchEnabled(true)
                isDragEnabled = true
                setScaleEnabled(false)
                setPinchZoom(false)
                animateX(800)

                axisRight.isEnabled = false

                axisLeft.apply {
                    axisMinimum = 0f
                    axisMaximum = (stepY * 5)
                    granularity = stepY
                    labelCount = 6
                    textColor = AndroidColor.DKGRAY
                    axisLineColor = AndroidColor.GRAY
                    setDrawGridLines(false)
                }

                xAxis.apply {
                    position = XAxis.XAxisPosition.BOTTOM
                    textColor = AndroidColor.DKGRAY
                    axisLineColor = AndroidColor.GRAY
                    setDrawGridLines(false)

                    granularity = 1f
                    isGranularityEnabled = true
                    setDrawLabels(true)
                    labelRotationAngle = 0f

                    valueFormatter = object : ValueFormatter() {
                        override fun getFormattedValue(value: Float): String {
                            val index = value.roundToInt().coerceIn(xLabels.indices)
                            return xLabels.getOrNull(index) ?: ""
                        }
                    }

                    setLabelCount(xLabels.size, false)
                }

                legend.apply {
                    isEnabled = true
                    form = Legend.LegendForm.LINE
                    verticalAlignment = Legend.LegendVerticalAlignment.TOP
                    horizontalAlignment = Legend.LegendHorizontalAlignment.LEFT
                    orientation = Legend.LegendOrientation.HORIZONTAL
                    setDrawInside(false)
                    textColor = AndroidColor.DKGRAY
                    textSize = 12f
                }
            }
        },
        update = { chart ->
            val entries1 = data1.mapIndexed { i, y -> Entry(i.toFloat(), y) }
            val entries2 = data2.mapIndexed { i, y -> Entry(i.toFloat(), y) }

            val dataSet1 = LineDataSet(entries1, label1).apply {
                color = color1.toArgb()
                mode = LineDataSet.Mode.CUBIC_BEZIER
                setCircleColor(color1.toArgb())
                lineWidth = 6f
                circleRadius = 10f
                valueTextColor = AndroidColor.TRANSPARENT
            }

            val dataSet2 = LineDataSet(entries2, label2).apply {
                color = color2.toArgb()
                mode = LineDataSet.Mode.CUBIC_BEZIER
                setCircleColor(color2.toArgb())
                lineWidth = 6f
                circleRadius = 10f
                valueTextColor = AndroidColor.TRANSPARENT
            }

            chart.data = LineData(dataSet1, dataSet2)
            chart.invalidate()
        }
    )
}


fun roundToNearest(value: Float, steps: List<Float>): Float {
    return steps.firstOrNull { it >= value } ?: steps.last()
}
@Composable
fun LineLegend(label: String, color: Color) {
    Row(verticalAlignment = Alignment.CenterVertically) {
        Box(
            modifier = Modifier
                .size(width = 20.dp, height = 6.dp)
                .background(color, RoundedCornerShape(3.dp))
        )
        Spacer(modifier = Modifier.width(6.dp))
        Text(label, fontSize = 12.sp, color = Color.Black)
    }
}
