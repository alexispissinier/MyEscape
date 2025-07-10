package com.myescape.data.repositoryImpl

import android.graphics.Bitmap
import android.util.Log
import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.apollographql.apollo.api.Optional
import com.myescape.graphql.ExecuteinsertRoomPlayedMutation
import com.myescape.graphql.ExecuteupdateRoomPlayedMutation
import com.myescape.graphql.ExecutedeleteRoomPlayedMutation
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.ByteArrayOutputStream
import java.net.HttpURLConnection
import java.net.URL
import javax.inject.Inject

class AddRoomRepository @Inject constructor(
    private val apolloClient: ApolloClient
) {

    suspend fun addRoomToPlayed(
        userId: String,
        roomId: String,
        gameDate: String,
        gameDuration: Int,
        gameResult: String,
        gameRating: Int,
        gameImage: String,
        friendsStr: String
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

    suspend fun updateRoomToPlayed(
        roomUserId: String,
        gameDate: String,
        gameDuration: Int,
        gameResult: String,
        gameRating: Int,
        gameImage: String,
        friendsStr: String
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

    suspend fun deleteRoomPlayed(roomUserId: String): ApolloResponse<ExecutedeleteRoomPlayedMutation.Data> {
        val mutation = ExecutedeleteRoomPlayedMutation(roomUserId)
        return apolloClient.mutation(mutation).execute()
    }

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
}
