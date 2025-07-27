package com.myescape.core.util

import android.app.DatePickerDialog
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.util.Log
import android.widget.Toast
import androidx.compose.material3.AlertDialog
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

        val listener =
            DatePickerDialog.OnDateSetListener { _, selectedYear, selectedMonth, selectedDay ->
                // Format as yyyy-MM-dd
                onDateSelected(
                    String.format(
                        "%04d-%02d-%02d",
                        selectedYear,
                        selectedMonth + 1,
                        selectedDay
                    )
                )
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

        val emailApps = listOf(
            Triple("Gmail", "com.google.android.gm", "googlegmail://co?to=$email"),
            Triple("Outlook", "com.microsoft.office.outlook", "ms-outlook://compose?to=$email"),
            Triple(
                "Yahoo Mail",
                "com.yahoo.mobile.client.android.mail",
                "ymail://mail/compose?to=$email"
            ),
            Triple("Spark", "com.readdle.spark", "readdle-spark://compose?recipient=$email"),
            Triple("Default", "", "mailto:$email")
        )

        val packageManager = context.packageManager

        val availableApps = emailApps.filter { (_, packageName, _) ->
            packageName.isEmpty() || try {
                packageManager.getPackageInfo(packageName, 0)
                true
            } catch (_: PackageManager.NameNotFoundException) {
                false
            }
        }

        if (availableApps.isEmpty()) {
            Toast.makeText(context, "No email app available", Toast.LENGTH_SHORT).show()
            return
        }

        val appNames = availableApps.map { it.first }.toTypedArray()

        // ✅ This is the correct classic AlertDialog for non-Compose use
        androidx.appcompat.app.AlertDialog.Builder(context)
            .setTitle("Contact using")
            .setItems(appNames) { _, which ->
                val uri = Uri.parse(availableApps[which].third)
                val intent = Intent(Intent.ACTION_VIEW, uri)
                try {
                    context.startActivity(intent)
                } catch (e: Exception) {
                    Toast.makeText(context, "Unable to open email app", Toast.LENGTH_SHORT).show()
                }
            }
            .setNegativeButton("Cancel", null)
            .show()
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

