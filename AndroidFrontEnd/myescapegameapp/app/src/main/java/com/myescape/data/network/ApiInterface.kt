package com.myescape.data.network

import com.myescape.domain.models.NearByResponse
import com.myescape.presentation.home.NearbyRoomRequest
import com.myescape.presentation.home.RecommendationRequest
import com.myescape.presentation.room.SuggestRequestModel
import com.myescape.presentation.search.mapbase.AllRoomsRequest
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.DELETE
import retrofit2.http.Header
import retrofit2.http.POST
import retrofit2.http.Path

interface ApiInterface {
    @POST("search")
    suspend fun getNearbyRooms(@Body body: NearbyRoomRequest): NearByResponse

    @POST("search")
    suspend fun getRecommendation(@Body body: RecommendationRequest): NearByResponse

    @POST("search")
    suspend fun getAllRooms(@Body body: AllRoomsRequest): NearByResponse

    @POST("suggest")
    suspend fun suggestRooms(@Body body: SuggestRequestModel): NearByResponse
}
