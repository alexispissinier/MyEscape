package com.myescape.presentation.room

import android.content.Context
import androidx.compose.ui.platform.LocalContext
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.myescape.data.repositoryImpl.HomeRepository
import com.myescape.data.repositoryImpl.RoomDetailRepository
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.Room_by_pkQuery
import com.myescape.graphql.Room_by_pkQuery.*
import com.myescape.presentation.favorite.FavoriteManager
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject
import androidx.compose.ui.platform.LocalContext
@HiltViewModel
class RoomDetailViewModel @Inject constructor(
    private val roomRepository: RoomDetailRepository, // HomeRepository is injected by Hilt
    private val favoriteManager: FavoriteManager
) : ViewModel() {
    private val _isLoadingRoomDetail = MutableStateFlow(true)
    val isLoadingRoomDetail: StateFlow<Boolean> = _isLoadingRoomDetail

    private val _roomDetail = MutableStateFlow<EscapeRoomItem?>(null)
    val roomDetail: StateFlow<EscapeRoomItem?> = _roomDetail.asStateFlow()

    val favoriteRoomIds: StateFlow<List<String>> = favoriteManager.favoriteRoomIds


    fun toggleFavorite(context: Context, roomId: String) {
        viewModelScope.launch {
            favoriteManager.toggleFavorite(
                context = context,
                roomId = roomId
            )
        }
    }

    fun isFavorite(roomId: String): Boolean {
        return favoriteManager.isRoomFavorite(roomId)
    }

    fun loadRoomDetail(roomId: String) {
        viewModelScope.launch {
            _isLoadingRoomDetail.value = true
            try {
                val response = roomRepository.getRoomDetail(roomId)
                val data = response.data?.room_by_pk
                if (data != null) {
                    _roomDetail.value = mapToEscapeRoomItem(data)
                }
            } catch (e: Exception) {
                // Handle error (log or set an error state if needed)
            } finally {
                _isLoadingRoomDetail.value = false
            }
        }
    }

    private fun mapToEscapeRoomItem(data: Room_by_pk): EscapeRoomItem {
        val imageUrl = data.roomMedia?.items?.firstOrNull()?.URLmedia.orEmpty()
        val themes = data.theme?.items?.mapNotNull { it.Theme } ?: emptyList()
        val languages = data.language?.items?.mapNotNull { it.language } ?: emptyList()
        val address = data.location?.address

        val company = data.company?.let { company ->
            EscapeRoomCompany(
                id = company.ID as String? ?: "",
                companyName = company.CompanyName ?: "",
                status = "", // Not available in query
                description = "", // Not available in query
                phone = "", // Not available in query
                websiteURL = company.WebsiteURL ?: "",
                instagramURL = company.InstagramURL ?: "",
                facebookURL = company.FacebookURL ?: "",
                tripadvisorURL = company.TripadvisorURL ?: "",
                youtubeURL = company.YoutubeURL ?: "",
                twitterURL = company.TwitterURL ?: "",
                rooms = emptyList(),
                imageUrl = ""
            )
        }

        // Optional: Parse max price from a range string like "30€ - 38€"
        val priceMax = data.Price
            ?.split("-")
            ?.lastOrNull()
            ?.filter { it.isDigit() || it == '.' }
            ?.toDoubleOrNull()

        return EscapeRoomItem(
            id = data.CompanyID as String? ?: "", // Or use a separate room ID if available
            name = data.RoomName ?: "",
            imageUrl = imageUrl,
            companyName = data.company?.CompanyName ?: "",
            latitude = data.location?.latitude?.toDoubleOrNull(),
            longitude = data.location?.longitude?.toDoubleOrNull(),
            minPlayers = data.MinPlayers,
            maxPlayers = data.MaxPlayers,
            difficulty = data.Difficulty,
            isAdaptableDifficulty = data.isAdaptableDifficulty,
            duration = data.Duration,
            minAge = data.MinAge,
            fouille = data.Fouille,
            manipulation = data.Manipulation,
            reflexion = data.Reflexion,
            price = data.Price,
            priceMax = priceMax,
            numberOfRating = data.NbOfRating,
            rating = data.AvgRating?.toDouble(),
            themeList = themes,
            languageList = languages,
            address = address,
            description = data.Description,
            company = company,
            status = data.Status
        )
    }


}