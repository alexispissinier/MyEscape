package com.myescape.presentation.auth

import android.app.Activity
import android.app.AlertDialog
import com.auth0.android.Auth0
import com.auth0.android.authentication.AuthenticationAPIClient
import com.auth0.android.authentication.storage.CredentialsManager
import com.auth0.android.authentication.storage.SharedPreferencesStorage
import com.auth0.android.provider.WebAuthProvider
import com.auth0.android.result.Credentials
import dagger.hilt.android.qualifiers.ApplicationContext
import javax.inject.Inject
import javax.inject.Singleton
import android.content.Context
import android.content.SharedPreferences
import android.util.Log
import com.myescape.R
import com.auth0.android.callback.Callback
import com.auth0.android.authentication.AuthenticationException

@Singleton
class AuthRepository @Inject constructor(
    @ApplicationContext private val context: Context
) {
    private val auth0 = Auth0(
        context.getString(R.string.auth0_client_id),
        context.getString(R.string.auth0_domain)
    )

    private val authClient = AuthenticationAPIClient(auth0)
    private val credentialsManager = CredentialsManager(authClient, SharedPreferencesStorage(context))

    private val prefs: SharedPreferences
        get() = context.getSharedPreferences("myescape_prefs", Context.MODE_PRIVATE)

    fun isAuthenticated(): Boolean = credentialsManager.hasValidCredentials()

    fun isGuest(): Boolean {
        return !isAuthenticated() && prefs.getBoolean("guest_mode_enabled", false)
    }

    fun setGuestMode(enabled: Boolean) {
        prefs.edit().putBoolean("guest_mode_enabled", enabled).apply()
    }

    fun login(
        activity: Activity,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        WebAuthProvider.login(auth0)
            .withScheme("com.myescape")
            .withScope("openid profile email")
            .start(activity, object : Callback<Credentials, AuthenticationException> {
                override fun onSuccess(credentials: Credentials) {
                    credentialsManager.saveCredentials(credentials)
                    setGuestMode(false) // Reset guest mode
                    onSuccess()
                }

                override fun onFailure(error: AuthenticationException) {
                    Log.e("Auth0", "Error: ${error.message}")
                    val dialog = AlertDialog.Builder(activity)
                        .setTitle("Login Failed")
                        .setMessage(error.getDescription() ?: "Unknown error")
                        .setPositiveButton("OK", null)
                        .create()
                    onFailure(dialog)
                }
            })
    }

    fun logout(
        context: Context,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        WebAuthProvider.logout(auth0)
            .withScheme("com.myescape")
            .start(context, object : Callback<Void?, AuthenticationException> {
                override fun onSuccess(payload: Void?) {
                    credentialsManager.clearCredentials()
                    setGuestMode(false) // Clear guest mode on logout
                    onSuccess()
                }

                override fun onFailure(error: AuthenticationException) {
                    Log.e("Auth0", "Logout error: ${error.message}")
                    val dialog = AlertDialog.Builder(context)
                        .setTitle("Login Failed")
                        .setMessage(error.getDescription() ?: "Unknown error")
                        .setPositiveButton("OK", null)
                        .create()
                    onFailure(dialog)
                }
            })
    }
}
