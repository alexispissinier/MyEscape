package com.myescape.di

import com.apollographql.apollo.ApolloClient
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
object ApolloModule {

    private const val GRAPHQL_BASE_URL = "https://api.myescapegame.fr/graph"
    private const val SUBSCRIPTION_KEY = "bc19dcf13e754aed8f95ff7896072988"

    @Singleton
    @Provides
    fun provideApolloClient(): ApolloClient {
        return ApolloClient.Builder()
            .serverUrl(GRAPHQL_BASE_URL)
            .addHttpHeader("Ocp-Apim-Subscription-Key", SUBSCRIPTION_KEY)
            .build()
    }
}
