package com.myescape.presentation.search.mapbase

import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.myescape.core.util.LocationManager
import com.myescape.data.repositoryImpl.HomeRepository
import com.myescape.data.repositoryImpl.SearchRepository
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.presentation.search.filters.SearchQueryManager
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class SearchViewModel @Inject constructor(
    private val searchRepository: SearchRepository // HomeRepository is injected by Hilt
) : ViewModel() {
    private val _isLoadingRooms = MutableStateFlow(false)
    // Expose isLoading as an immutable StateFlow for observing in the UI.
    val isLoadingRooms: StateFlow<Boolean> = _isLoadingRooms

    private val _totalRoomsCount = MutableStateFlow(0)
    val totalRoomsCount: StateFlow<Int> = _totalRoomsCount

    // MutableStateFlow to hold any error messages.
    // It's nullable because there might not be an error.
    private val _error = MutableStateFlow<String?>(null)
    // Expose error as an immutable StateFlow for observing in the UI.
    val error: StateFlow<String?> = _error

    private val _allRooms = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val allRooms: StateFlow<List<EscapeRoomItem>> = _allRooms.asStateFlow()

    private val _allTempRooms = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val allTempRooms: StateFlow<List<EscapeRoomItem>> = _allTempRooms.asStateFlow()


    init {
        getAllRooms()
    }

    fun updateCount() {
        _totalRoomsCount.value = _allRooms.value.count()
    }

    fun getAllRooms() {
        _isLoadingRooms.value = true
        _error.value = null

        val hasFilter = false

        val request = SearchQueryManager.buildQueryMap(
            centerLat = LocationManager.lastLocation?.latitude ?: 0.0,
            centerLng = LocationManager.lastLocation?.longitude ?: 0.0
        )
        Log.d("Search", "getAllRooms Request: $request")
        viewModelScope.launch {
            try {
                val rooms = searchRepository.getAllRooms(request)
                _totalRoomsCount.value = rooms.count()
                _allRooms.value = removeDuplicateRooms(rooms)

                Log.d("SearchCount", "getAllRooms: ${_totalRoomsCount.value}")
                Log.d("SearchCount", "getAllRooms main: ${totalRoomsCount.value}")

            } catch (e: Exception) {
                _error.value = "Nearby fetch error: ${e.localizedMessage ?: "Unknown error"}"
            } finally {
                _isLoadingRooms.value = false
            }
        }
    }
    private fun removeDuplicateRooms(rooms: List<EscapeRoomItem>): List<EscapeRoomItem> {
        return rooms.distinctBy { "${it.latitude}-${it.longitude}" }
    }

    fun tempToFinal() {
        SearchQueryManager.applyChanges()
        _allRooms.value = _allTempRooms.value
    }

    fun getAllRoomsTemp() {
//        _isLoadingRooms.value = true

        val request = SearchQueryManager.buildQueryMap(
            centerLat = LocationManager.lastLocation?.latitude ?: 0.0,
            centerLng = LocationManager.lastLocation?.longitude ?: 0.0
        )
        Log.d("Search", "getAllRooms Request: $request")
        viewModelScope.launch {
            try {
                val rooms = searchRepository.getAllRooms(request)
                _totalRoomsCount.value = rooms.count()
                _allTempRooms.value = removeDuplicateRooms(rooms)

                Log.d("SearchCount", "getAllRooms: ${_totalRoomsCount.value}")
                Log.d("SearchCount", "getAllRooms main: ${totalRoomsCount.value}")

            } catch (e: Exception) {
//                _error.value = "Nearby fetch error: ${e.localizedMessage ?: "Unknown error"}"
            } finally {
//                _isLoadingRooms.value = false
            }
        }
    }
}

data class AllRoomsRequest(
    val search: String = "*",
    val skip: Int? = null,
    val top: Int? = null,
    val orderby: String,
    val searchMode: String,
    val filter: String = "",
    val count: Boolean = true
)
