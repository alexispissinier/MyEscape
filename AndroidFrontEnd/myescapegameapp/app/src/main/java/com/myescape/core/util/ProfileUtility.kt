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

        val year = calendar.get(Calendar.YEAR)
        val month = calendar.get(Calendar.MONTH)
        val day = calendar.get(Calendar.DAY_OF_MONTH)

        val listener = DatePickerDialog.OnDateSetListener { _, selectedYear, selectedMonth, selectedDay ->
            onDateSelected(String.format("%02d/%02d/%04d", selectedDay, selectedMonth + 1, selectedYear))
        }

        val datePicker = DatePickerDialog(context, listener, year, month, day)
        datePicker.datePicker.maxDate = System.currentTimeMillis() // ✅ today and before only
        datePicker.show()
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

    suspend fun getUserId(): String? {
        return try {
            val credentials = getSavedCredentialsSuspend()
            val idToken = credentials.idToken
            extractUserIdFromIdToken(idToken)
        } catch (e: Exception) {
            Log.e("AuthManager", "Failed to get user ID", e)
            null
        }
    }
    private fun extractUserInfoFromIdToken(idToken: String): Quad<String?, String?, String?, String?> {
        return try {
            val parts = idToken.split(".")
            if (parts.size != 3) return Quad(null, null, null, null)

            val decoded = Base64.getUrlDecoder().decode(parts[1])
            val json = JSONObject(String(decoded))

            Log.d("ID_TOKEN_JSON", json.toString(2)) // pretty print for debugging

            val userId = json.optString("sub")
            val email = json.optString("email")
            val picture = json.optString("picture")

            // ✅ Prefer given_name → nickname → name
            val name = when {
                json.has("given_name") -> json.optString("given_name")
                json.has("nickname") -> json.optString("nickname")
                else -> json.optString("name")
            }

            Quad(userId, name, email, picture)
        } catch (e: Exception) {
            Log.e("JWT", "Failed to extract user info from idToken", e)
            Quad(null, null, null, null)
        }
    }


    suspend fun getUserInfo(): AuthUserInfo {
        return try {
            val credentials = getSavedCredentialsSuspend()
            val idToken = credentials.idToken
            val (userId, name, email, picture) = extractUserInfoFromIdToken(idToken)
            AuthUserInfo(userId, name, email, picture)
        } catch (e: Exception) {
            Log.e("AuthManager", "Failed to get user info", e)
            AuthUserInfo(null, null, null, null)
        }
    }
}

data class AuthUserInfo(
    val userId: String?,
    val name: String?,
    val email: String?,
    val profilePicture: String?
)
data class Quad<A, B, C, D>(val first: A, val second: B, val third: C, val fourth: D)

