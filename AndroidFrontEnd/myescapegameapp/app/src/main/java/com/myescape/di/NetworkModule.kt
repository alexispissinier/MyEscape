package com.myescape.di

import android.util.Log
import com.apollographql.apollo.network.http.HttpInterceptor
import com.myescape.data.network.ApiInterface
import com.myescape.data.network.Auth0Api
import com.myescape.network.auth0TokenURL
import com.myescape.network.baseUrl
import com.myescape.network.subscriptionKey
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import okhttp3.OkHttpClient
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent :: class)
object NetworkModule {
    @Singleton
    @Provides
    fun getBaseUrl() : String = baseUrl

    @Provides
    @Singleton
    fun provideOkHttpClient(): OkHttpClient {
        return OkHttpClient.Builder()
            .addInterceptor { chain ->
                val request = chain.request().newBuilder()
                    .addHeader("Ocp-Apim-Subscription-Key", subscriptionKey)
                    .addHeader("Content-Type", "application/json")
                    .build()

                // Optional: Debugging logs
                Log.d("API_REQUEST", "➡️ URL: ${request.url}")
                Log.d("API_REQUEST", "➡️ Headers: ${request.headers}")
                Log.d("API_REQUEST", "➡️ Method: ${request.method}")

                // ➕ Log Body
                request.body?.let { body ->
                    try {
                        val buffer = okio.Buffer()
                        body.writeTo(buffer)
                        val charset = body.contentType()?.charset(Charsets.UTF_8) ?: Charsets.UTF_8
                        val requestBodyString = buffer.readString(charset)
                        Log.d("API_REQUEST", "➡️ Body:\n$requestBodyString")
                    } catch (e: Exception) {
                        Log.e("API_REQUEST", "Error reading request body", e)
                    }
                }

                chain.proceed(request)
            }
            .build()
    }

    @Provides
    @Singleton
    fun provideRetrofit(okHttpClient: OkHttpClient): Retrofit {
        return Retrofit.Builder()
            .baseUrl(baseUrl)
            .client(okHttpClient)
            .addConverterFactory(GsonConverterFactory.create())
            .build()
    }

    @Provides
    @Singleton
    fun getApiClient(retrofit: Retrofit): ApiInterface =
        retrofit.create(ApiInterface::class.java)

    @Provides
    @Singleton
    fun provideAuth0Api(): Auth0Api {
        val retrofit = Retrofit.Builder()
            .baseUrl("https://dev-bj2yzfekcc3lydv8.us.auth0.com/") // ✅ Must end with '/'
            .addConverterFactory(GsonConverterFactory.create())
            .build()

        return retrofit.create(Auth0Api::class.java)
    }

}