package com.myescape.presentation.profile

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import javax.inject.Inject
import android.util.Log
import androidx.compose.ui.platform.LocalContext
import com.myescape.core.util.AuthManager
import com.myescape.core.util.AuthUserInfo
import com.myescape.presentation.auth.AuthRepository

@HiltViewModel
class ProfileViewModel @Inject constructor(
    private val authRepository: AuthRepository
) : ViewModel() {

    private val _userInfo = MutableStateFlow<AuthUserInfo?>(null)
    val userInfo: StateFlow<AuthUserInfo?> = _userInfo.asStateFlow()

    init {
        fetchUserInfo()
    }

    private fun fetchUserInfo() {
        viewModelScope.launch {
            try {
                val user = AuthManager.getUserInfo()
                _userInfo.value = user
            } catch (e: Exception) {
                Log.e("ProfileViewModel", "Failed to load user info", e)
                _userInfo.value = null
            }
        }
    }

}