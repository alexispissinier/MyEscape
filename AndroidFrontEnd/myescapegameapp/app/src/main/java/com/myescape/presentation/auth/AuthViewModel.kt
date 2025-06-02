package com.myescape.presentation.auth


import android.app.AlertDialog
import android.content.Context
import androidx.lifecycle.ViewModel
import com.myescape.presentation.auth.AuthRepository
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import androidx.compose.material3.AlertDialog

@HiltViewModel
class AuthViewModel @Inject constructor(
    private val repository: AuthRepository
) : ViewModel() {

    fun isAuthenticated() = repository.isAuthenticated()

    fun login(
        context: Context,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        if (context is android.app.Activity) {
            repository.login(
                activity = context,
                onSuccess = onSuccess,
                onFailure = onFailure
            )
        }
    }
}
