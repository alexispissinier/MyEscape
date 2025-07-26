package com.myescape.presentation.auth


import android.app.AlertDialog
import android.content.Context
import android.util.Log
import androidx.compose.runtime.State
import androidx.compose.runtime.mutableStateOf
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.auth0.android.callback.Callback
import com.auth0.android.request.Request
import com.myescape.R
import com.myescape.core.navigation.AuthState
import com.myescape.core.util.AuthManager
import com.myescape.network.auth0Audience
import com.myescape.network.auth0ClientID
import com.myescape.network.auth0ClientSecret
import com.myescape.network.auth0TokenURL
import com.myescape.network.userManagementBaseURL
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import okhttp3.Call
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.RequestBody
import okhttp3.Response
import okio.IOException
import org.json.JSONObject
import javax.inject.Inject

@HiltViewModel
class AuthViewModel @Inject constructor(
    private val repository: AuthRepository
) : ViewModel() {

    private val _isAuthenticatedStatus = MutableStateFlow(isAuthenticated())
    val isAuthenticatedStatus: StateFlow<Boolean> = _isAuthenticatedStatus.asStateFlow()

    private val _isGuestEnabledStatus = MutableStateFlow(false)
    val isGuestEnabledStatus: StateFlow<Boolean> = _isGuestEnabledStatus.asStateFlow()

    fun isAuthenticated(): Boolean = repository.isAuthenticated()


    private val _isDeletingUser = mutableStateOf(false)
    val isDeletingUser: State<Boolean> get() = _isDeletingUser

    fun enableGuestMode() {
        _isGuestEnabledStatus.value = true
        AuthState.enableGuestMode()
    }

    fun disableGuestMode() {
        _isGuestEnabledStatus.value = false
        AuthState.disableGuestMode()
    }

    fun logout(
        context: Context,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        if (context is android.app.Activity) {
            repository.logout(
                context = context,
                onSuccess = {
                    _isAuthenticatedStatus.value = false
                    AuthState.logout()
                    disableGuestMode()
                    onSuccess()
                },
                onFailure = onFailure
            )
        }
    }

    fun login(
        context: Context,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        if (context is android.app.Activity) {
            repository.login(
                activity = context,
                onSuccess = {
                    _isAuthenticatedStatus.value = true
                    AuthState.login()
                    disableGuestMode()
                    onSuccess()
                },
                onFailure = onFailure
            )
        }
    }
    fun deleteUser(onComplete: () -> Unit = {}) {
        viewModelScope.launch {
            _isDeletingUser.value = true // Start loader

            try {
                val token = repository.getManagementToken()

                if (token != null) {
                    val userId = AuthManager.getUserId() ?: ""
                    val success = repository.deleteUser(userId, token)

                    if (success) {
                        _isAuthenticatedStatus.value = false
                        AuthState.logout()
                        disableGuestMode()
                        onComplete() // Callback to update UI (e.g. dismiss dialog)
                    } else {
                        Log.e("ProfileViewModel", "❌ Failed to delete user")
                    }
                } else {
                    Log.e("ProfileViewModel", "❌ Failed to get Auth0 management token")
                }
            } catch (e: Exception) {
                Log.e("ProfileViewModel", "❌ Exception during user deletion: ${e.message}", e)
            } finally {
                _isDeletingUser.value = false // Stop loader
            }
        }
    }

}

