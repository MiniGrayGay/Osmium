package com.osmium.osmium_mobile

import android.content.Intent

/** URI admission policy shared by the Android bridge and its JVM tests. */
internal object DeepLinkPolicy {
    private val hosts = setOf("qr-login", "oauth-done", "login")
    private val forbiddenParameters = setOf(
        "key", "login_key", "loginkey", "totp", "otp", "two_fa_token", "twofatoken"
    )

    fun extract(intent: Intent?): String? {
        if (intent == null || intent.action != Intent.ACTION_VIEW) return null
        val uri = intent.data ?: return null
        if (!uri.scheme.equals("osmium", ignoreCase = true)) return null
        val host = uri.host?.lowercase() ?: return null
        if (host !in hosts) return null
        if (uri.queryParameterNames.any { it.lowercase() in forbiddenParameters }) return null
        return uri.toString()
    }
}
