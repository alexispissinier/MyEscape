package com.myescape.presentation.search.filters

import androidx.activity.compose.LocalOnBackPressedDispatcherOwner
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Remove
import androidx.compose.material3.*
import androidx.compose.runtime.*
import com.myescape.R
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import com.myescape.core.theme.AppColor
import com.myescape.presentation.company.DifficultyEnum
import com.myescape.presentation.search.mapbase.SearchViewModel
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.FlowPreview
import kotlinx.coroutines.flow.debounce

@OptIn(ExperimentalLayoutApi::class, FlowPreview::class)
@Composable
fun SearchFilterScreen(navController: NavController, viewModel: SearchViewModel) {

    val numberOfResult by viewModel.totalRoomsCount.collectAsState()
    val isLoading by viewModel.isLoadingRooms.collectAsState()
    val minPlayers = remember { mutableStateOf(SearchQueryManager.tempState.minPlayers ?: 0) }
    val maxPrice = remember { mutableStateOf(SearchQueryManager.tempState.maxPrice ?: 150) }
    val minAge = remember { mutableStateOf(SearchQueryManager.tempState.minAge ?: 0) }
    val selectedDifficulties = remember { mutableStateListOf<String>().apply { addAll(SearchQueryManager.tempState.difficultyList) } }
    val selectedThemes = remember { mutableStateListOf<String>().apply { addAll(SearchQueryManager.tempState.themeList) } }
    val backDispatcher = LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
    val shouldTriggerSearch = remember { mutableStateOf(false) }

    fun updateManagerState() {
        SearchQueryManager.editMinPlayers(minPlayers.value)
        SearchQueryManager.editMaxPrice(maxPrice.value)
        SearchQueryManager.editMinAge(minAge.value)
        SearchQueryManager.editDifficultyList(selectedDifficulties)
        SearchQueryManager.editThemeList(selectedThemes)

        shouldTriggerSearch.value = true
        // 👉 Add API call here to update result list and count

//        viewModel.getAllRoomsTemp()
    }
// Added debounce to stop triggering too many calls
    LaunchedEffect(shouldTriggerSearch.value) {
        snapshotFlow { shouldTriggerSearch.value }
            .debounce(1500L)
            .collect { trigger ->
                if (trigger) {
                    // Apply temp state to SearchQueryManager
                    SearchQueryManager.editMinPlayers(minPlayers.value)
                    SearchQueryManager.editMaxPrice(maxPrice.value)
                    SearchQueryManager.editMinAge(minAge.value)
                    SearchQueryManager.editDifficultyList(selectedDifficulties)
                    SearchQueryManager.editThemeList(selectedThemes)

                    // Call API
                    viewModel.getAllRoomsTemp()

                    // Reset flag
                    shouldTriggerSearch.value = false
                }
            }
    }


    Scaffold(
        containerColor = Color.White,
        bottomBar = {
            Box(modifier = Modifier.padding(24.dp)) {
                Button(
                    onClick = {
                        if (!isLoading) {
                            viewModel.tempToFinal()
                            backDispatcher?.onBackPressed()
                        }
                    },
                    colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF7B0D04)),
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(12.dp),
                    enabled = !isLoading
                ) {
                    if (isLoading) {
                        CircularProgressIndicator(
                            color = Color.White,
                            strokeWidth = 2.dp,
                            modifier = Modifier.size(20.dp)
                        )
                    } else {
                        Text(
                            stringResource(R.string.filters_show_results, numberOfResult),
                            color = Color.White,
                            fontSize = 18.sp
                        )
                    }
                }
            }
        }
    ) { padding ->
        Column(
            modifier = Modifier
                .padding(padding)
                .padding(horizontal = 16.dp)
                .verticalScroll(rememberScrollState())
        ) {
            Spacer(modifier = Modifier.height(24.dp))
            // Header
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {

                Icon(imageVector = Icons.Default.Close, contentDescription = null, modifier = Modifier.clickable {
                    backDispatcher?.onBackPressed()
                })
                Text(stringResource(R.string.filters_title), fontWeight = FontWeight.Bold, fontSize = 20.sp, color = Color(0xFF7B0D04))
                Text(stringResource(R.string.filters_reset), fontWeight = FontWeight.Medium, color = Color.DarkGray, modifier = Modifier.clickable {
                    minPlayers.value = 0
                    maxPrice.value = 150
                    minAge.value = 0
                    selectedDifficulties.clear()
                    selectedThemes.clear()
                    updateManagerState()
                })
            }

            Spacer(modifier = Modifier.height(24.dp))

            FilterStepper(stringResource(R.string.filters_number_of_players), minPlayers.value, onMinus = {
                if (minPlayers.value > 0) minPlayers.value--
                updateManagerState()
            }, onPlus = {
                minPlayers.value++
                updateManagerState()
            })

            Spacer(modifier = Modifier.height(24.dp))

            Text(stringResource(R.string.filters_difficulty), fontWeight = FontWeight.Bold, color = Color.DarkGray)
            Spacer(modifier = Modifier.height(14.dp))
            FlowRow(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                DifficultyEnum.entries.forEach { difficulty ->
                    val selected = difficulty.rawValue in selectedDifficulties
                    FilterChip(
                        label = stringResource(id = difficulty.displayTitle),
                        selected = selected,
                        color = Color(difficulty.color),
                        onClick = {
                            if (selected) selectedDifficulties.remove(difficulty.rawValue)
                            else selectedDifficulties.add(difficulty.rawValue)
                            updateManagerState()
                        }
                    )
                }
            }


            Spacer(modifier = Modifier.height(24.dp))

            Text(stringResource(R.string.filters_theme), fontWeight = FontWeight.Bold, color = Color.DarkGray)
            Spacer(modifier = Modifier.height(14.dp))
            FlowRow(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                SearchQueryManager.allThemeList.forEach { theme ->
                    val selected = selectedThemes.contains(theme)
                    FilterChip(
                        label = theme,
                        selected = selected,
                        color = Color(0xFF7B0D04),
                        onClick = {
                            if (selected) selectedThemes.remove(theme) else selectedThemes.add(theme)
                            updateManagerState()
                        }
                    )
                }
            }

            Spacer(modifier = Modifier.height(30.dp))

            Text(stringResource(R.string.filters_max_price), fontWeight = FontWeight.Bold, color = Color.DarkGray)
            Spacer(modifier = Modifier.height(10.dp))
            Slider(
                value = maxPrice.value.toFloat(),
                onValueChange = {
                    maxPrice.value = it.toInt()
                    updateManagerState()
                },
                valueRange = 0f..150f,
                colors = SliderDefaults.colors(thumbColor = AppColor.PrimaryRed, activeTrackColor = AppColor.PrimaryRed)
            )
            Text(text = "${maxPrice.value} €", fontWeight = FontWeight.SemiBold, modifier = Modifier.align(Alignment.End))

            Spacer(modifier = Modifier.height(18.dp))

            FilterStepper(stringResource(R.string.filters_min_age), minAge.value, onMinus = {
                if (minAge.value > 0) minAge.value--
                updateManagerState()
            }, onPlus = {
                minAge.value++
                updateManagerState()
            })

            Spacer(modifier = Modifier.height(100.dp)) // Extra space for bottom button
        }
    }
}

@Composable
fun FilterStepper(label: String, value: Int, onMinus: () -> Unit, onPlus: () -> Unit) {
    Column {
        Text(label, fontWeight = FontWeight.Bold, color = Color.DarkGray)
        Spacer(modifier = Modifier.height(15.dp))
        Row(verticalAlignment = Alignment.CenterVertically) {
            IconButton(
                onClick = onMinus,
                modifier = Modifier
                    .clip(RoundedCornerShape(10.dp))
                    .background(Color(0xFF7B0D04))
            ) {
                Icon(Icons.Default.Remove, contentDescription = null, tint = Color.White)
            }

            Text(
                text = "$value",
                fontSize = 20.sp,
                fontWeight = FontWeight.Bold,
                color = AppColor.PrimaryRed,
                modifier = Modifier.padding(horizontal = 16.dp)
            )

            IconButton(
                onClick = onPlus,
                modifier = Modifier
                    .clip(RoundedCornerShape(10.dp))
                    .background(Color(0xFF7B0D04))
            ) {
                Icon(Icons.Default.Add, contentDescription = null, tint = Color.White)
            }
        }
    }
}


@Composable
fun FilterChip(label: String, selected: Boolean, color: Color, onClick: () -> Unit) {
    Surface(
        shape = RoundedCornerShape(16.dp),
        color = if (selected) color else Color.Transparent,
        border = if (!selected) BorderStroke(1.dp, Color.Gray) else null,
        modifier = Modifier
            .clickable { onClick() }
            .padding(2.dp)
    ) {
        Text(
            text = label,
            color = if (selected) Color.White else Color.Black,
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp)
        )
    }
}


