package com.myescape.core.util
import android.content.Context
import android.content.Intent
import android.net.Uri
import java.util.Locale


object ProfileUtility {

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