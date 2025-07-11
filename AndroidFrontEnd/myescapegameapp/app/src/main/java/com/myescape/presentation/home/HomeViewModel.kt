package com.myescape.presentation.home

import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.api.ApolloResponse
import com.myescape.R
import com.myescape.core.theme.AppColor
import com.myescape.core.util.AuthManager
import com.myescape.core.util.AuthUserInfo
import com.myescape.data.repositoryImpl.HomeRepository
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.graphql.GetThemeQuery
import com.myescape.presentation.ReusableComponents.ThemeItem
import com.myescape.presentation.favorite.FavoriteManager
import com.myescape.presentation.search.filters.SearchQueryManager
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject

/**
 * HiltViewModel annotation indicates that this ViewModel will be provided by Hilt.
 * It allows Hilt to inject dependencies into the ViewModel's constructor.
 */
@HiltViewModel
class HomeViewModel @Inject constructor(
    private val homeRepository: HomeRepository,
    private val favoriteManager: FavoriteManager// HomeRepository is injected by Hilt
) : ViewModel() {

    //Recommendation
    // MutableStateFlow to hold the loading state. True when data is being fetched, false otherwise.
    private val _isLoadingRecomendation = MutableStateFlow(false)
    // Expose isLoading as an immutable StateFlow for observing in the UI.
    val isLoadingRecomendation: StateFlow<Boolean> = _isLoadingRecomendation

    private val _recommendationsRoom = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    // Expose recommendations as an immutable StateFlow for observing in the UI.
    val recommendationsRoom get() = _recommendationsRoom.asStateFlow()//: StateFlow<List<EscapeRoomItem>?> = _recommendationsRoom

    //Recommendation
    // MutableStateFlow to hold the loading state. True when data is being fetched, false otherwise.
    private val _isLoadingTheme = MutableStateFlow(false)
    // Expose isLoading as an immutable StateFlow for observing in the UI.
    val isLoadingTheme: StateFlow<Boolean> = _isLoadingTheme

    private val _themes = MutableStateFlow<List<ThemeItem>>(emptyList())
    // Expose recommendations as an immutable StateFlow for observing in the UI.
    val themes get() = _themes.asStateFlow()//: StateFlow<List<EscapeRoomItem>?> = _recommendationsRoom

    private val _isLoadingNearbyRooms = MutableStateFlow(true)
    val isLoadingNearbyRooms: StateFlow<Boolean> = _isLoadingNearbyRooms

    private val _nearbyRooms = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val nearbyRooms: StateFlow<List<EscapeRoomItem>> = _nearbyRooms.asStateFlow()

    // MutableStateFlow to hold any error messages.
    // It's nullable because there might not be an error.
    private val _error = MutableStateFlow<String?>(null)
    // Expose error as an immutable StateFlow for observing in the UI.
    val error: StateFlow<String?> = _error
    private val _userInfo = MutableStateFlow<AuthUserInfo?>(null)
    val userInfo: StateFlow<AuthUserInfo?> = _userInfo.asStateFlow()

    init {
        fetchUserInfo()
    }

    private fun fetchUserInfo() {
        viewModelScope.launch {
            try {
                _userInfo.value = AuthManager.getUserInfo() // 👈 suspend call
            } catch (e: Exception) {
                _error.value = "Failed to load user info: ${e.message}"
            }
        }
    }

    /**
     * Fetches recommendations for a given user ID.
     * This function launches a coroutine in the viewModelScope, meaning the coroutine
     * will be cancelled automatically when the ViewModel is cleared.
     *
     * @param userId The ID of the user for whom to fetch recommendations.
     */

    init {
        Log.d("HomeViewModel", "init block called")
        fetchFavorites()
    }
    private fun fetchFavorites() {
        viewModelScope.launch {
            favoriteManager.fetchFavorites()
        }
    }

    fun getRecommendations(userId: String) {
        // Reset error state before starting a new fetch operation
        _error.value = null
        _isLoadingRecomendation.value = true // Set loading to true as soon as the fetch operation starts

        viewModelScope.launch {
            try {
                // Call the repository to get recommendations
                val response: ApolloResponse<ExecutegetRecommendationQuery.Data> = homeRepository.getRecommendations(userId)

                // Check if the response contains data
                if (response.data != null) {

                    val list = response.data?.executegetRecommendation?.map { recommendation ->
                        mapToRecommendationItem(recommendation)
                    } ?: emptyList()
                    _recommendationsRoom.value = list

                } else if (response.errors != null) {
                    // Fix: Assign response.errors to a local variable to enable smart cast
                    val errors = response.errors
                    _error.value = errors?.joinToString { it.message }
                } else {
                    // Handle cases where neither data nor specific errors are present
                    _error.value = "An unknown error occurred."
                }
            } catch (e: Exception) {
                // Catch any network or other exceptions and update the error StateFlow
                _error.value = "Network error: ${e.localizedMessage ?: "Unknown error"}"
            } finally {
                // Ensure loading state is set to false regardless of success or failure
                _isLoadingRecomendation.value = false
            }
        }
    }

    fun getThemes() {
        _isLoadingTheme.value = true

        viewModelScope.launch {
            try {
                val response = homeRepository.getThemes()

                if (response.data != null) {
                    val tempThemeList = getFilteredAndMappedThemes(
                        themesData = response.data?.themes
                    )
                    SearchQueryManager.allThemeList = response.data?.themes?.items?.map { it.Theme ?: "" } ?: emptyList()

                        _themes.value = tempThemeList ?: emptyList()
                } else if (response.errors != null) {
                    _error.value = response.errors?.joinToString { it.message }
                } else {
                    _error.value = "Unknown error fetching themes"
                }
            } catch (e: Exception) {
                _error.value = "Theme fetch error: ${e.localizedMessage ?: "Unknown error"}"
            } finally {
                _isLoadingTheme.value = false
            }
        }
    }

    fun getFilteredAndMappedThemes(themesData: GetThemeQuery.Themes?): List<ThemeItem> {
        val filteredList = mutableListOf<ThemeItem>()

        themesData?.items?.forEach { obj ->
            val rawId = obj.ID.toString() // Assumed to be a valid UUID string
            val cleanedId = rawId.replace("-", "").lowercase() // Match naming format

            val resourceId = ThemeDrawableMap.map[cleanedId] ?: return@forEach // Skip if not found

            filteredList.add(
                ThemeItem(
                    name = obj.Theme.orEmpty(),
                    iconRes = resourceId,
                    backgroundColor = AppColor.getRandomAppRedColor(index = 1)
                )
            )
        }

        return filteredList
    }

    object ThemeDrawableMap {
        val map = mapOf(
            "5a403087aabeee11b66100224838a5b3" to R.drawable.theme_5a403087aabeee11b66100224838a5b3,
            "5b403087aabeee11b66100224838a5b3" to R.drawable.theme_5b403087aabeee11b66100224838a5b3,
            "5e403087aabeee11b66100224838a5b3" to R.drawable.theme_5e403087aabeee11b66100224838a5b3,
            "61403087aabeee11b66100224838a5b3" to R.drawable.theme_61403087aabeee11b66100224838a5b3,
            "65403087aabeee11b66100224838a5b3" to R.drawable.theme_65403087aabeee11b66100224838a5b3,
            "6a403087aabeee11b66100224838a5b3" to R.drawable.theme_6a403087aabeee11b66100224838a5b3,
        )
    }

    fun getNearbyRooms(lat: Double, lon: Double) {
        _isLoadingNearbyRooms.value = true
        _error.value = null

        val request = NearbyRoomRequest(
            orderby = "geo.distance(GPS, geography'POINT($lat $lon)') asc"
        )

        viewModelScope.launch {
            try {
                val rooms = homeRepository.getNearbyRooms(request)
                _nearbyRooms.value = rooms
            } catch (e: Exception) {
                _error.value = "Nearby fetch error: ${e.localizedMessage ?: "Unknown error"}"
            } finally {
                _isLoadingNearbyRooms.value = false
            }
        }
    }
}

data class NearbyRoomRequest(
    val search: String = "*",
    val select: String = "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID,MinPlayers,PriceMax,MinAge",
    val skip: Int = 0,
    val top: Int = 10000,
    val orderby: String,
    val filter: String = "MinPlayers ge 5 and PriceMax ge 0 and (Difficulty eq '1' or Difficulty eq '3')  and MinAge ge 0 and themes/any(theme: theme/Theme eq 'Aventure')",
    val count: Boolean = true
)