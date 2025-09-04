package com.myescape.presentation.favorite

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.widget.Toast
import androidx.compose.ui.res.stringResource
import com.apollographql.apollo.ApolloClient
import com.apollographql.apollo.api.ApolloResponse
import com.apollographql.apollo.exception.ApolloHttpException
import com.myescape.R
import com.myescape.core.util.AuthManager
import com.myescape.data.network.ApiInterface
import com.myescape.graphql.ExecuteupsertFavouriteRoomMutation
import com.myescape.graphql.RoomUsersQuery
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.withContext
import okhttp3.Dispatcher
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class FavoriteManager @Inject constructor(
    private val apolloClient: ApolloClient
) {
    private val _favoriteRoomIds = MutableStateFlow<List<String>>(emptyList())
    val favoriteRoomIds: StateFlow<List<String>> = _favoriteRoomIds

    suspend fun fetchFavorites() {
        try {
            val userId = AuthManager.getUserId() ?: ""
            val response = apolloClient.query(RoomUsersQuery(userId)).execute()
            Log.d("FavoriteManager", "✅ Loaded ${response.data?.roomUsers?.items} favorites")
            val ids = response.data?.roomUsers?.items?.mapNotNull { it.roomID as String? ?: "" } ?: emptyList()
            _favoriteRoomIds.value = ids
            Log.d("FavoriteManager", "✅ Loaded ${ids} favorites")
        } catch (e: Exception) {
            Log.e("FavoriteManager", "❌ Error fetching favorites", e)
        }
    }

    fun isRoomFavorite(roomId: String): Boolean {
        return _favoriteRoomIds.value.contains(roomId)
    }

    suspend fun toggleFavorite(context: Context, roomId: String) {
        val currentIds = _favoriteRoomIds.value
        Log.d("FavoriteManager", "🚀 toggleFavorite called for: $roomId")
        Log.d("FavoriteManager", "📦 Current favorites: $currentIds")

        val isFav = isRoomFavorite(roomId)
        Log.d("FavoriteManager", "🔁 Already favorite? $isFav")

        val newFavStatus = if (isFav) 0 else 1

        // Optimistically update
        _favoriteRoomIds.value = if (isFav) {
            currentIds.filterNot { it == roomId }
        } else {
            currentIds + roomId
        }

        // 🚀 Show toast directly on main thread
        Handler(Looper.getMainLooper()).post {
            Toast.makeText(
                context,
                if (isFav) context.getString(R.string.remove_favorite) else context.getString( R.string.add_favorite),
                Toast.LENGTH_SHORT
            ).show()
        }

        try {
            val userId = AuthManager.getUserId() ?: ""
            Log.d("FavoriteManager", "userId=$userId roomId=$roomId isFav=$newFavStatus")

            val mutation = ExecuteupsertFavouriteRoomMutation(userId, roomId, newFavStatus)
            val result = apolloClient.mutation(mutation).execute()
            Log.d("FavoriteManager", "✅ Toggle result: $result")
        } catch (e: ApolloHttpException) {
            Log.e(
                "FavoriteManager",
                "❌ ApolloHttpException - Status: ${e.statusCode}, Message: ${e.message}",
                e
            )

            // Revert optimistic update
            _favoriteRoomIds.value = if (isFav) {
                currentIds + roomId
            } else {
                currentIds.filterNot { it == roomId }
            }
        } catch (e: Exception) {
            Log.e("FavoriteManager", "❌ Failed to toggle favorite", e)

            // Revert if failed
            _favoriteRoomIds.value = if (isFav) {
                currentIds + roomId
            } else {
                currentIds.filterNot { it == roomId }
            }
        }
    }


}