package com.myescape.domain.models

import com.google.gson.annotations.SerializedName

data class GameData(
    @SerializedName("ID")
    val id: String?,

    @SerializedName("KPIs")
    val kpis: KPIs?,

    @SerializedName("GraphByDate")
    val graphByDate: List<GraphByDate>?,

    @SerializedName("GraphByDifficulty")
    val graphByDifficulty: List<GraphByDifficulty>?


)

data class KPIs(
    @SerializedName("nbGame")
    val nbGame: Int?,

    @SerializedName("nbGameWin")
    val nbGameWin: Int?,

    @SerializedName("nbGameLost")
    val nbGameLost: Int?,

    @SerializedName("bestTime")
    val bestTime: Int?,

    @SerializedName("lastGameDate")
    val lastGameDate: String?,

    @SerializedName("sucessRate")
    val successRate: Int?, // Typo fixed: sucessRate -> successRate

    @SerializedName("totalTime")
    val totalTime: Int?,

    @SerializedName("nbCompany")
    val nbCompany: Int?,

    @SerializedName("city")
    val city: Int?,

    @SerializedName("favoriteTheme")
    val favoriteTheme: String?,

    @SerializedName("difficulty")
    val difficulty: String?,

    @SerializedName("winSerie")
    val winSerie: Int?,

    @SerializedName("currentWInSerie")
    val currentWinSerie: Int?, // Typo fixed: currentWInSerie -> currentWinSerie

    @SerializedName("nbTeammate")
    val nbTeammate: Int?,

    @SerializedName("nbDepartment")
    val nbDepartment: Int?,

    @SerializedName("territoryRate")
    val territoryRate: Int?
)

data class GraphByDate(
    @SerializedName("date")
    val date: String?,

    @SerializedName("nbPlayed")
    val nbPlayed: Int?,

    @SerializedName("nbPlayedWin")
    val nbPlayedWin: Int?,

    @SerializedName("nbPlayedLost")
    val nbPlayedLost: Int?
)

data class GraphByDifficulty(
    @SerializedName("Difficulty")
    val difficulty: String?,

    @SerializedName("nbPlayed")
    val nbPlayed: Int?
)
