package com.myescape.data.repositoryImpl

import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.apollographql.apollo.api.Optional
import com.apollographql.apollo.cache.normalized.apolloStore
import com.myescape.graphql.ExecutestatsQuery
import com.myescape.graphql.UsersQuery
import com.myescape.graphql.type.OrderBy
import com.myescape.graphql.type.RoomUserOrderByInput
import javax.inject.Inject

class StatisticsRepository @Inject constructor(
    private val apolloClient: ApolloClient
) {

    suspend fun clearCache() {
        apolloClient.apolloStore.clearAll()
    }

    suspend fun getStatisticsData(userId: String): ApolloResponse<ExecutestatsQuery.Data> {
        return apolloClient.query(ExecutestatsQuery(userId)).execute()
    }
    
    suspend fun getPlayedHistoryData(userId: String, orderBy: String = "DESC"): ApolloResponse<UsersQuery.Data> {
        return apolloClient.query(UsersQuery(
            userId,
            orderBy = RoomUserOrderByInput(gameDate =  Optional.present(OrderBy.DESC))
        )).execute()
    }
}
