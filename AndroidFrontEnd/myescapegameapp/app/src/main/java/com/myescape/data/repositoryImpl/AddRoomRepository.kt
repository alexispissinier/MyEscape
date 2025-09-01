package com.myescape.data.repositoryImpl

import android.graphics.Bitmap
import android.util.Log
import coil.network.HttpException
import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.apollographql.apollo.api.Optional
import com.myescape.data.network.ApiInterface
import com.myescape.domain.models.EscapeRoomItem
import com.myescape.domain.models.toEscapeRoomItem
import com.myescape.graphql.ExecuteinsertRoomPlayedMutation
import com.myescape.graphql.ExecuteupdateRoomPlayedMutation
import com.myescape.graphql.ExecutedeleteRoomPlayedMutation
import com.myescape.presentation.room.SuggestRequestModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okio.IOException
import java.io.ByteArrayOutputStream
import java.net.HttpURLConnection
import java.net.URL
import javax.inject.Inject

class AddRoomRepository @Inject constructor(
    private val apolloClient: ApolloClient,
    private val apiService: ApiInterface
) {
    /**
     * Adds a room to the played list with the provided details.
     *
     * @param userId The ID of the user adding the room.
     * @param roomId The ID of the room being added.
     * @param gameDate The date of the game in string format.
     * @param gameDuration The duration of the game in minutes.
     * @param gameResult The result of the game (e.g., "win", "loose").
     * @param gameRating The rating given to the game (1-5).
     * @param gameImage The URL of the game's image.
     * @param friendsStr A semicolon-separated string of friends' IDs who played.
     * @return ApolloResponse containing the result of the mutation.
     */
    suspend fun addRoomToPlayed(
        userId: String,
        roomId: String,
        gameDate: String,
        gameDuration: Int,
        gameResult: String,
        gameRating: Int,
        gameImage: String,
        friendsStr: String?
    ): ApolloResponse<ExecuteinsertRoomPlayedMutation.Data> {
        val mutation = ExecuteinsertRoomPlayedMutation(
            userId = userId,
            roomId = roomId,
            gameDateStr = gameDate,
            gameDurationInt = Optional.present(gameDuration),
            gameResultStr = Optional.present(gameResult),
            isPlayedInt = Optional.present(1),
            gameRatingInt = Optional.present(gameRating),
            gameImageStr = Optional.present(gameImage),
            friendsStr = Optional.present(friendsStr)
        )
        return apolloClient.mutation(mutation).execute()
    }
    /**
     * Updates an existing room in the played list with new details.
     *
     * @param roomUserId The ID of the room user entry to update.
     * @param gameDate The new date of the game in string format.
     * @param gameDuration The new duration of the game in minutes.
     * @param gameResult The new result of the game (e.g., "win", "loose").
     * @param gameRating The new rating given to the game (1-5).
     * @param gameImage The new URL of the game's image.
     * @param friendsStr A semicolon-separated string of friends' IDs who played.
     * @return ApolloResponse containing the result of the mutation.
     */
    suspend fun updateRoomToPlayed(
        roomUserId: String,
        gameDate: String,
        gameDuration: Int,
        gameResult: String,
        gameRating: Int,
        gameImage: String,
        friendsStr: String?
    ): ApolloResponse<ExecuteupdateRoomPlayedMutation.Data> {
        val mutation = ExecuteupdateRoomPlayedMutation(
            idRoomUser = roomUserId,
            gameDateStr = gameDate,
            gameDurationInt = Optional.present(gameDuration),
            gameResultStr = Optional.present(gameResult),
            isPlayedInt = Optional.present(1),
            gameRatingInt = Optional.present(gameRating),
            gameImageStr = Optional.present(gameImage),
            friendsStr = Optional.present(friendsStr)
        )
        return apolloClient.mutation(mutation).execute()
    }
    /**
     * Deletes a room from the played list.
     *
     * @param roomUserId The ID of the room user entry to delete.
     * @return ApolloResponse containing the result of the mutation.
     */
    suspend fun deleteRoomPlayed(roomUserId: String): ApolloResponse<ExecutedeleteRoomPlayedMutation.Data> {
        val mutation = ExecutedeleteRoomPlayedMutation(roomUserId)
        return apolloClient.mutation(mutation).execute()
    }
    /**
     * Uploads a room photo to a specified blob URL.
     *
     * @param blobUrl The URL where the image will be uploaded.
     * @param image The Bitmap image to upload.
     * @return Boolean indicating success or failure of the upload.
     */
    suspend fun uploadRoomPhoto(blobUrl: String, image: Bitmap): Boolean {
        return withContext(Dispatchers.IO) {
            try {
                val url = URL(blobUrl)
                val conn = (url.openConnection() as HttpURLConnection).apply {
                    doOutput = true
                    requestMethod = "PUT"
                    setRequestProperty("Content-Type", "image/png")
                    setRequestProperty("x-ms-blob-type", "BlockBlob")
                }

                val stream = ByteArrayOutputStream()
                image.compress(Bitmap.CompressFormat.PNG, 80, stream)
                val byteArray = stream.toByteArray()

                conn.outputStream.use { it.write(byteArray) }
                conn.responseCode == 201
            } catch (e: Exception) {
                Log.e("AddRoomRepository", "Image upload failed", e)
                false
            }
        }
    }

    /**
     * Searches for escape rooms by name using a suggestion API.
     *
     * @param query The search query string.
     * @return A list of EscapeRoomItem objects matching the search query.
     */
    suspend fun searchRoomByName(query: String): List<EscapeRoomItem> {
        return try {
            val request = SuggestRequestModel(
                search = query,
                select = "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID",
                top = 20,
                suggesterName = "sg",
                fuzzy = true
            )
            val response = apiService.suggestRooms(request)
            response.value.mapNotNull { it.toEscapeRoomItem() }
        } catch (e: HttpException) {
            Log.e("SearchRepository", "HTTP error: ${e.response} - ${e.message}")
            emptyList()
        } catch (e: IOException) {
            Log.e("AddRoomRepository", "Network error: ${e.localizedMessage}")
            emptyList()
        } catch (e: Exception) {
            Log.e("AddRoomRepository", "Unexpected error: ${e.localizedMessage}")
            emptyList()
        }
    }
}
