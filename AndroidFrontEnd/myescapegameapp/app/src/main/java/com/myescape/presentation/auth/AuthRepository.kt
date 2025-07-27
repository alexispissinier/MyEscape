package com.myescape.presentation.auth

import android.app.Activity
import android.app.AlertDialog
import com.auth0.android.Auth0
import com.auth0.android.authentication.AuthenticationAPIClient
import com.auth0.android.authentication.storage.SecureCredentialsManager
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
import com.auth0.android.authentication.storage.CredentialsManagerException
import com.myescape.data.network.ApiInterface
import com.myescape.data.network.Auth0Api
import com.myescape.network.auth0ClientSecret

@Singleton
class AuthRepository @Inject constructor(
    @ApplicationContext private val context: Context,
    private val api: Auth0Api // <-- Add this
) {
    val auth0 = Auth0.getInstance(
        clientId = context.getString(R.string.com_auth0_client_id),
        domain = context.getString(R.string.com_auth0_domain)
    )
    private val credentialsManager = SecureCredentialsManager(
        context,
        auth0, // ✅ Correct type
        SharedPreferencesStorage(context)
    )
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
                    try {
                        credentialsManager.saveCredentials(credentials)
                        Log.d("Auth0", "✅ Credentials saved securely")
                        setGuestMode(false) // Reset guest mode
                        onSuccess()
                    } catch (e: CredentialsManagerException) {
                        Log.e("Auth0", "❌ Failed to save credentials: ${e.message}")
                        val dialog = AlertDialog.Builder(activity)
                            .setTitle("Error Saving Credentials")
                            .setMessage("Could not save login session.")
                            .setPositiveButton("OK", null)
                            .create()
                        onFailure(dialog)
                    }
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


    suspend fun getManagementToken(): String? {
        return try {
            val body = mapOf(
                "client_id" to com.myescape.network.auth0ClientID,
                "client_secret" to com.myescape.network.auth0ClientSecret,
                "audience" to com.myescape.network.auth0Audience,
                "grant_type" to "client_credentials"
            )
            val response = api.getManagementToken(body)
            response.access_token
        } catch (e: Exception) {
            Log.e("AuthRepository", "Error getting management token", e)
            null
        }
    }

    suspend fun deleteUser(userId: String, token: String): Boolean {
        return try {
            val response = api.deleteUser(userId, "Bearer $token")
            if (response.isSuccessful && response.code() == 204) {
                Log.d("AuthRepository", "User deleted successfully")
                credentialsManager.clearCredentials()
                true
            } else {
                Log.w(
                    "AuthRepository",
                    "Failed to delete user: HTTP ${response.code()} - ${response.message()}"
                )
                false
            }
        } catch (e: Exception) {
            Log.e("AuthRepository", "Exception while deleting user", e)
            false
        }
    }

}