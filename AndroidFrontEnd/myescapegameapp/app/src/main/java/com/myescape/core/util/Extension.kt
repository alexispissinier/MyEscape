package com.myescape.core.util

import androidx.compose.ui.graphics.Color
import com.myescape.core.theme.AppColor

fun String.capitalizeFirstChar(): String {
    return this.replaceFirstChar {
        if (it.isLowerCase()) it.titlecase() else it.toString()
    }
}
enum class DifficultyEnum(val value: String) {
    Easy("1"),
    Medium("2"),
    Hard("3"),
    Expert("4");

    val displayTitle: String
        get() = when (this) {
            Easy -> "Easy"
            Medium -> "Medium"
            Hard -> "Hard"
            Expert -> "Expert"
        }

    val difficultyColor: Color
        get() = when (this) {
            Easy -> AppColor.ChartEasy
            Medium -> AppColor.ChartMedium
            Hard -> AppColor.ChartHard
            Expert -> Color.Black
        }

    companion object {
        fun fromValue(value: String): DifficultyEnum? {
            return entries.firstOrNull { it.value == value }
        }
    }
}