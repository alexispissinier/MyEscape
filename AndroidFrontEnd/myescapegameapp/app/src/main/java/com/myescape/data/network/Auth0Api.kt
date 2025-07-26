package com.myescape.data.network

import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.DELETE
import retrofit2.http.Header
import retrofit2.http.POST
import retrofit2.http.Path

interface Auth0Api {
    @POST("oauth/token")
    suspend fun getManagementToken(
        @Body body: Map<String, String>
    ): TokenResponse

    @DELETE("api/v2/users/{userId}")
    suspend fun deleteUser(
        @Path("userId") userId: String,
        @Header("Authorization") bearerToken: String
    ): Response<Unit>
}

data class TokenResponse(
    val access_token: String,
    val token_type: String
)