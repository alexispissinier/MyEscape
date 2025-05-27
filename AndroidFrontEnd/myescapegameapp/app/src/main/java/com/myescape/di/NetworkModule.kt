package com.myescape.di

import com.myescape.data.network.ApiInterface
import com.myescape.network.baseUrl
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent :: class)
object NetworkModule {
    @Singleton
    @Provides
    fun getBaseUrl() : String = baseUrl


    @Singleton
    @Provides
    fun getRetrofitClient(baseUrl: String): Retrofit = Retrofit.Builder()
        .baseUrl(baseUrl)
        .addConverterFactory(GsonConverterFactory.create())
        .build()

    @Singleton
    @Provides
    fun getApiClient(retrofit: Retrofit): ApiInterface = retrofit.create(ApiInterface::class.java)
}