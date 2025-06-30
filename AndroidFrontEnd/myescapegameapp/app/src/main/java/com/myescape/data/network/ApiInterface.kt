package com.myescape.data.network

import com.myescape.domain.models.NearByResponse
import com.myescape.presentation.home.NearbyRoomRequest
import retrofit2.http.Body
import retrofit2.http.POST

interface ApiInterface {
    @POST("search") // <-- Update with actual endpoint path
    suspend fun getNearbyRooms(@Body body: NearbyRoomRequest): NearByResponse

}