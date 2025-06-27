package com.myescape.presentation.auth


import android.app.AlertDialog
import android.content.Context
import androidx.lifecycle.ViewModel
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject

@HiltViewModel
class AuthViewModel @Inject constructor(
    private val repository: AuthRepository
) : ViewModel() {

    fun isAuthenticated(): Boolean = repository.isAuthenticated()

    fun isGuest(): Boolean = repository.isGuest()

    fun enableGuestMode() {
        repository.setGuestMode(true)
    }

    fun disableGuestMode() {
        repository.setGuestMode(false)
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
                    disableGuestMode()
                    onSuccess()
                },
                onFailure = onFailure
            )
        }
    }
}
