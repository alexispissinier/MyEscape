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
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.navigation.NavController
import com.myescape.core.util.ProfileUtility


@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun AddRoom(
    navController: NavController,
    modifier: Modifier = Modifier
) {
    var isSuccessful by remember { mutableStateOf<Boolean?>(null) }
    var room by remember { mutableStateOf("") }
    var time by remember { mutableStateOf("") }
    var date by remember { mutableStateOf("") }
    var rating by remember { mutableStateOf(0) }
    var teammateName by remember { mutableStateOf("") }
    val teammates = remember { mutableStateListOf<String>() }

    val context = LocalContext.current

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Add a part") },
                navigationIcon = {
                    IconButton(onClick = { navController.popBackStack() }) {
                        Icon(Icons.Default.Close, contentDescription = "Close")
                    }
                }
            )
        },
        modifier = Modifier
            .fillMaxSize()
            .background(Color.White) // Ensures full-screen white background
    ) { padding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .padding(16.dp) // Inner padding
                .verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            // Success Toggle
            Text("Escape Game successful?", fontWeight = FontWeight.Bold)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Button(
                    onClick = { isSuccessful = true },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (isSuccessful == true) Color(0xFF9B001B) else Color.Transparent,
                        contentColor = if (isSuccessful == true) Color.White else Color(0xFF9B001B)
                    ),
                    border = BorderStroke(1.dp, Color(0xFF9B001B))
                ) {
                    Text("Yes")
                }
                Button(
                    onClick = { isSuccessful = false },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (isSuccessful == false) Color(0xFF9B001B) else Color.Transparent,
                        contentColor = if (isSuccessful == false) Color.White else Color(0xFF9B001B)
                    ),
                    border = BorderStroke(1.dp, Color(0xFF9B001B))
                ) {
                    Text("No")
                }
            }

            // Room
            Text("Room", fontWeight = FontWeight.Bold)
            OutlinedTextField(
                value = room,
                onValueChange = { room = it },
                placeholder = { Text("Find a room") },
                modifier = Modifier.fillMaxWidth()
            )

            // Time
            Text("Time", fontWeight = FontWeight.Bold)
            OutlinedTextField(
                value = time,
                onValueChange = { if (it.all(Char::isDigit)) time = it },
                placeholder = { Text("Indicate your time (min)") },
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                modifier = Modifier.fillMaxWidth()
            )

            // Date
            Text("Date", fontWeight = FontWeight.Bold)
            OutlinedTextField(
                value = date,
                onValueChange = {},
                readOnly = true,
                placeholder = { Text("dd/mm/yyyy") },
                trailingIcon = {
                    IconButton(onClick = {
                        ProfileUtility.showDatePicker(context) { selectedDate ->
                            date = selectedDate
                        }
                    }) {
                        Icon(Icons.Default.DateRange, contentDescription = "Pick Date")
                    }
                },
                modifier = Modifier.fillMaxWidth()
            )

            // Rating
            Text("Your opinion", fontWeight = FontWeight.Bold)
            Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                repeat(5) { index ->
                    IconButton(onClick = { rating = index + 1 }) {
                        Icon(
                            imageVector = Icons.Default.Star,
                            contentDescription = "Star",
                            tint = if (index < rating) Color(0xFF7A0F00) else Color.LightGray
                        )
                    }
                }
            }

            // Image Picker Placeholder
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(180.dp)
                    .background(Color.Gray.copy(alpha = 0.3f), RoundedCornerShape(16.dp))
                    .clickable { /* Trigger image picker */ },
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
            Text("Teammate(s)", fontWeight = FontWeight.Bold)
            Row(verticalAlignment = Alignment.CenterVertically) {
                OutlinedTextField(
                    value = teammateName,
                    onValueChange = { teammateName = it },
                    placeholder = { Text("Teammate Name") },
                    modifier = Modifier.weight(1f)
                )
                IconButton(
                    onClick = {
                        if (teammateName.isNotBlank()) {
                            teammates.add(teammateName)
                            teammateName = ""
                        }
                    }
                ) {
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
                        IconButton(onClick = { teammates.removeAt(index) }) {
                            Icon(Icons.Default.Close, contentDescription = "Remove")
                        }
                    }
                }
            }

            // Submit Button
            Button(
                onClick = { /* TODO: Submit logic */ },
                modifier = Modifier.fillMaxWidth(),
                colors = ButtonDefaults.buttonColors(containerColor = Color(0xFFD08591))
            ) {
                Text("Submit")
            }

            // Cancel Button
            OutlinedButton(
                onClick = { navController.popBackStack() },
                modifier = Modifier.fillMaxWidth(),
                border = BorderStroke(1.dp, Color(0xFF9B001B))
            ) {
                Text("Cancel", color = Color(0xFF9B001B), fontWeight = FontWeight.Bold)
            }
        }
    }
}
