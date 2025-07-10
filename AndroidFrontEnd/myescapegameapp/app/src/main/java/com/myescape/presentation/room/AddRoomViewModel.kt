package com.myescape.presentation.room

import android.graphics.Bitmap
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.apollographql.apollo.exception.ApolloException
import com.myescape.core.util.AuthManager
import com.myescape.data.repositoryImpl.AddRoomRepository
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import javax.inject.Inject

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

    private val _isLoading = MutableStateFlow(false)
    val isLoading = _isLoading.asStateFlow()

    private val _isSuccess = MutableStateFlow(false)
    val isSuccess = _isSuccess.asStateFlow()

    private val _error = MutableStateFlow<String?>(null)
    val error = _error.asStateFlow()

    private val mediaBaseUrl = "https://yourbloburl.com/media/"
    private val mediaUrlPostfix = "?sv=...&sp=rw" // Replace with actual postfix

    fun submitRoom(isEdit: Boolean, roomUserId: String? = null) {
        viewModelScope.launch {
            _isLoading.value = true
            _error.value = null

            try {
                val userId = AuthManager.getSavedCredentialsSuspend().let {
                    AuthManager.extractUserIdFromIdToken(it.idToken ?: "")
                } ?: throw Exception("User ID not found")

                val gameResult = if (isWin.value == true) "win" else "loose"
                val durationInt = duration.value.toIntOrNull() ?: 0
                val friendsStr = teammates.value.joinToString(";")

                // Upload image if needed
                if (imageBitmap.value != null) {
                    val imgName = java.util.UUID.randomUUID().toString()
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
                        friendsStr = friendsStr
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
                        friendsStr = friendsStr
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
}
