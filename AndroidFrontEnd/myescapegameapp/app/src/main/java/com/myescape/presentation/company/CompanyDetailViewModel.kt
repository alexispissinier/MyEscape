package com.myescape.presentation.company

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.myescape.data.repositoryImpl.RoomDetailRepository
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.CompanyByPKQuery
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject


@HiltViewModel
class CompanyDetailViewModel @Inject constructor(
    private val roomRepository: RoomDetailRepository
): ViewModel() {
    // Your logic goes here
    private val _companyDetail = MutableStateFlow<EscapeRoomCompany?>(null)
    val companyDetail: StateFlow<EscapeRoomCompany?> = _companyDetail

    fun loadCompanyDetail(companyId: String) {
        viewModelScope.launch {
            val response = roomRepository.getCompanyDetail(companyId)
            val result = response.data?.company_by_pk

            if (result != null) {
                _companyDetail.value = mapToCompany(result)
            }
        }
    }

    fun mapToCompany(data: CompanyByPKQuery.Company_by_pk): EscapeRoomCompany {
        val imageUrl = data.companyMedia?.items?.firstOrNull()?.URLmedia.orEmpty()

        val rooms = data.room?.items?.map { room ->
            EscapeRoomItem(
                id = room.ID as String? ?: "",
                name = room.RoomName ?: "",
                imageUrl = room.roomMedia?.items?.firstOrNull()?.URLmedia.orEmpty(),
                difficulty = room.Difficulty ?: "",
                rating = room.AvgRating?.toDouble(),
                numberOfRating = room.NbOfRating,
                themeList = room.theme?.items?.mapNotNull { it.Theme } ?: emptyList(),
                // Optional fields
                companyName = data.CompanyName,
                latitude = room.location?.latitude?.toDoubleOrNull(),
                longitude = room.location?.longitude?.toDoubleOrNull(),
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
                address = room.location?.address,
                description = null,
                company = null, // Already nested under company
                status = room.Status
            )
        } ?: emptyList()

        return EscapeRoomCompany(
            id = data.ID as String? ?: "",
            companyName = data.CompanyName ?: "",
            status = data.Status ?: "",
            description = data.Description ?: "",
            phone = data.Phone ?: "",
            websiteURL = data.WebsiteURL ?: "",
            instagramURL = data.InstagramURL ?: "",
            facebookURL = data.FacebookURL ?: "",
            tripadvisorURL = data.TripadvisorURL ?: "",
            youtubeURL = data.YoutubeURL ?: "",
            twitterURL = data.TwitterURL ?: "",
            imageUrl = imageUrl,
            rooms = rooms
        )
    }

}