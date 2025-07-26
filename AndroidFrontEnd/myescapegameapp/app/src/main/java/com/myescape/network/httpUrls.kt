package com.myescape.network

// MARK: - Environment Toggle
private const val useProduction = true // ✅ switch to false for dev

// MARK: - Base URLs
val baseUrl: String
    get() = if (useProduction)
        "https://api.myescapegame.fr/"
    else
        "https://api.DEV.myescapegame.fr/"

val mediaBaseUrl: String
    get() = if (useProduction)
        "https://myescapeprdstorage.blob.core.windows.net/media-private/"
    else
        "https://myescapedevstorage.blob.core.windows.net/media-private/"

// MARK: - Media URL Signature
val mediaUrlPostfix: String
    get() = if (useProduction)
        "?sp=racwdl&st=2025-04-25T15:24:33Z&se=2030-05-31T23:24:33Z&spr=https&sv=2024-11-04&sr=c&sig=su9ZZITVAh2s2qpEXLSt5uJQVr0Tc6lNbyG6ivxITrM%3D"
    else
        "?sp=rac&st=2024-11-14T21:02:39Z&se=2027-06-27T04:02:39Z&spr=https&sv=2022-11-02&sr=c&sig=Ot74WcK6AluJbfn6lfe3TIOKXrpLZFIycQ0bbUR77Ns%3D"

// MARK: - Subscription Key
val subscriptionKey: String
    get() = if (useProduction)
        "bc19dcf13e754aed8f95ff7896072988"
    else
        "aada2cd75643490980a5e64827ed35ab"

// Auth0 Token URL
val auth0TokenURL: String
    get() = "https://dev-bj2yzfekcc3lydv8.us.auth0.com/oauth/token"

// Auth0 Client ID
val auth0ClientID: String
    get() = "n4WyKrXP4ijf6tWvUwBmT5WL59fY7bHN"

// Auth0 Client Secret
val auth0ClientSecret: String
    get() = "loIYs1zn2XcFIp3zMc0pYe-W-4ELxdkC_mNdoS8cDSn1Sb5Mk2zRKUkDqwsEo-9W"

// Auth0 Audience
val auth0Audience: String
    get() = "https://dev-bj2yzfekcc3lydv8.us.auth0.com/api/v2/"

// User Management Base URL
val userManagementBaseURL: String
    get() = "https://auth.myescapegame.fr/api/v2/users/"