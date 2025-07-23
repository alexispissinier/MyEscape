package com.myescape.data.network

import com.myescape.domain.models.NearByResponse
import com.myescape.presentation.home.NearbyRoomRequest
import com.myescape.presentation.home.RecommendationRequest
import com.myescape.presentation.room.SuggestRequestModel
import com.myescape.presentation.search.mapbase.AllRoomsRequest
import retrofit2.http.Body
import retrofit2.http.POST

interface ApiInterface {
    @POST("search") // <-- Update with actual endpoint path
    suspend fun getNearbyRooms(@Body body: NearbyRoomRequest): NearByResponse

    @POST("search") // <-- Update with actual endpoint path
    suspend fun getRecommendation(@Body body: RecommendationRequest): NearByResponse

    @POST("search")
    suspend fun getAllRooms(@Body body: AllRoomsRequest): NearByResponse

    @POST("suggest")
    suspend fun suggestRooms(@Body body: SuggestRequestModel): NearByResponse
}