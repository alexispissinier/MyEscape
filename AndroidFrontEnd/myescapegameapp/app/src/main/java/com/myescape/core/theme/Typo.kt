package com.myescape.core.theme

import androidx.compose.material3.Typography
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.sp
import com.myescape.R

val SourceSansPro = FontFamily(
    Font(R.font.sourcesanspro_extralight, FontWeight.ExtraLight),
    Font(R.font.sourcesanspro_regular, FontWeight.Normal),
    Font(R.font.sourcesanspro_semibold, FontWeight.SemiBold),
    Font(R.font.sourcesanspro_bold, FontWeight.Bold),
    Font(R.font.sourcesanspro_black, FontWeight.Black)
)
object CustomTypography {
    val loginHeader = TextStyle(
        fontFamily = SourceSansPro,
        fontWeight = FontWeight.SemiBold,
        fontSize = 27.sp
    )
    val homeHeader = TextStyle(
        fontFamily = SourceSansPro,
        fontWeight = FontWeight.Bold,
        fontSize = 28.sp
    )

    val homeSectionHeader = TextStyle(
        fontFamily = SourceSansPro,
        fontWeight = FontWeight.Bold,
        fontSize = 22.sp
    )
    val loginSubheader = TextStyle(
        fontFamily = SourceSansPro,
        fontWeight = FontWeight.SemiBold,
        fontSize = 16.sp
    )

    val deleteAccount = TextStyle(
        fontFamily = SourceSansPro,
        fontWeight = FontWeight.SemiBold,
        fontSize = 16.sp
    )

    val underlinePlain = TextStyle(
        color = Color.Red,
        fontSize = 16.sp,
        fontWeight = FontWeight.Medium,
        textDecoration = TextDecoration.Underline
    )

    val underlineLarge = TextStyle(
        color = Color.Red,
        fontSize = 16.sp,
        fontWeight = FontWeight.Medium,
        textDecoration = TextDecoration.Underline
    )
}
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
