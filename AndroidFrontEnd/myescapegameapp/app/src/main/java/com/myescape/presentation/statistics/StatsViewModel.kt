package com.myescape.presentation.statistics

import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.api.ApolloResponse
import com.apollographql.apollo.exception.ApolloException
import com.google.gson.Gson
import com.google.gson.JsonSyntaxException
import com.myescape.core.util.AuthManager
import com.myescape.data.repositoryImpl.StatisticsRepository
import com.myescape.domain.models.GameData
import com.myescape.graphql.ExecutestatsQuery
import com.myescape.graphql.UsersQuery
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class StatsViewModel @Inject constructor(
    private val statisticsRepository: StatisticsRepository
) : ViewModel() {
    // MutableStateFlow to hold the loading state. True when data is being fetched, false otherwise.
    private val _isLoading = MutableStateFlow(false)
    val isLoading: StateFlow<Boolean> = _isLoading.asStateFlow()

    // MutableStateFlow to hold the error messages. It can be null if there is no error.
    private val _error = MutableStateFlow<String?>(null)
    val error: StateFlow<String?> = _error.asStateFlow()

    // MutableStateFlow to hold the game statistics data. It can be null if no data is available.
    private val _gameStats = MutableStateFlow<GameData?>(null)
    val gameStats: StateFlow<GameData?> = _gameStats.asStateFlow()

    // MutableStateFlow to hold the list of room user items.
    private val _roomUserItems = MutableStateFlow<List<UsersQuery.Item1>>(emptyList())
    val roomUserItems: StateFlow<List<UsersQuery.Item1>> = _roomUserItems.asStateFlow()


    /**
     * Fetches the game statistics for a given user ID.
     * This function launches a coroutine in the viewModelScope, meaning the coroutine
     * will be cancelled automatically when the ViewModel is cleared.
     *
     * @param userId The ID of the user for whom to fetch statistics.
     */
    fun getStatisticsFromCredentials() {
        _isLoading.value = true
        _error.value = null

        viewModelScope.launch {
            try {
                Log.d("StatsViewModel", "🔐 Attempting to fetch saved credentials")
                val credentials = AuthManager.getSavedCredentialsSuspend()

                val idToken = credentials.idToken
                if (idToken.isNullOrEmpty()) {
                    _error.value = "Missing ID token in saved credentials."
                    Log.e("StatsViewModel", "❌ ID token is null or empty")
                    return@launch
                }

                val userId = AuthManager.extractUserIdFromIdToken(idToken)
                if (userId.isNullOrEmpty()) {
                    _error.value = "User ID not found in token."
                    Log.e("StatsViewModel", "❌ Failed to extract user ID from token")
                    return@launch
                }

                Log.d("StatsViewModel", "📡 Fetching stats for user ID: $userId")
                val response = statisticsRepository.getStatisticsData(userId)

                val jsonString = response.data?.executestats?.firstOrNull()?.json_column
                Log.d("StatsViewModel", "📄 Raw JSON received: $jsonString")

                if (!jsonString.isNullOrEmpty()) {
                    val parsedData = Gson().fromJson(jsonString, GameData::class.java)
                    _gameStats.value = parsedData
                    Log.d("StatsViewModel", "✅ Game stats parsed successfully")
                } else {
                    _error.value = "No statistics found."
                    Log.w("StatsViewModel", "⚠️ JSON string is empty or null")
                }

            } catch (e: ApolloException) {
                Log.e("StatsViewModel", "🌐 ApolloException: ${e.message}", e)
                _error.value = "Network or GraphQL error occurred."
            } catch (e: JsonSyntaxException) {
                Log.e("StatsViewModel", "🧾 JSON parsing error: ${e.message}", e)
                _error.value = "Failed to parse game data."
            } catch (e: Exception) {
                Log.e("StatsViewModel", "❗ Unexpected error: ${e.message}", e)
                _error.value = "Unexpected error: ${e.localizedMessage}"
            } finally {
                _isLoading.value = false
            }
        }
    }


    fun getPlayedHistoryFromCredentials(orderBy: String = "DESC") {
        _isLoading.value = true
        _error.value = null

        viewModelScope.launch {
            try {
                val credentials = AuthManager.getSavedCredentialsSuspend()
                val userId = credentials.idToken?.let { AuthManager.extractUserIdFromIdToken(it) }

                if (userId == null) {
                    _error.value = "User ID not found in token."
                    _isLoading.value = false
                    return@launch
                }

                val response = statisticsRepository.getPlayedHistoryData(userId, orderBy)
                val items = response.data?.users?.items?.firstOrNull()?.roomUser?.items.orEmpty()
                _roomUserItems.value = items

            } catch (e: Exception) {
                Log.e("StatsViewModel", "Error fetching played history", e)
                _error.value = "Failed to fetch history: ${e.localizedMessage}"
            } finally {
                _isLoading.value = false
            }
        }
    }
}
