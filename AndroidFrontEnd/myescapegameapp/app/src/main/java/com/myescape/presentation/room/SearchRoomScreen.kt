package com.myescape.presentation.room

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.SearchOff
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.capitalizeFirstChar
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.room.AddRoomViewModel

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RoomSearchScreen(
    onRoomSelected: (EscapeRoomItem) -> Unit,
    onDismiss: () -> Unit,
    viewModel: AddRoomViewModel = hiltViewModel()
) {
    val query by viewModel.searchQuery.collectAsState()
    val results by viewModel.searchResults.collectAsState()
    val isLoading by viewModel.isLoading.collectAsState()
    val typography = adaptiveTypography()

    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .background(Color.White)
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        item {
            // 🔹 Top Bar
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier.fillMaxWidth()
            ) {
                IconButton(onClick = {
                    viewModel.clearSearchState()
                    onDismiss()
                }) {
                    Icon(Icons.Default.Close, contentDescription = "Close")
                }
                Spacer(modifier = Modifier.width(8.dp))
                Text(
                    text = stringResource(id = R.string.find_a_room),
                    fontWeight = FontWeight.Bold,
                    fontSize = 20.sp
                )
            }

            Spacer(modifier = Modifier.height(16.dp))

            // 🔹 Search Box
            OutlinedTextField(
                value = query,
                onValueChange = viewModel::updateSearchQuery,
                modifier = Modifier
                    .fillMaxWidth()
                    .background(AppColor.offWhite, shape = RoundedCornerShape(8.dp)),
                shape = RoundedCornerShape(8.dp),
                placeholder = {
                    Text(
                        text = stringResource(id = R.string.search_by_name).capitalizeFirstChar(),
                        style = typography.txtAddRoomPlaceholder
                    )
                },
                singleLine = true,
                trailingIcon = {
                    Icon(
                        imageVector = Icons.Default.Search,
                        contentDescription = "Search Icon",
                        tint = Color.Gray
                    )
                },
                colors = TextFieldDefaults.outlinedTextFieldColors(
                    containerColor = Color.Transparent,
                    unfocusedBorderColor = Color.Transparent,
                    focusedBorderColor = Color.Transparent,
                    disabledBorderColor = Color.Transparent
                )
            )

            Spacer(modifier = Modifier.height(16.dp))
        }

        // 🔹 Loader cell (subtle at top of list)
        if (isLoading) {
            item {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(vertical = 8.dp),
                    horizontalArrangement = Arrangement.Center,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    CircularProgressIndicator(
                        modifier = Modifier.size(20.dp),
                        strokeWidth = 2.dp,
                        color = AppColor.textLight
                    )
                    Spacer(modifier = Modifier.width(8.dp))
                    Text(
                        stringResource(id = R.string.search_room),
                        style = typography.historySubheader,
                        color = AppColor.textLight
                    )
                }
            }
        }

        // 🔹 No results (only show when not loading)
        if (query.length >= 2 && results.isEmpty() && !isLoading) {
            item {
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(top = 48.dp),
                    verticalArrangement = Arrangement.Center,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Icon(
                        Icons.Default.SearchOff,
                        contentDescription = null,
                        tint = Color.Gray,
                        modifier = Modifier.size(64.dp)
                    )
                    Text("No rooms found.", color = Color.Gray)
                }
            }
        }

        // 🔹 Results
        items(results) { room ->
            RoomSearchResultItem(
                room = room,
                onClick = {
                    viewModel.clearSearchState()
                    onRoomSelected(room)
                    onDismiss()
                }
            )
        }
    }
}

@Composable
fun RoomSearchResultItem(
    room: EscapeRoomItem,
    onClick: (EscapeRoomItem) -> Unit
) {
    val typography = adaptiveTypography()

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onClick(room) }
            .padding(vertical = 12.dp, horizontal = 16.dp)
    ) {
        Text(
            text = room.name.orEmpty(),
            style = typography.headerAddRoom,
            color = AppColor.textDark
        )
        Spacer(modifier = Modifier.height(4.dp))
        Text(
            text = room.company?.companyName ?: room.companyName.orEmpty(),
            style = typography.historySubheader,
            color = AppColor.textLight
        )
        Spacer(modifier = Modifier.height(12.dp))
        Divider(color = Color.LightGray, thickness = 1.dp)
    }
}
