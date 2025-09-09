package com.myescape.domain.models

import com.google.gson.annotations.SerializedName

data class NearByResponse (
    @SerializedName("@odata.context")
    val odataContext: String?,

    @SerializedName("@odata.count")
    val odataCount: Int?,

    val value: List<NearbyRoomItem>
)


data class NearbyRoomItem(
    @SerializedName("ID")
    val id: String?,
    val companyID: String?,
    val latitude: String?,
    val longitude: String?,
    val RoomName: String?,
    val URLmedia: String?,
    val MinPlayers: Int?,
    val Difficulty: String?,
    val PriceMax: Double?,
    val AvgRating: Double?,
    val NbOfRating: Int?,
    val CompanyName: String?,
    val MinAge: Int?,
    val themes: List<RoomTheme>?
)

data class RoomTheme(
    val Theme: String?
)

// Function to convert NearbyRoomItem to EscapeRoomItem
fun NearbyRoomItem.toEscapeRoomItem(): EscapeRoomItem {
    return EscapeRoomItem(
        id = this.id.orEmpty(),
        name = this.RoomName.orEmpty(),
        imageUrl = this.URLmedia.orEmpty(),
        companyName = this.CompanyName.orEmpty(),
        latitude = this.latitude?.toDoubleOrNull() ?: 0.0,
        longitude = this.longitude?.toDoubleOrNull() ?: 0.0,
        minPlayers = this.MinPlayers ?: 0,
        difficulty = this.Difficulty.orEmpty(),
        priceMax = this.PriceMax ?: 0.0,
        rating = this.AvgRating,
        themeList = this.themes?.mapNotNull { it.Theme } ?: emptyList(),
        maxPlayers = 0,
        isAdaptableDifficulty = false,
        duration = 0,
        minAge = 0,
        fouille = 0,
        manipulation = 0,
        reflexion = 0,
        price = "",
        languageList = emptyList(),
        address = "",
        description = "",
        company = null,
        numberOfRating = this.NbOfRating,
        status = null
    )
}

