package com.myescape.core.navigation

import com.myescape.core.util.AuthManager
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow

object AuthState {
    private val _isAuthenticated = MutableStateFlow(false)
    val isAuthenticated: StateFlow<Boolean> = _isAuthenticated

    private val _isGuestEnabled = MutableStateFlow(false)
    val isGuestEnabled: StateFlow<Boolean> = _isGuestEnabled

    fun login() {
        _isAuthenticated.value = true
        _isGuestEnabled.value = false
    }

    fun logout() {
        _isAuthenticated.value = false
        _isGuestEnabled.value = false
    }

    fun enableGuestMode() {
        _isGuestEnabled.value = true
    }

    fun disableGuestMode() {
        _isGuestEnabled.value = false
    }
}