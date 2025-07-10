package com.myescape.core.theme

import androidx.compose.ui.graphics.Color

object AppColor {
    val PrimaryRed = Color(0xFF980722)
    val offWhite = Color(0xFFEEEEEE)
    val PrimaryPink = Color(0xFFFCDDEC)
    val ChartEasy = Color(0xFFF1A2A2)
    val ChartMedium = Color(0xFFDA9E50)
    val ChartHard = Color(0xFF7B0D04)
    val ChartExpert = Color(0xFF7B0D04)
    var textDark = Color(0xFF2C3A4B)
    var textLight = Color(0xFF384247)
    val searchBarBg = Color(0xFFF2F2F2)
    val homeTitle = Color(0xFF2C3A4B)
    val homeSectionTitle = Color(0xFF424242)
    val PrimaryVariant = Color(0xFF3700B3)
    val Secondary = Color(0xFF03DAC6)
    val Background = Color(0xFFFFFFFF)
    val Surface = Color(0xFFFFFFFF)
    val Error = Color(0xFFB00020)
    val OnPrimary = Color.White
    val OnSecondary = Color.Black
    val OnBackground = Color.Black
    val OnSurface = Color.Black
    val OnError = Color.White

    fun getRandomAppRedColor(index: Int): Color { // Return type is now Compose's Color
        val arrColorCode = arrayOf("EF9292", "FF8BA1", "7B0D04")
        return hexStringToComposeColor(arrColorCode[index % 3])
    }

    // This utility function converts a hex string to androidx.compose.ui.graphics.Color
    fun hexStringToComposeColor(hexStr: String): Color {
        // Compose's Color constructor takes RGBA components as Floats (0.0 to 1.0)
        // or an ARGB long, but for simplicity, we can parse it as an Int first
        // and then convert that Int to a Compose Color.
        val colorInt = android.graphics.Color.parseColor("#$hexStr")

        // Use the primary constructor of androidx.compose.ui.graphics.Color
        // It takes an ARGB Int value.
        return Color(colorInt)
    }
}