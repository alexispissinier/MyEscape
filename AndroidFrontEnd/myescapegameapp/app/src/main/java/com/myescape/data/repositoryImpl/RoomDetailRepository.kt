package com.myescape.data.repositoryImpl

import android.util.Log
import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.myescape.core.util.AuthManager
import com.myescape.data.network.ApiInterface
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.domain.models.toEscapeRoomItem
import com.myescape.graphql.CompanyByPKQuery
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.graphql.GetThemeQuery
import com.myescape.graphql.RoomUsersQuery
import com.myescape.graphql.Room_by_pkQuery
import com.myescape.graphql.adapter.CompanyByPKQuery_ResponseAdapter
import com.myescape.presentation.home.NearbyRoomRequest
import javax.inject.Inject

class RoomDetailRepository @Inject constructor(
    private val apolloClient: ApolloClient,
    private val apiService: ApiInterface // Inject your Retrofit interface
) {

    suspend fun getRoomDetail(roomId: String): ApolloResponse<Room_by_pkQuery.Data> {
        return apolloClient.query(Room_by_pkQuery(roomId)).execute()
    }

    suspend fun getCompanyDetail(companyId: String): ApolloResponse<CompanyByPKQuery.Data> {
        return apolloClient.query(CompanyByPKQuery(companyId)).execute()
    }

    suspend fun fetchFavorites(): ApolloResponse<RoomUsersQuery.Data> {
        val userId = AuthManager.getUserId() ?: ""
        return apolloClient.query(RoomUsersQuery(userId)).execute()
    }
}