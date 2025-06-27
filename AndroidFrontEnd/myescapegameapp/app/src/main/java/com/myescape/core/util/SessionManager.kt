package com.myescape.core.util

object SessionManager {
    var isLoggedIn: Boolean = false
    var isGuest: Boolean = false

    fun login() {
        isLoggedIn = true
        isGuest = false
    }

    fun continueAsGuest() {
        isLoggedIn = false
        isGuest = true
    }

    fun logout() {
        isLoggedIn = false
        isGuest = false
    }
}