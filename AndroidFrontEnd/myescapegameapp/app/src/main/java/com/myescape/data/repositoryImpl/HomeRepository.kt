package com.myescape.data.repositoryImpl

import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.graphql.GetThemeQuery

import javax.inject.Inject

class HomeRepository @Inject constructor(
    private val apolloClient: ApolloClient
) {

    suspend fun getRecommendations(userId: String): ApolloResponse<ExecutegetRecommendationQuery.Data> {
        return apolloClient.query(ExecutegetRecommendationQuery(userId)).execute()
    }

    suspend fun getThemes(): ApolloResponse<GetThemeQuery.Data> {
        return apolloClient.query(GetThemeQuery()).execute()
    }

}
