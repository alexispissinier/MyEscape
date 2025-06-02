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
import android.util.Log
import androidx.navigation.NavController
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

    // Create AuthenticationAPIClient from Auth0 instance
    private val authClient = AuthenticationAPIClient(auth0)

    // Pass AuthenticationAPIClient here, not Auth0
    private val credentialsManager =
        CredentialsManager(authClient, SharedPreferencesStorage(context))

    fun isAuthenticated(): Boolean = credentialsManager.hasValidCredentials()

    fun login(
        activity: Activity,
        onSuccess: () -> Unit,
        onFailure: (AlertDialog) -> Unit
    ) {
        WebAuthProvider.login(auth0)
            .withScheme("com.myescape")
            .withScope("openid profile email") // your app scheme
            .start(activity, object : Callback<Credentials, AuthenticationException> {
                override fun onSuccess(credentials: Credentials) {
                    credentialsManager.saveCredentials(credentials)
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
        onFailure: () -> Unit
    ) {

        WebAuthProvider.logout(auth0)
            .withScheme("com.myescape")
            .start(context, object: Callback<Void?, AuthenticationException> {
                override fun onSuccess(payload: Void?) {
                    // The user has been logged out!
                    credentialsManager.clearCredentials()
                    onSuccess()
                }

                override fun onFailure(error: AuthenticationException) {
                    Log.e("Auth0", "Error: ${error.message}")
                    onFailure()
                }
            })
    }
}
