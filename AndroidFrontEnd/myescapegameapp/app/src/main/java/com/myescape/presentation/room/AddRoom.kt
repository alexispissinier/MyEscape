package com.myescape.presentation.room

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Text
import androidx.compose.ui.unit.dp
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.AddAPhoto
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.DateRange
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.PersonAdd
import androidx.compose.material.icons.filled.Star
import androidx.compose.material3.CenterAlignedTopAppBar
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TextFieldDefaults
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.ProfileUtility
import com.myescape.core.util.capitalizeFirstChar
import com.myescape.graphql.UsersQuery


@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun AddRoom(
    navController: NavController,
    roomPlayed: UsersQuery.Item1? = null, // ✅ Optional: for Edit Mode
    viewModel: AddRoomViewModel = hiltViewModel()
) {
    val context = LocalContext.current

    val isLoading by viewModel.isLoading.collectAsState()
    val isSuccess by viewModel.isSuccess.collectAsState()
    val error by viewModel.error.collectAsState()

    val isSuccessful by viewModel.isWin.collectAsState()
    val room by viewModel.roomId.collectAsState()
    val time by viewModel.duration.collectAsState()
    val date by viewModel.date.collectAsState()
    val rating by viewModel.rating.collectAsState()
    val teammates by viewModel.teammates.collectAsState()

    var localTeammate by remember { mutableStateOf("") }

    val isEditMode = roomPlayed != null

    // Prepopulate ViewModel fields for Edit
    LaunchedEffect (roomPlayed) {
        roomPlayed?.let { played ->
            viewModel.roomId.value = played.room.ID.toString()
            viewModel.date.value = played.gameDate.toString()
            viewModel.duration.value = played.gameDuration.toString()
            viewModel.isWin.value = played.gameResult?.lowercase() == "win"
            viewModel.rating.value = played.gameRating ?: 5
            viewModel.imageUrl.value = played.gameImage ?: ""
            viewModel.teammates.value = played.friends?.split(";") ?: emptyList()
        }
    }
    val typography = adaptiveTypography()
    // Navigate back on success
    LaunchedEffect(isSuccess) {
        if (isSuccess) {
            navController.popBackStack()
            viewModel.resetFlags()
        }
    }

    Scaffold(
        topBar = {
            CenterAlignedTopAppBar(
                title = {
                    Text(
                        text = if (isEditMode) stringResource(id = R.string.edit_a_part).capitalizeFirstChar()
                        else stringResource(id = R.string.add_a_part).capitalizeFirstChar(),
                        style = typography.redAddRoomTitle
                    )
                },
                navigationIcon = {
                    IconButton(onClick = { navController.popBackStack() }) {
                        Icon(
                            imageVector = Icons.Default.Close,
                            contentDescription = "Close",
                            tint = AppColor.PrimaryRed
                        )
                    }
                }
            )
        }
    ) { padding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .padding(16.dp)
                .verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            if (isLoading) {
                CircularProgressIndicator(modifier = Modifier.align(Alignment.CenterHorizontally))
            }

            error?.let {
                Text(it, color = Color.Red, fontWeight = FontWeight.Bold)
            }

            // Game Result
            Text(stringResource(id = R.string.escape_game_successful).capitalizeFirstChar(), style = typography.headerAddRoom)
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(16.dp)
            ) {
                val modifier = Modifier
                    .weight(1f)
                    .height(48.dp)

                Button(
                    onClick = { viewModel.isWin.value = true },
                    modifier = modifier,
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (isSuccessful == true) AppColor.PrimaryRed else Color.Transparent,
                        contentColor = if (isSuccessful == true) Color.White else AppColor.PrimaryRed
                    ),
                    border = BorderStroke(1.dp, AppColor.PrimaryRed),
                    shape = RoundedCornerShape(8.dp)
                ) {
                    Text("Yes")
                }

                Button(
                    onClick = { viewModel.isWin.value = false },
                    modifier = modifier,
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (isSuccessful == false) AppColor.PrimaryRed else Color.Transparent,
                        contentColor = if (isSuccessful == false) Color.White else AppColor.PrimaryRed
                    ),
                    border = BorderStroke(1.dp, AppColor.PrimaryRed),
                    shape = RoundedCornerShape(8.dp)
                ) {
                    Text("No")
                }
            }


            // Room
            Text(stringResource(id = R.string.room).capitalizeFirstChar(), style = typography.headerAddRoom)
            OutlinedTextField(
                value = room ?: "",
                onValueChange = { viewModel.roomId.value = it },
                placeholder = {
                    Text(
                        stringResource(id = R.string.find_a_room).capitalizeFirstChar(),
                        style = typography.txtAddRoomPlaceholder
                    )
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .background(color = AppColor.offWhite, shape = RoundedCornerShape(percent = 50)), // ✅ off-white
                shape = RoundedCornerShape(percent = 50),
                colors = TextFieldDefaults.outlinedTextFieldColors(
                    containerColor = Color.Transparent,
                    unfocusedBorderColor = Color.Transparent,
                    focusedBorderColor = Color.Transparent,
                    disabledBorderColor = Color.Transparent
                )

            )

            // Time
            Text(stringResource(id = R.string.time).capitalizeFirstChar(), style = typography.headerAddRoom)
            OutlinedTextField(
                value = time,
                onValueChange = { if (it.all(Char::isDigit)) viewModel.duration.value = it },
                placeholder = {
                    Text(
                        stringResource(id = R.string.indicate_your_time_min).capitalizeFirstChar(),
                        style = typography.txtAddRoomPlaceholder
                    )
                },                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                modifier = Modifier
                    .fillMaxWidth()
                    .background(color = AppColor.offWhite, shape = RoundedCornerShape(percent = 50)), // ✅ off-white
                shape = RoundedCornerShape(percent = 50),
                colors = TextFieldDefaults.outlinedTextFieldColors(
                    containerColor = Color.Transparent,
                    unfocusedBorderColor = Color.Transparent,
                    focusedBorderColor = Color.Transparent,
                    disabledBorderColor = Color.Transparent
                )

            )

            // Date
            Text(stringResource(id = R.string.date).capitalizeFirstChar(), style = typography.headerAddRoom)
            OutlinedTextField(
                value = date,
                onValueChange = {},
                readOnly = true,
                placeholder = { Text("dd/mm/yyyy", style = typography.txtAddRoomPlaceholder) },
                trailingIcon = {
                    IconButton(onClick = {
                        ProfileUtility.showDatePicker(context) { selectedDate ->
                            viewModel.date.value = selectedDate
                        }
                    }) {
                        Icon(Icons.Default.DateRange, contentDescription = "Pick Date")
                    }
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .background(color = AppColor.offWhite, shape = RoundedCornerShape(percent = 50)), // ✅ off-white
                shape = RoundedCornerShape(percent = 50),
                colors = TextFieldDefaults.outlinedTextFieldColors(
                    containerColor = Color.Transparent,
                    unfocusedBorderColor = Color.Transparent,
                    focusedBorderColor = Color.Transparent,
                    disabledBorderColor = Color.Transparent
                )
            )

            // Rating
            Text(stringResource(id = R.string.your_opinion).capitalizeFirstChar(), style = typography.headerAddRoom)
            Row(horizontalArrangement = Arrangement.spacedBy(1.dp)) {
                repeat(5) { index ->
                    IconButton(onClick = { viewModel.rating.value = index + 1 }) {
                        Icon(
                            imageVector = Icons.Default.Star,
                            contentDescription = "Star",
                            tint = if (index < rating) AppColor.PrimaryRed else Color.LightGray,
                            modifier = Modifier.size(40.dp) // ✅ increase size here
                        )
                    }
                }
            }

            // Image Picker (placeholder)
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(180.dp)
                    .background(Color.Gray.copy(alpha = 0.3f), RoundedCornerShape(16.dp))
                    .clickable {
                        // TODO: Trigger image picker and set viewModel.imageBitmap.value
                    },
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    Icons.Default.AddAPhoto,
                    contentDescription = "Add photo",
                    tint = Color.White,
                    modifier = Modifier.size(48.dp)
                )
            }

            // Teammates
            Text(stringResource(id = R.string.teammates).capitalizeFirstChar(), style = typography.headerAddRoom)
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier.fillMaxWidth()
            ) {
                OutlinedTextField(
                    value = localTeammate,
                    onValueChange = { localTeammate = it },
                    placeholder = {
                        Text(
                            stringResource(id = R.string.teammate_name).capitalizeFirstChar(),
                            style = typography.txtAddRoomPlaceholder
                        )
                    },
                    modifier = Modifier
                        .weight(1f) // ✅ Take remaining width, leave space for icon
                        .background(color = AppColor.offWhite, shape = RoundedCornerShape(percent = 50)),
                    shape = RoundedCornerShape(percent = 50),
                    colors = TextFieldDefaults.outlinedTextFieldColors(
                        containerColor = Color.Transparent,
                        unfocusedBorderColor = Color.Transparent,
                        focusedBorderColor = Color.Transparent,
                        disabledBorderColor = Color.Transparent
                    )
                )

                Spacer(modifier = Modifier.width(8.dp)) // Optional spacing

                IconButton(onClick = {
                    if (localTeammate.isNotBlank()) {
                        viewModel.teammates.value = teammates + localTeammate
                        localTeammate = ""
                    }
                }) {
                    Icon(Icons.Default.PersonAdd, contentDescription = "Add teammate")
                }
            }


            Column {
                teammates.forEachIndexed { index, name ->
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween,
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(vertical = 4.dp)
                    ) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Icon(Icons.Default.Person, contentDescription = "Teammate", tint = Color(0xFF7A0F00))
                            Spacer(modifier = Modifier.width(8.dp))
                            Text(name, fontWeight = FontWeight.Medium)
                        }
                        IconButton(onClick = {
                            viewModel.teammates.value = teammates.toMutableList().apply { removeAt(index) }
                        }) {
                            Icon(Icons.Default.Close, contentDescription = "Remove")
                        }
                    }
                }
            }

            // Submit Button
            Button(
                onClick = {
                    viewModel.submitRoom(
                        isEdit = isEditMode,
                        roomUserId = roomPlayed?.ID.toString()
                    )
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .height(50.dp), // ✅ Height 50px
                shape = RoundedCornerShape(8.dp), // ✅ Corner radius 8px
                colors = ButtonDefaults.buttonColors(containerColor = Color(0xFFD08591))
            ) {
                Text(if (isEditMode) stringResource(id = R.string.modify).capitalizeFirstChar() else stringResource(id = R.string.submit).capitalizeFirstChar(), style = typography.addRoomButtonTitle, color = Color.White)
            }

            // Cancel Button
            if (!isEditMode){
                OutlinedButton(
                    onClick = { navController.popBackStack() },
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(50.dp), // ✅ Fixed height
                    shape = RoundedCornerShape(8.dp), // ✅ Corner radius
                    border = BorderStroke(1.dp, Color(0xFF9B001B))
                ) {
                    Text(
                        text = stringResource(id = R.string.cancel).capitalizeFirstChar(),
                        color = Color(0xFF9B001B),
                        style = typography.addRoomButtonTitle
                    )
                }
            }
            else{
                // Delete Button

                OutlinedButton(
                    onClick = {
                        roomPlayed?.ID.toString()?.let { viewModel.deleteRoom(it) }
                    },
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(50.dp), // ✅ Height
                    shape = RoundedCornerShape(8.dp), // ✅ Corner radius
                    border = BorderStroke(1.dp, Color.Red)
                ) {
                    Text(
                        text = stringResource(id = R.string.delete).capitalizeFirstChar(),
                        color = Color.Red,
                        style = typography.addRoomButtonTitle
                    )
                }

            }

        }
    }
}
