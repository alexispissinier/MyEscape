package com.myescape.presentation.profile


import android.net.Uri
import androidx.compose.foundation.Image
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.automirrored.filled.Logout
import androidx.compose.material.icons.filled.ChevronRight
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.Security
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import coil.compose.rememberAsyncImagePainter
import com.myescape.R
import com.myescape.core.navigation.Route
import com.myescape.core.theme.AppColor
import com.myescape.core.theme.MyEscapeTypoGraphy
import com.myescape.core.util.GlobalLoader
import com.myescape.core.util.ProfileUtility
import com.myescape.presentation.auth.AuthRepository
import com.myescape.presentation.auth.AuthViewModel


@OptIn(ExperimentalMaterial3Api::class)

@Composable
fun ProfileScreen(navController: NavController, viewModel: ProfileViewModel = hiltViewModel(), authModel: AuthViewModel = hiltViewModel()) {
    val context = LocalContext.current
    var showLogoutDialog by remember { mutableStateOf(false) }
    var showDeleteUserDialog by remember { mutableStateOf(false) }


    val userInfo by viewModel.userInfo.collectAsState()

    val imageUrl = userInfo?.profilePicture?.let { picture ->
        if ("gravatar.com" in picture) {
            Uri.parse(picture).getQueryParameter("d")
        } else picture
    }

    val fallbackInitial = userInfo?.name
        ?.trim()
        ?.takeIf { it.isNotBlank() }
        ?.firstOrNull()
        ?.uppercaseChar()
        ?.toString() ?: "M"

    val nameText = userInfo?.name ?: "MyEscape Guest"
    val emailText = userInfo?.email ?: "guest@myescape.com"

    Scaffold(
        topBar = {
            TopAppBar(
                title = {
                    Text(
                        text = stringResource(id = R.string.my_profile),
                        style = MyEscapeTypoGraphy.displayLarge,
                        fontWeight = FontWeight.Bold
                    )
                },
                colors = TopAppBarDefaults.topAppBarColors(
                    containerColor = Color.White,
                    titleContentColor = Color.Black,
                    navigationIconContentColor = Color.Black,
                    actionIconContentColor = Color.Black
                ),
                navigationIcon = {
                    IconButton(onClick = { navController.popBackStack() }) {
                        Icon(
                            imageVector = Icons.AutoMirrored.Filled.ArrowBack,
                            contentDescription = "Back"
                        )
                    }
                },
            )
        },
        containerColor = Color.White
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .padding(horizontal = 24.dp)
        ) {
            // User Info
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(vertical = 16.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column(modifier = Modifier.weight(1f)) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(
                            text = stringResource(id = R.string.name_profile),
                            style = MyEscapeTypoGraphy.titleLarge,
                            color = Color.Gray
                        )
                        Spacer(modifier = Modifier.width(4.dp))
                        Text(
                            text = nameText,
                            style = MyEscapeTypoGraphy.titleMedium,
                            fontWeight = FontWeight.Bold
                        )
                    }
                    Spacer(modifier = Modifier.height(4.dp))
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(
                            text = "Email:",
                            style = MyEscapeTypoGraphy.titleLarge,
                            color = Color.Gray
                        )
                        Spacer(modifier = Modifier.width(2.dp))
                        Text(
                            text = emailText,
                            style = MyEscapeTypoGraphy.titleMedium,
                            fontWeight = FontWeight.Bold
                        )
                    }
                }

                // Profile Picture or Initial Circle
                if (imageUrl.isNullOrBlank()) {
                    Box(
                        modifier = Modifier
                            .size(80.dp)
                            .clip(CircleShape)
                            .background(AppColor.PrimaryRed),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = fallbackInitial,
                            color = Color.White,
                            fontWeight = FontWeight.Bold,
                            fontSize = 20.sp
                        )
                    }
                } else {
                    Image(
                        painter = rememberAsyncImagePainter(imageUrl),
                        contentDescription = "Profile Picture",
                        modifier = Modifier
                            .size(80.dp)
                            .clip(CircleShape)
                    )
                }
            }

            HorizontalDivider(color = Color(0xFFE0E0E0), thickness = 1.dp)
            Spacer(modifier = Modifier.height(8.dp))

            // Action buttons
            ProfileActionButton(
                icon = Icons.AutoMirrored.Filled.Logout,
                text = stringResource(id = R.string.logout),
                onClick = { showLogoutDialog = true }
            )
            ProfileActionButton(
                icon = Icons.Default.Security,
                text = stringResource(id = R.string.terms),
                onClick = { ProfileUtility.openTerms(context) }
            )
            ProfileActionButton(
                icon = Icons.Default.Info,
                text = stringResource(id = R.string.contact_us),
                onClick = { ProfileUtility.openContactUs(context) }
            )

            Spacer(modifier = Modifier.weight(1f))

            // Delete Account Row
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(vertical = 16.dp)
                    .clip(RoundedCornerShape(12.dp))
                    .clickable { showDeleteUserDialog = true  }
                    .padding(16.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Box(
                    modifier = Modifier
                        .size(56.dp)
                        .background(AppColor.PrimaryRed, shape = RoundedCornerShape(8.dp))
                        .padding(16.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = Icons.Default.Delete,
                        contentDescription = null,
                        tint = Color.White,
                        modifier = Modifier.size(24.dp)
                    )
                }

                Spacer(modifier = Modifier.width(12.dp))

                Text(
                    text = stringResource(id = R.string.delete_account),
                    color = AppColor.PrimaryRed,
                    style = MyEscapeTypoGraphy.titleLarge,
                )

                Spacer(modifier = Modifier.weight(1f))

                Icon(
                    imageVector = Icons.Default.ChevronRight,
                    contentDescription = null,
                    tint = AppColor.PrimaryRed
                )
            }
        }
    }

    // Logout Confirmation Dialog
    if (showLogoutDialog) {
        AlertDialog(
            onDismissRequest = { showLogoutDialog = false },
            title = { Text(stringResource(id = R.string.logout_confirm)) },
            text = { Text(stringResource(id = R.string.logout_confirm_message)) },
            confirmButton = {
                TextButton(onClick = {
                    showLogoutDialog = false
                    authModel.logout(
                        context = context,
                        onSuccess = {

                        },
                        onFailure = {

                        }
                    )
//                    helper.logout(context, onSuccess = {
//                        navController.navigate(Routes.Login) {
//                            popUpTo(0) { inclusive = true }
//                        }
//                    }, onFailure = {})
                }) {
                    Text(stringResource(id = R.string.yes))
                }
            },
            dismissButton = {
                TextButton(onClick = { showLogoutDialog = false }) {
                    Text(stringResource(id = R.string.no))
                }
            }
        )
    }

    // Delete user Confirmation Dialog
    if (showDeleteUserDialog) {
        AlertDialog(
            onDismissRequest = { showDeleteUserDialog = false },
            title = { Text(stringResource(id = R.string.delete_account)) },
            text = { Text(stringResource(id = R.string.delete_confirmation)) },
            confirmButton = {
                TextButton(onClick = {
                    showDeleteUserDialog = false
                    authModel.deleteUser()
                }) {
                    Text(stringResource(id = R.string.yes))
                }
            },
            dismissButton = {
                TextButton(onClick = { showDeleteUserDialog = false }) {
                    Text(stringResource(id = R.string.no))
                }
            }
        )
    }
    GlobalLoader(isVisible = authModel.isDeletingUser.value)

}



@Composable
fun ProfileActionButton(icon: ImageVector, text: String, onClick: () -> Unit) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onClick() }
            .padding(vertical = 8.dp)
            .clip(RoundedCornerShape(12.dp))
            .padding(4.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .background(
                    Color(0xFFFFEBEE),
                    shape = RoundedCornerShape(8.dp)
                ) // Light red tint background
                .padding(16.dp) // Padding around the icon
        ) {
            Icon(
                imageVector = icon,
                contentDescription = null,
                tint = Color(0xFFD32F2F),
                modifier = Modifier.size(32.dp)
            )
        }
        Spacer(modifier = Modifier.width(12.dp))
        Text(
            text = text,
            color = Color(0xFF263238),
            style = MyEscapeTypoGraphy.titleLarge,
        )
    }

}
