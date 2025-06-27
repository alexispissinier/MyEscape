package com.myescape.presentation.room

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.ArrowBackIosNew
import androidx.compose.material.icons.filled.CameraAlt
import androidx.compose.material.icons.filled.Facebook
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material.icons.filled.LocationOn
import androidx.compose.material.icons.filled.Phone
import androidx.compose.material.icons.filled.StarBorder
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import com.myescape.R
import com.myescape.core.navigation.Routes
import com.myescape.presentation.home.HomeViewModel

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RoomDetail(
    navController: NavController,
    // ViewModel is passed as a dependency, Hilt will provide it
    viewModel: RoomDetailViewModel = hiltViewModel()
) {

    val scrollState = rememberScrollState()

    Scaffold(
        topBar = {
            TopAppBar(
                title = {  },
                navigationIcon = {
                    IconButton(onClick = {
                        navController.popBackStack()
                    }) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back")
                    }
                }
            )
        },
    ) { padding ->
        Column(
            modifier = Modifier
                .padding(padding)
                .verticalScroll(scrollState)
                .padding(16.dp)
        ) {

            Text("La Faille Dimensionnelle", fontSize = 24.sp, fontWeight = FontWeight.Bold)
            TextButton(onClick = {
                navController.navigate(route = Routes.CompanyDetail)
            }) {
                Text(
                    text = "Nobody",
                    color = Color.Black,
                    fontSize = 24.sp,
                    fontWeight = FontWeight.Bold,
                    textDecoration = TextDecoration.Underline
                )
            }

            Row {
                TextButton(onClick = { /* Visit Site */ }) {
                    Text(
                        text = "Visit Site",
                        color = Color.Red,
                        fontSize = 16.sp,
                        fontWeight = FontWeight.Medium,
                        textDecoration = TextDecoration.Underline
                    )
                }
                IconButton(onClick = {}) {
                    Icon(Icons.Default.CameraAlt, contentDescription = "Instagram", tint = Color.Red)
                }
                IconButton(onClick = {}) {
                    Icon(Icons.Default.Facebook, contentDescription = "Facebook", tint = Color.Red)
                }
            }

            Row(verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Default.LocationOn, tint = Color.Red, contentDescription = null)
                Text("2 rue Gioffredo, 06000 Nice", color = Color.Red)
            }

            Spacer(Modifier.height(8.dp))

            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(180.dp)
                    .clip(RoundedCornerShape(8.dp))
            ) {
                Image(
                    painter = painterResource(id = R.drawable.loginimage),
                    contentDescription = null,
                    modifier = Modifier.fillMaxSize(),
                    contentScale = ContentScale.Crop
                )
                Column(modifier = Modifier.padding(8.dp)) {
                    GenreChip("Science-Fiction")
                    Spacer(Modifier.height(6.dp))
                    GenreChip("Hard")
                }
                IconButton(
                    onClick = {},
                    modifier = Modifier.align(Alignment.TopEnd)
                ) {
                    Icon(Icons.Default.FavoriteBorder, contentDescription = null, tint = Color.White)
                }
            }

            Spacer(Modifier.height(12.dp))

            // Info Chips
            Row(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                modifier = Modifier.fillMaxWidth()
            ) {
                InfoChip("60 min", Color(0xFF8B0013))
                InfoChip("2 Players", Color(0xFF8B0013))
                InfoChip("20€ - 39€", Color(0xFFFFB3B3))
                InfoChip("0 years min", Color(0xFFFFA6C9))
            }

            Spacer(Modifier.height(12.dp))

            // Languages
            Text("Available languages", fontWeight = FontWeight.Bold)
            Row {
                Image(
                    painter = painterResource(id = R.drawable.loginimage),
                    contentDescription = "French",
                    modifier = Modifier.size(24.dp)
                )
                Spacer(modifier = Modifier.width(8.dp))
                Image(
                    painter = painterResource(id = R.drawable.loginimage),
                    contentDescription = "English",
                    modifier = Modifier.size(24.dp)
                )
            }

            Spacer(Modifier.height(8.dp))

            // Reviews
            Row(verticalAlignment = Alignment.CenterVertically) {
                repeat(5) {
                    Icon(Icons.Default.StarBorder, contentDescription = null, tint = Color.Red)
                }
                Spacer(Modifier.width(8.dp))
                Text("0 Reviews")
            }

            Spacer(Modifier.height(16.dp))

            // Reserve Button
            Button(
                onClick = { /* Handle booking */ },
                modifier = Modifier
                    .fillMaxWidth()
                    .height(48.dp),
                colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF8B0013))
            ) {
                Text("Reserve", color = Color.White)
            }

            Spacer(Modifier.height(24.dp))

            // Description
            Text("Description", fontSize = 20.sp, fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(4.dp))
            Text(
                "Là où tout a commencé...Préparez-vous à être propulsés dans l'incroyable aventure Nobody à la recherche des mystères entourant Daniel et la faille temporelle.",
                fontSize = 16.sp
            )

            Spacer(modifier = Modifier.height(80.dp)) // Bottom padding
        }
    }
}

@Composable
fun GenreChip(text: String) {
    Surface(
        shape = RoundedCornerShape(16.dp),
        color = Color.White.copy(alpha = 0.85f),
        border = BorderStroke(1.dp, Color.LightGray),
        modifier = Modifier.padding(end = 4.dp)
    ) {
        Text(
            text,
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 4.dp),
            fontSize = 12.sp
        )
    }
}

@Composable
fun InfoChip(text: String, backgroundColor: Color) {
    Surface(
        shape = RoundedCornerShape(20.dp),
        color = backgroundColor
    ) {
        Text(
            text,
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp),
            color = Color.White,
            fontSize = 14.sp
        )
    }
}

