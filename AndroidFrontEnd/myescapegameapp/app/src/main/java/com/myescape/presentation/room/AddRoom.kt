package com.myescape.presentation.room

import android.content.Context
import android.graphics.Bitmap
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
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
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.AddAPhoto
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.DateRange
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.PersonAdd
import androidx.compose.material.icons.filled.Star
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.CenterAlignedTopAppBar
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.TextButton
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
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.core.content.FileProvider
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import coil.compose.AsyncImage
import coil.compose.rememberAsyncImagePainter
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.adaptiveTypography
import com.myescape.core.util.GlobalLoader
import com.myescape.core.util.LocationManager
import com.myescape.core.util.ProfileUtility
import com.myescape.core.util.capitalizeFirstChar
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.UsersQuery
import com.myescape.network.mediaUrlPostfix
import com.myescape.presentation.company.RoomItem
import java.io.File


@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun AddRoom(
    navController: NavController,
    roomPlayed: UsersQuery.Item1? = null,       // For edit mode
    preselectedRoom: EscapeRoomItem? = null,    // For create mode with prefill
    viewModel: AddRoomViewModel = hiltViewModel()
) {
    val context = LocalContext.current

    val isLoading by viewModel.isLoading.collectAsState()
    val isSuccess by viewModel.isSuccess.collectAsState()
    val error by viewModel.error.collectAsState()

    val isSuccessful by viewModel.isWin.collectAsState()
    val room by viewModel.roomId.collectAsState()
    val time by viewModel.duration.collectAsState()
    val date by viewModel.formattedDate.collectAsState()
    val rating by viewModel.rating.collectAsState()
    val teammates by viewModel.teammates.collectAsState()

    var localTeammate by remember { mutableStateOf("") }
    val selectedRoomName = remember { mutableStateOf("") }
    val showRoomSearch = remember { mutableStateOf(false) }
    val isEditMode = roomPlayed != null
    val isSubmitEnabled by viewModel.isSubmitEnabled.collectAsState()

    val typography = adaptiveTypography()
    val showDeleteConfirmation = remember { mutableStateOf(false) }
    val imageBitmap by viewModel.imageBitmap.collectAsState()
    val imageUrl by viewModel.imageUrl.collectAsState()
    val showPreview = remember { mutableStateOf(false) }
    var photoUri by remember { mutableStateOf<Uri?>(null) }

    // ✅ Prepopulate ViewModel fields
    LaunchedEffect(roomPlayed, preselectedRoom) {
        when {
            roomPlayed != null -> {
                // Edit existing playthrough
                viewModel.roomId.value = roomPlayed.room.ID.toString()
                viewModel.date.value = roomPlayed.gameDate.toString()
                viewModel.duration.value = roomPlayed.gameDuration.toString()
                viewModel.isWin.value = roomPlayed.gameResult?.lowercase() == "win"
                viewModel.rating.value = roomPlayed.gameRating ?: 5
                viewModel.imageUrl.value = roomPlayed.gameImage ?: ""
                viewModel.teammates.value = roomPlayed.friends?.split(";") ?: emptyList()
                selectedRoomName.value = roomPlayed.room.RoomName ?: ""
            }
            preselectedRoom != null -> {
                // Create mode, prefill with selected room
                viewModel.roomId.value = preselectedRoom.id
                selectedRoomName.value = preselectedRoom.name.orEmpty()
            }
        }
    }

    // ✅ Navigate back on success
    LaunchedEffect(isSuccess) {
        if (isSuccess) {
            navController.popBackStack()
            viewModel.resetFlags()
        }
    }

    // Gallery picker
    val galleryLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.GetContent()
    ) { uri: Uri? ->
        uri?.let {
            val bitmap = MediaStore.Images.Media.getBitmap(context.contentResolver, uri)
            viewModel.imageBitmap.value = bitmap
        }
    }

    fun createImageUri(context: Context): Uri? {
        val imageFile = File(
            context.cacheDir,
            "photo_${System.currentTimeMillis()}.jpg"
        )
        return FileProvider.getUriForFile(
            context,
            "${context.packageName}.provider", // match with AndroidManifest authority
            imageFile
        )
    }

    // Camera capture
    val cameraLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.TakePicture()
    ) { success ->
        if (success && photoUri != null) {
            val bitmap = if (Build.VERSION.SDK_INT < 28) {
                @Suppress("DEPRECATION")
                MediaStore.Images.Media.getBitmap(context.contentResolver, photoUri)
            } else {
                val source = ImageDecoder.createSource(context.contentResolver, photoUri!!)
                ImageDecoder.decodeBitmap(source)
            }
            viewModel.imageBitmap.value = bitmap
        }
    }


// Dialog to choose source
    val showPickerDialog = remember { mutableStateOf(false) }
    Box(
        modifier = Modifier
            .fillMaxSize()
            .imePadding() // pushes content above the keyboard
    ) {

        Scaffold(
            topBar = {
                CenterAlignedTopAppBar(
                    title = {
                        Text(
                            text = if (isEditMode) stringResource(id = R.string.edit_a_part).capitalizeFirstChar()
                            else stringResource(id = R.string.add_a_game).capitalizeFirstChar(),
                            style = typography.redAddRoomTitle
                        )
                    },
                    navigationIcon = {
                        IconButton(onClick = { navController.popBackStack() }) {
                            Icon(
                                imageVector = Icons.Default.Close,
                                contentDescription = "Close",
                                tint = AppColor.PrimaryRed,
                                modifier = Modifier.size(40.dp) // ✅ makes icon 40x40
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
                    CircularProgressIndicator(modifier = Modifier.align(Alignment.CenterHorizontally),  color = Color(0xFF980722))
                }

                error?.let {
                    Text(it, color = Color.Red, fontWeight = FontWeight.Bold)
                }

                // Game Result
                Text(
                    stringResource(id = R.string.escape_game_successful).capitalizeFirstChar(),
                    style = typography.headerAddRoom
                )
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
                        Text(stringResource(id = R.string.yes).capitalizeFirstChar())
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
                        Text(stringResource(id = R.string.no).capitalizeFirstChar())
                    }
                }

                if (!isEditMode){
                    // Room
                    Text(
                        stringResource(id = R.string.room).capitalizeFirstChar(),
                        style = typography.headerAddRoom
                    )
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(56.dp)
                            .clip(RoundedCornerShape(percent = 50))
                            .background(AppColor.offWhite)
                            .clickable { showRoomSearch.value = true }
                            .padding(horizontal = 16.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text(
                            text = selectedRoomName.value.ifBlank {
                                stringResource(id = R.string.find_a_room).capitalizeFirstChar()
                            },
                            style = typography.txtAddRoomPlaceholder,
                            color = if (selectedRoomName.value.isBlank()) Color.Gray else Color.Black
                        )
                    }

                    if (showRoomSearch.value) {
                        Dialog(
                            onDismissRequest = {
                                viewModel.clearSearchState()
                                showRoomSearch.value = false
                            },
                            properties = DialogProperties(usePlatformDefaultWidth = false) // 👈 important
                        ) {
                            Surface(
                                modifier = Modifier.fillMaxSize(),      // 👈 full screen
                                shape = RectangleShape,                 // 👈 no rounding
                                color = Color.White                     // 👈 white background like iOS
                            ) {
                                RoomSearchScreen(
                                    onDismiss = {
                                        viewModel.clearSearchState()
                                        showRoomSearch.value = false
                                    },
                                    onRoomSelected = { selectedRoom ->
                                        viewModel.roomId.value = selectedRoom.id
                                        selectedRoomName.value = selectedRoom.name.orEmpty()
                                        viewModel.clearSearchState()
                                        showRoomSearch.value = false
                                    }
                                )
                            }
                        }
                    }
                }

                // Time
                Text(
                    stringResource(id = R.string.time).capitalizeFirstChar(),
                    style = typography.headerAddRoom
                )
                OutlinedTextField(
                    value = time,
                    onValueChange = { if (it.all(Char::isDigit)) viewModel.duration.value = it },
                    placeholder = {
                        Text(
                            stringResource(id = R.string.indicate_your_time_min).capitalizeFirstChar(),
                            style = typography.txtAddRoomPlaceholder
                        )
                    }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(
                            color = AppColor.offWhite,
                            shape = RoundedCornerShape(percent = 50)
                        ), // ✅ off-white
                    shape = RoundedCornerShape(percent = 50),
                    colors = TextFieldDefaults.outlinedTextFieldColors(
                        containerColor = Color.Transparent,
                        unfocusedBorderColor = Color.Transparent,
                        focusedBorderColor = Color.Transparent,
                        disabledBorderColor = Color.Transparent
                    )

                )

                // Date
                Text(
                    stringResource(id = R.string.date).capitalizeFirstChar(),
                    style = typography.headerAddRoom
                )
                OutlinedTextField(
                    value = date,
                    onValueChange = {},
                    readOnly = true,
                    placeholder = { Text(stringResource(id = R.string.date_format), style = typography.txtAddRoomPlaceholder) },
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
                        .background(
                            color = AppColor.offWhite,
                            shape = RoundedCornerShape(percent = 50)
                        ), // ✅ off-white
                    shape = RoundedCornerShape(percent = 50),
                    colors = TextFieldDefaults.outlinedTextFieldColors(
                        containerColor = Color.Transparent,
                        unfocusedBorderColor = Color.Transparent,
                        focusedBorderColor = Color.Transparent,
                        disabledBorderColor = Color.Transparent
                    )
                )

                // Rating
                Text(
                    stringResource(id = R.string.your_opinion).capitalizeFirstChar(),
                    style = typography.headerAddRoom
                )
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
                        .clip(RoundedCornerShape(16.dp))
                        .background(Color.Gray.copy(alpha = 0.3f))
                ) {
                    when {
                        imageBitmap != null -> {
                            Image(
                                bitmap = imageBitmap!!.asImageBitmap(),
                                contentDescription = "Selected image",
                                contentScale = ContentScale.Crop,
                                modifier = Modifier
                                    .fillMaxSize()
                                    .clickable {
                                        if (imageBitmap != null || imageUrl.isNotBlank()) {
                                            showPreview.value = true
                                        }
                                    }
                            )
                        }
                        imageUrl.isNotBlank() -> {
                            AsyncImage(
                                model = imageUrl.ensureMediaUrlPostfix(mediaUrlPostfix),
                                contentDescription = "Selected image",
                                contentScale = ContentScale.Crop,
                                modifier = Modifier
                                    .fillMaxSize()
                                    .clickable {
                                        if (imageBitmap != null || imageUrl.isNotBlank()) {
                                            showPreview.value = true
                                        }
                                    }
                            )
                        }
                    }

                    IconButton(
                        onClick = { showPickerDialog.value = true },
                        modifier = Modifier.align(Alignment.Center)
                    ) {
                        Icon(
                            imageVector = Icons.Default.AddAPhoto,
                            contentDescription = "Add photo",
                            tint = Color.White,
                            modifier = Modifier.size(48.dp)
                        )
                    }
                }
                if (isEditMode){
                    roomPlayed?.let {
                        RoomItem(
                            item = RoomMapper.fromItem1(it),
                            userLocation = LocationManager.lastLocation,
                            navController = navController
                        )
                    }
                }
                // Teammates
                Text(
                    stringResource(id = R.string.teammates).capitalizeFirstChar(),
                    style = typography.headerAddRoom
                )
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
                        singleLine = true, // ✅ Prevent multi-line input
                        keyboardOptions = KeyboardOptions.Default.copy(
                            imeAction = ImeAction.Done // ✅ Show "Done" instead of newline
                        ),
                        keyboardActions = KeyboardActions (
                            onDone = {
                                if (localTeammate.isNotBlank()) {
                                    viewModel.teammates.value = teammates + localTeammate
                                    localTeammate = "" // ✅ Clear field after adding
                                }
                            }
                        ),
                        modifier = Modifier
                            .weight(1f) // ✅ Take remaining width, leave space for icon
                            .background(
                                color = AppColor.offWhite,
                                shape = RoundedCornerShape(percent = 50)
                            ),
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
                                Icon(
                                    Icons.Default.Person,
                                    contentDescription = "Teammate",
                                    tint = Color(0xFF7A0F00)
                                )
                                Spacer(modifier = Modifier.width(8.dp))
                                Text(name, fontWeight = FontWeight.Medium)
                            }
                            IconButton(onClick = {
                                viewModel.teammates.value =
                                    teammates.toMutableList().apply { removeAt(index) }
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
                    enabled = isSubmitEnabled, // ✅ Enable/disable based on form validation
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(50.dp),
                    shape = RoundedCornerShape(8.dp),
                    colors = ButtonDefaults.buttonColors(
                        AppColor.PrimaryRed
                    )
                ) {
                    Text(
                        text = if (isEditMode)
                            stringResource(id = R.string.modify).capitalizeFirstChar()
                        else
                            stringResource(id = R.string.submit).capitalizeFirstChar(),
                        style = typography.addRoomButtonTitle,
                        color = Color.White
                    )
                }


                // Cancel Button
                if (!isEditMode) {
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
                } else {
                    // Delete Button

                    OutlinedButton(
                        onClick = {
                            showDeleteConfirmation.value = true // 👈 Show the dialog first
                        },
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(50.dp),
                        shape = RoundedCornerShape(8.dp),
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
            if (showDeleteConfirmation.value) {
                AlertDialog(
                    onDismissRequest = { showDeleteConfirmation.value = false },
                    title = { Text(stringResource(id = R.string.delete).capitalizeFirstChar()) },
                    text = { Text(stringResource(id = R.string.delete_room_confirmation)) },
                    confirmButton = {
                        TextButton(
                            onClick = {
                                showDeleteConfirmation.value = false
                                roomPlayed?.ID.toString()?.let { viewModel.deleteRoom(it) }
                            }
                        ) {
                            Text(stringResource(id = R.string.delete).capitalizeFirstChar(), color = Color.Red)
                        }
                    },
                    dismissButton = {
                        TextButton(onClick = { showDeleteConfirmation.value = false }) {
                            Text(stringResource(id = R.string.cancel).capitalizeFirstChar())
                        }
                    }
                )
            }
            if (showPreview.value) {
                ImagePreviewDialog(
                    imageBitmap = imageBitmap,
                    imageUrl = imageUrl.ensureMediaUrlPostfix(mediaUrlPostfix),
                    onDismissRequest = { showPreview.value = false }
                )
            }
            if (showPickerDialog.value) {
                AlertDialog(
                    onDismissRequest = { showPickerDialog.value = false },
                    title = { Text(stringResource(id = R.string.selectImage)) },
                    confirmButton = {
                        TextButton(onClick = {
                            showPickerDialog.value = false
                            galleryLauncher.launch("image/*")
                        }) {
                            Text(stringResource(id = R.string.gallery))
                        }
                    },
                    dismissButton = {
                        TextButton(onClick = {
                            showPickerDialog.value = false
                            val uri = createImageUri(context)
                            photoUri = uri
                            if (uri != null) {
                                cameraLauncher.launch(uri) // ✅ pass URI here
                            }
                        }) {
                            Text(stringResource(id = R.string.camera))
                        }

                    }
                )
            }
        }
        GlobalLoader(isVisible = isLoading)
    }

}

fun String.ensureMediaUrlPostfix(postfix: String): String {
    return if (this.contains(postfix)) this else this + postfix
}

@Composable
fun ImagePreviewDialog(
    imageBitmap: Bitmap? = null,
    imageUrl: String? = null,
    onDismissRequest: () -> Unit
) {
    Dialog(
        onDismissRequest = onDismissRequest,
        properties = DialogProperties(usePlatformDefaultWidth = false) // 💡 Forces fullscreen!
    ) {
        // No surface padding or shape: this takes over the full screen
        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(AppColor.PrimaryRed) // App-colored background
        ) {
            ImagePreviewScreen(
                imageBitmap = imageBitmap,
                imageUrl = imageUrl,
                onDismiss = onDismissRequest
            )
        }
    }
}
