package com.myescape.core.util

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.Location
import android.util.Log
import androidx.core.content.ContextCompat
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import com.google.android.gms.tasks.CancellationTokenSource

object LocationManager {
    private var appContext: Context? = null

    // ✅ Shared last known location across entire app
    var lastLocation: Location? = null
        private set

    // Call this once, ideally from Application class or Hilt Module
    fun initialize(context: Context) {
        appContext = context.applicationContext
    }

    /**
     * Requests current location once, updates `lastLocation` if successful.
     */
    fun getCurrentLocation(callback: (Location?) -> Unit) {
        val context = appContext
        if (context == null) {
            Log.e("LocationManager", "❌ LocationManager not initialized!")
            callback(null)
            return
        }

        val fineGranted = ContextCompat.checkSelfPermission(
            context, Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        val coarseGranted = ContextCompat.checkSelfPermission(
            context, Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        if (!fineGranted && !coarseGranted) {
            Log.w("LocationManager", "❌ Location permission not granted.")
            callback(null)
            return
        }

        val fusedLocationClient = LocationServices.getFusedLocationProviderClient(context)
        val cancellationToken = CancellationTokenSource()

        fusedLocationClient.getCurrentLocation(
            Priority.PRIORITY_HIGH_ACCURACY,
            cancellationToken.token
        ).addOnSuccessListener { location ->
            if (location != null) {
                lastLocation = location // ✅ Cache it
            }
            callback(location)
        }.addOnFailureListener { exception ->
            exception.printStackTrace()
            callback(null)
        }
    }
}
