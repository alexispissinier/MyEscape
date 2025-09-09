package com.myescape.presentation.search.filters

import com.myescape.presentation.search.mapbase.AllRoomsRequest

object SearchQueryManager {

    data class QueryState(
        var searchTerm: String? = null,
        var minPlayers: Int? = null,
        var maxPrice: Int? = null,
        var minAge: Int? = null,
        var difficultyList: List<String> = emptyList(),
        var themeList: List<String> = emptyList()

    )
    var allThemeList: List<String> = emptyList() // must have all themes list a from homeViewModel api response
    var finalState = QueryState()
    var tempState = QueryState()

    private val selectFields = listOf(
        "ID", "latitude", "longitude", "RoomName", "CompanyName",
        "URLmedia", "Difficulty", "AvgRating", "NbOfRating",
        "themes", "companyID", "MinPlayers", "PriceMax", "MinAge"
    )

    // ---- Editing temporary state ----

    fun editSearchTerm(term: String?) {
        tempState.searchTerm = term?.takeIf { it.isNotBlank() }
    }

    fun editMinPlayers(min: Int?) {
        if (min == 0) {
            tempState.minPlayers = null
        }
        tempState.minPlayers = min
    }

    fun editMaxPrice(price: Int?) {
        if (price == 150) {
            tempState.maxPrice = null
        }
        tempState.maxPrice = price
    }

    fun editMinAge(age: Int?) {
        if (age == 0) {
            tempState.minAge = null
        }
        tempState.minAge = age
    }

    fun editThemeList(themes: List<String>) {
        tempState.themeList = themes
    }

    fun editThemeListToFinalFromHome(themes: List<String>) {
        tempState.themeList = themes
        finalState.themeList = themes
    }

    fun editDifficultyList(difficulties: List<String>) {
        tempState.difficultyList = difficulties
    }

    // ---- State actions ----

    fun applyChanges() {
        finalState = tempState.copy()
    }

    fun initialLoad() {
        tempState = finalState.copy()
    }

    fun resetTemp() {
        tempState = finalState.copy()
    }

    fun clearAll() {
        finalState = QueryState()
        tempState = QueryState()
    }

    // ---- Final query builder ----

    fun buildQueryMap(centerLat: Double, centerLng: Double): AllRoomsRequest {
        val filterConditions = mutableListOf<String>()

        tempState.minPlayers?.let {
            if (tempState.minPlayers != 0)
            filterConditions.add("MinPlayers ge $it")
        }

        tempState.maxPrice?.let {
            if (tempState.maxPrice != 150)
            filterConditions.add("PriceMax le $it")
        }

        tempState.minAge?.let {
            if (tempState.minAge != 0)
            filterConditions.add("MinAge le $it")
        }

        if (tempState.themeList.isNotEmpty()) {
            tempState.themeList.forEach { theme ->
                filterConditions.add("themes/any(t: t/Theme eq '$theme')")
            }
        }

        if (tempState.difficultyList.isNotEmpty()) {
            val difficultyExpr = tempState.difficultyList.joinToString(" or ") {
                "Difficulty eq '$it'"
            }
            filterConditions.add("($difficultyExpr)")
        }
        filterConditions.add("Status eq 'OPEN'")

        val filter = if (filterConditions.isNotEmpty()) {
            filterConditions.joinToString(" and ")
        } else null

        return AllRoomsRequest(
            skip = 0,
            top = 10000,
            count = true,
            orderby = "geo.distance(GPS, geography'POINT($centerLng $centerLat)') asc",
            filter = filter ?: "",
            search = "*",
            searchMode = "any"
        )
    }

    fun isFilterApplied(): Boolean {
        val state = finalState

        return when {
            !state.searchTerm.isNullOrBlank() -> true
            state.minPlayers != null && state.minPlayers != 0 -> true
            state.maxPrice != null && state.maxPrice != 150 -> true
            state.minAge != null && state.minAge != 0 -> true
            state.themeList.isNotEmpty() -> true
            state.difficultyList.isNotEmpty() -> true
            else -> false
        }
    }
}

