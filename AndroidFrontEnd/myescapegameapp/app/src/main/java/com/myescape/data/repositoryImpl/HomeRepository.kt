package com.myescape.data.repositoryImpl

import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.myescape.data.network.ApiInterface
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.domain.models.toEscapeRoomItem
import com.myescape.graphql.ExecutegetRecommendationQuery
import com.myescape.graphql.GetThemeQuery
import com.myescape.presentation.home.NearbyRoomRequest
import com.myescape.presentation.home.RecommendationRequest

import javax.inject.Inject

class HomeRepository @Inject constructor(
    private val apolloClient: ApolloClient,
    private val apiService: ApiInterface // Inject your Retrofit interface
) {

    suspend fun getRecommendations(body: RecommendationRequest): List<EscapeRoomItem> {
        val response = apiService.getRecommendation(body)
        val roomList = mutableListOf<EscapeRoomItem>()
        response.value.forEach { roomItem ->
            roomList.add(roomItem.toEscapeRoomItem())
        }
        return roomList
    }

    suspend fun getThemes(): ApolloResponse<GetThemeQuery.Data> {
        return apolloClient.query(GetThemeQuery()).execute()
    }

    suspend fun getNearbyRooms(body: NearbyRoomRequest): List<EscapeRoomItem> {
        val response = apiService.getNearbyRooms(body)
        val roomList = mutableListOf<EscapeRoomItem>()
        response.value.forEach { roomItem ->
            roomList.add(roomItem.toEscapeRoomItem())
        }
        return roomList
    }
}
