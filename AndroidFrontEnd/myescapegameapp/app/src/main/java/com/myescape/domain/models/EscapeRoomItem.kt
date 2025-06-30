package com.myescape.domain.models

data class EscapeRoomItem(
    val id: String,
    val name: String,
    val imageUrl: String,
    val companyName: String,
    val latitude: Double,
    val longitude: Double,
    val minPlayers: Int,
    val difficulty: String,
    val priceMax: Double,
    val rating: Double?, // Nullable to support null from API
    val themeList: List<String>
)

