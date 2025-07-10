package com.myescape.core.theme

import androidx.compose.material3.Typography
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.sp
import com.myescape.R

val SourceSansPro = FontFamily(
    Font(R.font.sourcesanspro_extralight, FontWeight.ExtraLight),
    Font(R.font.sourcesanspro_regular, FontWeight.Normal),
    Font(R.font.sourcesanspro_semibold, FontWeight.SemiBold),
    Font(R.font.sourcesanspro_bold, FontWeight.Bold),
    Font(R.font.sourcesanspro_black, FontWeight.Black)
)
data class CustomTypography(
    val loginHeader: TextStyle,
    val homeHeader: TextStyle,
    val homeSectionHeader: TextStyle,
    val loginSubheader: TextStyle,
    val deleteAccount: TextStyle,
    val underlinePlain: TextStyle,
    val underlineLarge: TextStyle,
    val statsHeaderBold: TextStyle,
    val statsTitleBold: TextStyle,
    val statsHeaderNormal: TextStyle,
    val statsValueNormal: TextStyle,
    val statsPercentageLabel: TextStyle,
    val statsPercentageSubLabel: TextStyle,
    val historyHeader: TextStyle,
    val historySubheader: TextStyle,
    val redAddRoomTitle: TextStyle,
    val txtAddRoomPlaceholder: TextStyle,
    val headerAddRoom: TextStyle,
    val addRoomButtonTitle: TextStyle,
)
// Optional helper to keep styles clean
private fun TextStyle.withFont() = this.copy(fontFamily = SourceSansPro)

val MyEscapeTypoGraphy = Typography(
    displayLarge = TextStyle(fontSize = 26.sp, fontWeight = FontWeight.Bold).withFont(),
    displayMedium = TextStyle(fontSize = 45.sp, fontWeight = FontWeight.Normal).withFont(),
    displaySmall = TextStyle(fontSize = 36.sp, fontWeight = FontWeight.Normal).withFont(),

    headlineLarge = TextStyle(fontSize = 32.sp, fontWeight = FontWeight.Normal).withFont(),
    headlineMedium = TextStyle(fontSize = 28.sp, fontWeight = FontWeight.Normal).withFont(),
    headlineSmall = TextStyle(fontSize = 24.sp, fontWeight = FontWeight.Normal).withFont(),

    titleLarge = TextStyle(fontSize = 18.sp, fontWeight = FontWeight.SemiBold).withFont(),
    titleMedium = TextStyle(fontSize = 16.sp, fontWeight = FontWeight.Medium).withFont(),
    titleSmall = TextStyle(fontSize = 14.sp, fontWeight = FontWeight.Medium).withFont(),

    bodyLarge = TextStyle(fontSize = 16.sp, fontWeight = FontWeight.Normal).withFont(),
    bodyMedium = TextStyle(fontSize = 14.sp, fontWeight = FontWeight.Normal).withFont(),
    bodySmall = TextStyle(fontSize = 12.sp, fontWeight = FontWeight.Normal).withFont(),

    labelLarge = TextStyle(fontSize = 14.sp, fontWeight = FontWeight.Medium).withFont(),
    labelMedium = TextStyle(fontSize = 12.sp, fontWeight = FontWeight.Medium).withFont(),
    labelSmall = TextStyle(fontSize = 11.sp, fontWeight = FontWeight.Medium).withFont(),

)
@Composable
fun fontScaleFactor(): Float {
    val configuration = LocalConfiguration.current
    val context = LocalContext.current
    val fontScale = context.resources.configuration.fontScale
    val screenWidth = configuration.screenWidthDp

    // Adjust this logic as needed
    return when {
        screenWidth >= 400 -> 1.0f * fontScale // Good width
        screenWidth >= 360 -> 0.9f * fontScale
        else -> 0.8f * fontScale // Narrower phones
    }
}

@Composable
fun adaptiveTypography(): CustomTypography {
    val scale = fontScaleFactor()

    return CustomTypography(
        loginHeader = baseStyle(27.sp, FontWeight.SemiBold, scale),
        homeHeader = baseStyle(28.sp, FontWeight.Bold, scale),
        homeSectionHeader = baseStyle(22.sp, FontWeight.Bold, scale),
        loginSubheader = baseStyle(16.sp, FontWeight.SemiBold, scale),
        deleteAccount = baseStyle(16.sp, FontWeight.SemiBold, scale),
        underlinePlain = baseStyle(16.sp, FontWeight.Medium, scale).copy(
            color = Color.Red,
            textDecoration = TextDecoration.Underline
        ),
        underlineLarge = baseStyle(16.sp, FontWeight.Medium, scale).copy(
            color = Color.Red,
            textDecoration = TextDecoration.Underline
        ),
        statsHeaderBold = baseStyle(17.sp, FontWeight.SemiBold, scale).copy(color = Color.White),
        statsTitleBold = baseStyle(
            20.sp,
            FontWeight.SemiBold,
            scale
        ).copy(color = AppColor.textDark),
        statsHeaderNormal = baseStyle(17.sp, FontWeight.Normal, scale).copy(color = Color.White),
        statsValueNormal = baseStyle(17.sp, FontWeight.Normal, scale).copy(color = Color.White),
        statsPercentageLabel = baseStyle(30.sp, FontWeight.Bold, scale).copy(color = Color.White),
        statsPercentageSubLabel = baseStyle(
            13.sp,
            FontWeight.Normal,
            scale
        ).copy(color = Color.White),
        historyHeader = baseStyle(
            20.sp,
            FontWeight.SemiBold,
            scale
        ).copy(color = AppColor.textDark),
        historySubheader = baseStyle(
            16.sp,
            FontWeight.Normal,
            scale
        ).copy(color = AppColor.textLight),
        headerAddRoom = baseStyle(18.sp, FontWeight.Black, scale).copy(color = AppColor.PrimaryRed),
        txtAddRoomPlaceholder = baseStyle(16.sp, FontWeight.Black, scale).copy(
            color = Color(
                0xFF7E8389
            )
        ),
        redAddRoomTitle = baseStyle(24.sp, FontWeight.SemiBold, scale).copy(color = Color.Black),
        addRoomButtonTitle = baseStyle(20.sp, FontWeight.SemiBold, scale).copy(color = AppColor.PrimaryRed),
    )
}
fun baseStyle(fontSize: TextUnit, weight: FontWeight, scale: Float) = TextStyle(
    fontFamily = SourceSansPro,
    fontWeight = weight,
    fontSize = (fontSize.value * scale).sp
)