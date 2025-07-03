package com.myescape.presentation.search.mapbase

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.myescape.data.repositoryImpl.HomeRepository
import com.myescape.data.repositoryImpl.SearchRepository
import com.myescape.domain.models.EscapeRoomItem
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

    // MutableStateFlow to hold any error messages.
    // It's nullable because there might not be an error.
    private val _error = MutableStateFlow<String?>(null)
    // Expose error as an immutable StateFlow for observing in the UI.
    val error: StateFlow<String?> = _error

    private val _allRooms = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val allRooms: StateFlow<List<EscapeRoomItem>> = _allRooms.asStateFlow()


    fun getAllRooms() {
        _isLoadingRooms.value = true
        _error.value = null

        val hasFilter = false

        val request = AllRoomsRequest(
            skip = 0,
            top = 10000,
            count = true,
            orderby = "search.score() desc",
            filter = "",
            search = "*",
            searchMode = "any" // replace with actual filter string
        )

        viewModelScope.launch {
            try {
                val rooms = searchRepository.getAllRooms(request)
                _allRooms.value = removeDuplicateRooms(rooms)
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
