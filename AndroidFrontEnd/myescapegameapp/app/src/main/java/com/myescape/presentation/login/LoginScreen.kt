package com.myescape.presentation.login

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
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavController
import com.myescape.presentation.auth.AuthViewModel
import com.myescape.core.navigation.Routes
import com.myescape.R
import com.myescape.core.theme.CustomTypography
import com.myescape.core.theme.adaptiveTypography

@Composable
fun LoginScreen(
    navController: NavController,
    viewModel: AuthViewModel = hiltViewModel()
) {
    val context = LocalContext.current
    val typography = adaptiveTypography()

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(
                brush = Brush.verticalGradient(
                    colors = listOf(
                        Color(0xFF7B0D04),
                        Color.Black
                    )
                )
            )
    ) {
        // Top content (Image and Texts)
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(horizontal = 24.dp)
                .padding(bottom = 150.dp), // add padding to avoid overlap with bottom buttons
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.Start
        ) {
            Image(
                painter = painterResource(id = R.drawable.loginimage),
                contentDescription = "loginImage"
            )

            Spacer(modifier = Modifier.height(60.dp))

            Text(
                text = "Toutes les salles d’escape game dans votre poche !",
                style = typography.loginHeader,
                color = Color.White,
                textAlign = TextAlign.Start,
                modifier = Modifier.fillMaxWidth()
            )

            Spacer(modifier = Modifier.height(12.dp))

            Text(
                text = "Trouvez en un clic votre prochaine salle d'escape game puis enregistrez et partagez vos scores avec vos amis.",
                style = typography.loginSubheader,
                color = Color.White,
                textAlign = TextAlign.Start,
                modifier = Modifier.fillMaxWidth()
            )
        }

        // Bottom buttons
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .align(Alignment.BottomCenter)
                .padding(horizontal = 24.dp, vertical = 40.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Button(
                onClick = {
                    viewModel.login(
                        context = context,
                        onSuccess = {
                            navController.navigate(Routes.TabBar) {
                                popUpTo(Routes.Login) { inclusive = true }
                            }
                        },
                        onFailure = { dialog ->
                            dialog.show()
                        }
                    )
                },
                colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF7B0D04)),
                shape = RoundedCornerShape(4.dp),
                modifier = Modifier
                    .fillMaxWidth()
                    .height(50.dp)
            ) {
                Text(
                    text = "Continuer",
                    fontSize = 18.sp,
                    fontWeight = FontWeight.SemiBold,
                    color = Color.White
                )
            }

            TextButton(
                onClick = {
                    viewModel.enableGuestMode()
                    navController.navigate(Routes.TabBar) {
                        popUpTo(Routes.Login) { inclusive = true }
                    }
                }
            ) {
                Text(
                    text = "Parcourir en tant qu’invité",
                    fontSize = 16.sp,
                    fontWeight = FontWeight.Medium,
                    color = Color.White
                )
            }
        }
    }
}
