package com.myescape.domain.models

data class EscapeRoomItem(
    val id: String,
    val name: String?,
    val imageUrl: String?,
    val companyName: String?,
    val latitude: Double?, // not available yet, but reserving
    val longitude: Double?,
    val minPlayers: Int?,
    val maxPlayers: Int?,
    val difficulty: String?,
    val isAdaptableDifficulty: Boolean?,
    val duration: Int?,
    val minAge: Int?,
    val fouille: Int?,
    val manipulation: Int?,
    val reflexion: Int?,
    val price: String?, // from "30€ - 38€"
    val priceMax: Double?, // optional parsed
    val numberOfRating: Int?,
    val rating: Double?, // still nullable
    val themeList: List<String>,
    val languageList: List<String>,
    val address: String?,
    val description: String?,
    val company: EscapeRoomCompany? = null,
    val status: String?,
)


data class EscapeRoomCompany(
    val id: String,
    val companyName: String?,
    val status: String?, // not in query but reserved
    val description: String?, // not in query but reserved
    val phone: String?, // not in query
    val websiteURL: String?,
    val instagramURL: String?,
    val facebookURL: String?,
    val tripadvisorURL: String?,
    val youtubeURL: String?,
    val twitterURL: String?,
    val imageUrl: String?,
    val rooms: List<EscapeRoomItem>
)
