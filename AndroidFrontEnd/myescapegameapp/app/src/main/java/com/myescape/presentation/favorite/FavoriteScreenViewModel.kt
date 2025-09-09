package com.myescape.presentation.favorite

import android.content.Context
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.myescape.data.repositoryImpl.RoomDetailRepository
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.RoomUsersQuery
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class FavoriteScreenViewModel @Inject constructor(
    private val repository: RoomDetailRepository,
    private val favoriteManager: FavoriteManager
) : ViewModel() {

    private val _isLoading = MutableStateFlow(false)
    val isLoading: StateFlow<Boolean> = _isLoading

    private val _favoriteRooms = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val favoriteRooms: StateFlow<List<EscapeRoomItem>> = _favoriteRooms

    fun loadFavorites() {
        viewModelScope.launch {
            _isLoading.value = true

            try {
                val response = repository.fetchFavorites()
                val roomItems = response.data?.roomUsers?.items?.map { it.room }
                    ?.map { mapToEscapeRoomItem(it) }
                    ?: emptyList()
                _favoriteRooms.value = roomItems
            } catch (e: Exception) {
                // Log or handle error appropriately
                _favoriteRooms.value = emptyList()
            } finally {
                _isLoading.value = false
            }
        }
    }
    fun toggleFavorite(context: Context, roomId: String) {
        viewModelScope.launch {
            try {
                viewModelScope.launch {
                    favoriteManager.toggleFavorite(
                        context = context,
                        roomId = roomId
                    )
                }
                removeFavoriteLocally(roomId)
            } catch (e: Exception) {
                // Handle gracefully (show toast/snackbar if needed)
            }
        }
    }

    fun removeFavoriteLocally(roomId: String) {
        _favoriteRooms.value = _favoriteRooms.value.filterNot { it.id == roomId }
    }

    private fun mapToEscapeRoomItem(data: RoomUsersQuery.Room): EscapeRoomItem {
        return EscapeRoomItem(
            id = data.ID as String? ?: "",
            name = data.RoomName ?: "",
            imageUrl = data.roomMedia?.items?.firstOrNull()?.URLmedia.orEmpty(),
            difficulty = data.Difficulty ?: "",
            rating = data.AvgRating?.toDouble(),
            numberOfRating = data.NbOfRating,
            themeList = data.theme?.items?.mapNotNull { it.Theme } ?: emptyList(),
            companyName = data.company?.CompanyName,
            latitude = data.location?.latitude?.toDoubleOrNull(),
            longitude = data.location?.longitude?.toDoubleOrNull(),
            minPlayers = null,
            maxPlayers = null,
            price = null,
            priceMax = null,
            isAdaptableDifficulty = null,
            duration = null,
            minAge = null,
            fouille = null,
            manipulation = null,
            reflexion = null,
            languageList = emptyList(),
            address = data.location?.address,
            description = null,
            company = null, // You can map to company object if needed
            status = null
        )
    }

}