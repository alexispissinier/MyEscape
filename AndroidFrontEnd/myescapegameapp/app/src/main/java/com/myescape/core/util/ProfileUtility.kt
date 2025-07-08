package com.myescape.core.util

import android.app.DatePickerDialog
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.util.Log
import com.auth0.android.Auth0
import com.auth0.android.authentication.AuthenticationAPIClient
import com.auth0.android.authentication.storage.CredentialsManagerException
import com.auth0.android.authentication.storage.SharedPreferencesStorage
import kotlinx.coroutines.suspendCancellableCoroutine
import java.util.Calendar
import java.util.Locale
import kotlin.coroutines.resumeWithException
import com.auth0.android.callback.Callback
import kotlin.coroutines.resume
import com.auth0.android.authentication.storage.SecureCredentialsManager
import com.auth0.android.result.Credentials
import org.json.JSONObject
import java.util.Base64


object ProfileUtility {


    fun showDatePicker(context: Context, onDateSelected: (String) -> Unit) {
        val calendar = Calendar.getInstance()
        DatePickerDialog(
            context,
            { _, year, month, dayOfMonth ->
                onDateSelected(String.format("%02d/%02d/%04d", dayOfMonth, month + 1, year))
            },
            calendar.get(Calendar.YEAR),
            calendar.get(Calendar.MONTH),
            calendar.get(Calendar.DAY_OF_MONTH)
        ).show()
    }

    fun openTerms(context: Context) {
        val preferredLanguage = Locale.getDefault().language
        val url = if (preferredLanguage.startsWith("fr")) {
            "https://myescapeprdstorage.blob.core.windows.net/media/FR_MyEscape_MentionslegalesConditionsGénéralesUtilisation_v1.0.pdf"
        } else {
            "https://myescapeprdstorage.blob.core.windows.net/media/EN_MyEscape_LegalNotice_GeneralTermsOfUse_v1.0.pdf"
        }

        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
        if (intent.resolveActivity(context.packageManager) != null) {
            context.startActivity(intent)
        } else {
            // Optionally show a Toast or Snackbar: no browser found
        }
    }

    fun openContactUs(context: Context) {
        val email = "contact@myescapegame.fr"

        // Intent to send email via any app
        val intent = Intent(Intent.ACTION_SENDTO).apply {
            data = Uri.parse("mailto:$email")
        }

        if (intent.resolveActivity(context.packageManager) != null) {
            context.startActivity(Intent.createChooser(intent, "Send Email"))
        } else {
            // Optionally show a Toast or Snackbar: no email app found
        }
    }
}

object AuthManager {

    private lateinit var auth0: Auth0
    lateinit var credentialsManager: SecureCredentialsManager
        private set

    fun init(context: Context) {
        // ✅ Use getInstance() instead of constructor
        val auth0 = Auth0.getInstance(context)

        // If you need to make direct API calls:
        val authentication = AuthenticationAPIClient(auth0)

        // For saving/fetching credentials securely:
        credentialsManager = SecureCredentialsManager(
            context, auth0, SharedPreferencesStorage(context)
        )
    }

    // ✅ Coroutine-friendly fetch
    suspend fun getSavedCredentialsSuspend(): Credentials {
        return suspendCancellableCoroutine { continuation ->
            credentialsManager.getCredentials(
                object : Callback<Credentials, CredentialsManagerException> {
                    override fun onSuccess(result: Credentials) {
                        continuation.resume(result)
                    }

                    override fun onFailure(error: CredentialsManagerException) {
                        continuation.resumeWithException(error)
                    }
                }
            )
        }
    }

    fun extractUserIdFromIdToken(idToken: String): String? {
        return try {
            val parts = idToken.split(".")
            if (parts.size != 3) return null

            val decoded = Base64.getUrlDecoder().decode(parts[1])
            val json = JSONObject(String(decoded))
            json.getString("sub") // "sub" contains the user ID in Auth0
        } catch (e: Exception) {
            Log.e("JWT", "Failed to extract userId from ID token", e)
            null
        }
    }
}