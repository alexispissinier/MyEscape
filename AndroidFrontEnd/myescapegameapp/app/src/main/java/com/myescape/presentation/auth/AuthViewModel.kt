package com.myescape.presentation.auth


import android.app.AlertDialog
import android.content.Context
import androidx.lifecycle.ViewModel
import com.myescape.core.navigation.AuthState
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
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
}
