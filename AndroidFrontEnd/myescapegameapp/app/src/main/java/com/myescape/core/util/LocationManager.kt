package com.myescape.core.util

import android.annotation.SuppressLint
import android.content.Context
import android.location.Location
import androidx.compose.runtime.*
import com.google.accompanist.permissions.*
import com.google.android.gms.location.*

sealed class LocationStatus {
    object Idle : LocationStatus()
    object Loading : LocationStatus()
    data class Success(val lat: Double, val lon: Double) : LocationStatus()
    data class Error(val message: String) : LocationStatus()
}

@OptIn(ExperimentalPermissionsApi::class)
@Composable
fun rememberLocationManager(context: Context): State<LocationStatus> {
    val locationPermission = rememberPermissionState(android.Manifest.permission.ACCESS_FINE_LOCATION)
    var locationStatus by remember { mutableStateOf<LocationStatus>(LocationStatus.Idle) }

    // Call this function when permission is granted
    LaunchedEffect(locationPermission.status) {
        if (locationPermission.status.isGranted) {
            locationStatus = LocationStatus.Loading
            fetchLocation(context) { result ->
                locationStatus = result
            }
        }
    }

    // Return the current location status
    return rememberUpdatedState(locationStatus)
}

@SuppressLint("MissingPermission")
private fun fetchLocation(context: Context, onResult: (LocationStatus) -> Unit) {
    val fusedLocationClient = LocationServices.getFusedLocationProviderClient(context)

    fusedLocationClient.lastLocation
        .addOnSuccessListener { location: Location? ->
            if (location != null) {
                onResult(LocationStatus.Success(location.latitude, location.longitude))
            } else {
                onResult(LocationStatus.Error("Location not available"))
            }
        }
        .addOnFailureListener {
            onResult(LocationStatus.Error("Failed to get location"))
        }
}
