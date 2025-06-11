package com.myescape.presentation.statistics

import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.api.ApolloResponse
import com.google.gson.Gson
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
    fun getStatistics(userId: String) {
        _isLoading.value = true
        _error.value = null

        viewModelScope.launch {
            try {
                val response: ApolloResponse<ExecutestatsQuery.Data> =
                    statisticsRepository.getStatisticsData(userId)

                val jsonString = response.data?.executestats?.firstOrNull()?.json_column

                if (!jsonString.isNullOrEmpty()) {
                    val parsedData = Gson().fromJson(jsonString, GameData::class.java)
                    _gameStats.value = parsedData
                } else {
                    _error.value = "No statistics found."
                }

            } catch (e: Exception) {
                Log.e("StatsViewModel", "Error fetching statistics", e)
                _error.value = "Failed to fetch statistics: ${e.localizedMessage}"
            } finally {
                _isLoading.value = false
            }
        }
    }
    /**
     * Fetches the played history for a given user ID.
     * This function launches a coroutine in the viewModelScope, meaning the coroutine
     * will be cancelled automatically when the ViewModel is cleared.
     *
     * @param userId The ID of the user for whom to fetch played history.
     * @param orderBy The order in which to sort the played history. Defaults to "DESC".
     */
    fun getPlayedHistory(userId: String, orderBy: String = "DESC") {
        _isLoading.value = true
        _error.value = null

        viewModelScope.launch {
            try {
                val response: ApolloResponse<UsersQuery.Data> =
                    statisticsRepository.getPlayedHistoryData(userId, orderBy)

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
