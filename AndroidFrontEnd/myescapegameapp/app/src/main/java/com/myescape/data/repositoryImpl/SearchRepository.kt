package com.myescape.data.repositoryImpl

import android.util.Log
import coil.network.HttpException
import com.apollographql.apollo.ApolloClient
import com.myescape.data.network.ApiInterface
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.domain.models.toEscapeRoomItem
import com.myescape.graphql.UsersQuery
import com.myescape.presentation.home.NearbyRoomRequest
import com.myescape.presentation.search.mapbase.AllRoomsRequest
import okio.IOException
import javax.inject.Inject

import com.myescape.domain.models.EscapeRoomCompany
class SearchRepository @Inject constructor(
    private val apolloClient: ApolloClient,
    private val apiService: ApiInterface // Inject your Retrofit interface
) {
    suspend fun getAllRooms(body: AllRoomsRequest): List<EscapeRoomItem> {
        return try {
            val response = apiService.getAllRooms(body)
            response.value.map { it.toEscapeRoomItem() }
        } catch (e: HttpException) {
            Log.e("SearchRepository", "HTTP error: ${e.response} - ${e.message}")
            throw e // or return emptyList()
        } catch (e: IOException) {
            Log.e("SearchRepository", "Network error: ${e.localizedMessage}")
            throw e
        } catch (e: Exception) {
            Log.e("SearchRepository", "Unexpected error: ${e.localizedMessage}")
            throw e
        }
    }
}

