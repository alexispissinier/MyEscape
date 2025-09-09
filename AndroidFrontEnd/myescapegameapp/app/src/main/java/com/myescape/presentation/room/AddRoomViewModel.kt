package com.myescape.presentation.room

import android.graphics.Bitmap
import android.util.Log
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.exception.ApolloException
import com.myescape.core.util.AuthManager
import com.myescape.data.repositoryImpl.AddRoomRepository
import com.myescape.domain.models.EscapeRoomCompany
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.graphql.UsersQuery
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import javax.inject.Inject
import com.myescape.network.mediaBaseUrl
import com.myescape.network.mediaUrlPostfix
import java.time.OffsetDateTime
import java.time.format.DateTimeFormatter
import java.time.format.DateTimeParseException
import java.util.UUID
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.SharingStarted
@HiltViewModel
class AddRoomViewModel @Inject constructor(
    private val repository: AddRoomRepository
) : ViewModel() {

    // --- StateFlows for UI
    val roomId = MutableStateFlow<String?>(null)
    val date = MutableStateFlow("")
    val duration = MutableStateFlow("")
    val isWin = MutableStateFlow<Boolean?>(true)
    val rating = MutableStateFlow(5)
    val teammates = MutableStateFlow<List<String>>(emptyList())
    val imageBitmap = MutableStateFlow<Bitmap?>(null)
    val imageUrl = MutableStateFlow("")

    private var originalRoom: UsersQuery.Item1? = null

    private val _isLoading = MutableStateFlow(false)
    val isLoading = _isLoading.asStateFlow()

    private val _isSuccess = MutableStateFlow(false)
    val isSuccess = _isSuccess.asStateFlow()

    private val _error = MutableStateFlow<String?>(null)
    val error = _error.asStateFlow()


    val searchQuery = MutableStateFlow("")
    val searchResults = MutableStateFlow<List<EscapeRoomItem>>(emptyList())
    val formattedDate: StateFlow<String> = date
        .map { raw ->
            try {
                val parsed = OffsetDateTime.parse(raw)
                parsed.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"))
            } catch (e: DateTimeParseException) {
                raw // fallback to raw if parsing fails
            }
        }
        .stateIn(
            viewModelScope,
            SharingStarted.Eagerly,
            ""
        )

    init {
        viewModelScope.launch {
            searchQuery
                .debounce(300)
                .filter { it.length >= 2 }
                .distinctUntilChanged()
                .collectLatest { query ->
                    try {
                        _isLoading.value = true
                        val results = repository.searchRoomByName(query)
                        searchResults.value = results
                    } catch (e: Exception) {
                        Log.e("AddRoomVM", "Search failed: ${e.localizedMessage}")
                        _error.value = "Search error: ${e.localizedMessage}"
                    } finally {
                        _isLoading.value = false
                    }
                }
        }
    }
    val isSubmitEnabled: StateFlow<Boolean> = combine(
        combine(
            roomId,
            duration,
            date,
            ::Triple
        ),
        combine(
            isWin,
            rating,
            imageUrl,
            teammates
        ) { a, b, c, d -> listOf(a, b, c, d) }
    ) { (roomIdValue, durationValue, dateValue), rest ->
        val isWinValue = rest[0] as Boolean?
        val ratingValue = rest[1] as Int
        val imageUrlValue = rest[2] as String
        val teammatesValue = rest[3] as List<String>

        if (originalRoom == null) {
            roomIdValue?.isNotBlank() == true &&
                    durationValue.isNotBlank() &&
                    durationValue.toIntOrNull() != null &&
                    dateValue.isNotBlank()
        } else {
            val orig = originalRoom!!
            val anyChanged = roomIdValue != orig.room.ID.toString() ||
                    dateValue != orig.gameDate.toString() ||
                    durationValue != orig.gameDuration.toString() ||
                    isWinValue != (orig.gameResult?.lowercase() == "win") ||
                    ratingValue != (orig.gameRating ?: 5) ||
                    imageUrlValue.isNotBlank() && imageUrlValue != orig.gameImage.orEmpty() ||
                    teammatesValue.joinToString(";") != (orig.friends.orEmpty())

            anyChanged
        }
    }.stateIn(
        viewModelScope,
        SharingStarted.WhileSubscribed(5000),
        initialValue = false
    )


    fun updateSearchQuery(input: String) {
        searchQuery.value = input
    }
    fun submitRoom(isEdit: Boolean, roomUserId: String? = null) {
        viewModelScope.launch {
            _isLoading.value = true
            _error.value = null

            try {
                val userId = AuthManager.getSavedCredentialsSuspend().let {
                    AuthManager.extractUserIdFromIdToken(it.idToken ?: "")
                } ?: throw Exception("User ID not found")

                val gameResult = if (isWin.value == true) "WIN" else "LOST"
                val durationInt = duration.value.toIntOrNull() ?: 0
                val friendsStr: String? = teammates.value.takeIf { it.isNotEmpty() }?.joinToString(";")


                // Upload image if needed
                if (imageBitmap.value != null) {
                    val imgName = UUID.randomUUID().toString()
                    val blobUrl = "$mediaBaseUrl$imgName.png$mediaUrlPostfix"
                    val success = repository.uploadRoomPhoto(blobUrl, imageBitmap.value!!)
                    if (!success) throw Exception("Image upload failed")
                    imageUrl.value = blobUrl
                }

                if (isEdit && roomUserId != null) {
                    repository.updateRoomToPlayed(
                        roomUserId,
                        gameDate = date.value,
                        gameDuration = durationInt,
                        gameResult = gameResult,
                        gameRating = rating.value,
                        gameImage = imageUrl.value,
                        friendsStr = friendsStr ?: null
                    )
                } else {
                    repository.addRoomToPlayed(
                        userId = userId,
                        roomId = roomId.value ?: "",
                        gameDate = date.value,
                        gameDuration = durationInt,
                        gameResult = gameResult,
                        gameRating = rating.value,
                        gameImage = imageUrl.value,
                        friendsStr = friendsStr ?: null
                    )
                }

                _isSuccess.value = true

            } catch (e: ApolloException) {
                _error.value = "GraphQL error: ${e.message}"
            } catch (e: Exception) {
                _error.value = e.localizedMessage ?: "Unknown error"
            } finally {
                _isLoading.value = false
            }
        }
    }

    fun deleteRoom(roomUserId: String) {
        viewModelScope.launch {
            _isLoading.value = true
            _error.value = null

            try {
                repository.deleteRoomPlayed(roomUserId)
                _isSuccess.value = true
            } catch (e: Exception) {
                _error.value = "Failed to delete room: ${e.localizedMessage}"
            } finally {
                _isLoading.value = false
            }
        }
    }

    fun resetFlags() {
        _isSuccess.value = false
        _error.value = null
    }

    fun clearSearchState() {
        searchQuery.value = ""
        searchResults.value = emptyList()
    }
}
data class SuggestRequestModel(
    val search: String,
    val select: String,
    val top: Int,
    val suggesterName: String,
    val fuzzy: Boolean
)

object RoomMapper {

    fun fromItem1(item: UsersQuery.Item1): EscapeRoomItem {

        val room = item.room
        val company = room.company

        return EscapeRoomItem(
            id = item.roomID.toString(),
            name = room.RoomName.orEmpty(),
            imageUrl = room.roomMedia?.items?.first()?.URLmedia.orEmpty(),
            companyName = company?.CompanyName.orEmpty(),

            // ✅ Company info if available
            company = null,
            duration = item.gameDuration,
            rating = item.gameRating?.toDouble(),

            latitude = null,
            longitude = null,
            minPlayers = null,
            maxPlayers = null,
            difficulty = room.Difficulty.orEmpty(),
            isAdaptableDifficulty = null,
            minAge = null,
            fouille = null,
            manipulation = null,
            reflexion = null,
            price = null,
            priceMax = null,
            numberOfRating = room.NbOfRating ?: 0,
            themeList = room.theme?.items?.map { it.Theme.orEmpty() } ?: emptyList(),
            languageList = emptyList(),
            description = null,
            address = room.location?.address.orEmpty(),
            status = null
        )
    }
}
