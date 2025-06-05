package com.myescape.presentation.home

import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.api.ApolloResponse
import com.myescape.data.repositoryImpl.HomeRepository
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.presentation.ReusableComponents.EscapeRoomItem
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import javax.inject.Inject

/**
 * HiltViewModel annotation indicates that this ViewModel will be provided by Hilt.
 * It allows Hilt to inject dependencies into the ViewModel's constructor.
 */
@HiltViewModel
class HomeViewModel @Inject constructor(
    private val homeRepository: HomeRepository // HomeRepository is injected by Hilt
) : ViewModel() {

    // MutableStateFlow to hold the loading state. True when data is being fetched, false otherwise.
    private val _isLoading = MutableStateFlow(false)
    // Expose isLoading as an immutable StateFlow for observing in the UI.
    val isLoading: StateFlow<Boolean> = _isLoading

    // MutableStateFlow to hold the recommendation data.
    // It's nullable because initially there might be no data or an error.
    private val _recommendations = MutableStateFlow<ExecutegetRecommendationQuery.Data?>(null)
    // Expose recommendations as an immutable StateFlow for observing in the UI.
    val recommendations: StateFlow<ExecutegetRecommendationQuery.Data?> = _recommendations

    private val _recommendationsRoom = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    // Expose recommendations as an immutable StateFlow for observing in the UI.
    val recommendationsRoom get() = _recommendationsRoom.asStateFlow()//: StateFlow<List<EscapeRoomItem>?> = _recommendationsRoom

    // MutableStateFlow to hold any error messages.
    // It's nullable because there might not be an error.
    private val _error = MutableStateFlow<String?>(null)
    // Expose error as an immutable StateFlow for observing in the UI.
    val error: StateFlow<String?> = _error

    /**
     * Fetches recommendations for a given user ID.
     * This function launches a coroutine in the viewModelScope, meaning the coroutine
     * will be cancelled automatically when the ViewModel is cleared.
     *
     * @param userId The ID of the user for whom to fetch recommendations.
     */
    fun getRecommendations(userId: String) {
        // Reset error state before starting a new fetch operation
        _error.value = null
        _isLoading.value = true // Set loading to true as soon as the fetch operation starts

        val sampleEscapeRooms = listOf(
            EscapeRoomItem(
                id = "1",
                title = "Haunted Mansion",
                genre = "Horror",
                subtitle = "Escape the haunted estate before midnight",
                distance = 2.5,
                imageUrl = "https://example.com/images/haunted.jpg"
            ),
            EscapeRoomItem(
                id = "2",
                title = "Prison Break",
                genre = "Thriller",
                subtitle = "Break out before the guards return",
                distance = 1.2,
                imageUrl = "https://example.com/images/prison.jpg"
            ),
            EscapeRoomItem(
                id = "3",
                title = "Time Traveler's Lab",
                genre = "Sci-Fi",
                subtitle = "Fix the time machine before it's too late",
                distance = 3.8,
                imageUrl = "https://example.com/images/lab.jpg"
            )
        )

        _recommendationsRoom.value = sampleEscapeRooms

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
                _isLoading.value = false
            }
        }
    }
}