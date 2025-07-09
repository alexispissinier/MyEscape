package com.myescape.presentation.company
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.CameraAlt
import androidx.compose.material.icons.filled.Facebook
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
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import com.myescape.R
import com.myescape.core.util.LocationManager
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.search.mapbase.RoomMapView
import kotlin.math.log
import com.myescape.core.theme.adaptiveTypography

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CompanyDetail(
    navController: NavController,
    // ViewModel is passed as a dependency, Hilt will provide it
    viewModel: CompanyDetailViewModel = hiltViewModel()
) {
    val scrollState = rememberScrollState()
    val context = LocalContext.current
    val companyDetail by viewModel.companyDetail.collectAsState()

    LaunchedEffect(company.id) {
        viewModel.loadCompanyDetail(company.id)
    }

    val typography = adaptiveTypography()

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

        content = { padding ->
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .verticalScroll(scrollState)
                    .padding(padding)
                    .padding(16.dp)
            ) {
                // Header
                Row(
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Image(
                        painter = painterResource(id = R.drawable.loginimage),
                        contentDescription = "Logo",
                        modifier = Modifier
                            .size(64.dp)
                            .clip(RoundedCornerShape(8.dp))
                    )
                    Spacer(modifier = Modifier.width(12.dp))
                    Text("Nobody", fontSize = 24.sp, fontWeight = FontWeight.Bold)
                }

                Spacer(modifier = Modifier.height(8.dp))

                // Social + Website
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    detail.websiteURL?.takeIf { it.isNotBlank() }?.let { url ->
                        TextButton(onClick = { openUrl(context, url) }) {
                            Text(text = "Visit Site", style = typography.underlinePlain)
                        }
                    }
                    IconButton(onClick = { /* Instagram */ }) {
                        Icon(
                            Icons.Default.CameraAlt,
                            contentDescription = "Instagram",
                            tint = Color.Red
                        )
                    }
                    IconButton(onClick = { /* Facebook */ }) {
                        Icon(
                            Icons.Default.Facebook,
                            contentDescription = "Facebook",
                            tint = Color.Red
                        )
                    }
                }

                Spacer(modifier = Modifier.height(8.dp))

                // Map placeholder
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(180.dp)
                        .background(Color.LightGray, RoundedCornerShape(8.dp)),
                    contentAlignment = Alignment.Center
                ) {
                    CircularProgressIndicator(color = Color.Red)
                }

                Spacer(modifier = Modifier.height(8.dp))

                // Address and phone
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Icon(Icons.Default.LocationOn, tint = Color.Red, contentDescription = null)
                    Text(
                        "2 rue Gioffredo, 06000 Nice",
                        color = Color.Red,
                        modifier = Modifier.clickable { })
                }

                Spacer(modifier = Modifier.height(4.dp))

                Row(verticalAlignment = Alignment.CenterVertically) {
                    Icon(Icons.Default.Phone, tint = Color.Red, contentDescription = null)
                    Text("+33 7 69 84 96 26", color = Color.Red, modifier = Modifier.clickable { })
                }

                Spacer(modifier = Modifier.height(16.dp))

                // About section
                Text("About", fontWeight = FontWeight.Bold, fontSize = 20.sp)
                Text(
                    "Nobody est une enseigne d'escape game ouverte en août 2020 à Nice (Alpes-Maritimes) qui propose 2 salles d'escape game : La Faille Dimensionnelle et Les Profondeurs du Temps.",
                    fontSize = 16.sp
                )

                Spacer(modifier = Modifier.height(16.dp))

                // All Rooms section
                Text("All rooms", fontWeight = FontWeight.Bold, fontSize = 20.sp)

                Spacer(modifier = Modifier.height(8.dp))

                RoomItem(
                    title = "La Faille Dimensionnelle",
                    genre = "Science-Fiction",
                    difficulty = "Hard",
                    distance = "3.2km"
                )

                RoomItem(
                    title = "Les Profondeurs du Temps",
                    genre = "Science-Fiction",
                    difficulty = "Hard",
                    distance = "3.2km"
                )
            }
        }
    )
}


@Composable
fun RoomItem(
    title: String,
    genre: String,
    difficulty: String,
    distance: String
) {
    Card(
        shape = RoundedCornerShape(12.dp),
        elevation = CardDefaults.cardElevation(defaultElevation = 0.dp), // No shadow
        colors = CardDefaults.cardColors(containerColor = Color.Transparent), // Clear background
        modifier = Modifier
            .fillMaxWidth()
            .height(100.dp) // Increased height
            .padding(vertical = 6.dp)
    ) {
        Row(
            modifier = Modifier
                .fillMaxSize()
                .padding(12.dp)
        ) {
            Image(
                painter = painterResource(id = R.drawable.loginimage), // Replace with your actual image source
                contentDescription = null,
                contentScale = ContentScale.Crop,
                modifier = Modifier
                    .size(76.dp)
                    .clip(RoundedCornerShape(8.dp))
            )

            Spacer(modifier = Modifier.width(12.dp))

            Column(
                modifier = Modifier
                    .weight(1f)
                    .align(Alignment.CenterVertically)
            ) {
                Text(
                    text = title,
                    fontWeight = FontWeight.Bold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(genre, color = Color.Gray, fontSize = 13.sp)
                Text(difficulty, color = Color.Gray, fontSize = 13.sp)
            }

            Column(
                horizontalAlignment = Alignment.End,
                verticalArrangement = Arrangement.SpaceBetween,
                modifier = Modifier.align(Alignment.CenterVertically)
            ) {
                Row {
                    repeat(5) {
                        Icon(
                            imageVector = Icons.Default.StarBorder, // Change to your star icon
                            contentDescription = null,
                            tint = Color(0xFF7B0D04),
                            modifier = Modifier.size(16.dp)
                        )
                    }
                }
                Text(distance, fontSize = 12.sp, color = Color.Gray)
            }
        }
    }
}
