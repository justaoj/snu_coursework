package com.example.locationdemo

import android.Manifest
import android.content.pm.PackageManager
import android.graphics.Color
import android.location.Location
import android.os.Bundle
import android.os.Looper
import android.widget.TextView
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import com.google.android.gms.location.LocationCallback
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationResult
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import com.google.android.gms.maps.CameraUpdateFactory
import com.google.android.gms.maps.GoogleMap
import com.google.android.gms.maps.SupportMapFragment
import com.google.android.gms.maps.model.LatLng
import com.google.android.gms.maps.model.PolylineOptions

class MainActivity : AppCompatActivity() {
    private lateinit var locationTextView: TextView
    private val fusedLocationClient by lazy { LocationServices.getFusedLocationProviderClient(this) }
    private var map: GoogleMap? = null
    private val pathPoints = mutableListOf<LatLng>()
    private var locationCallback: LocationCallback? = null

    private val permissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { grants ->
        if (grants[Manifest.permission.ACCESS_FINE_LOCATION] == true || grants[Manifest.permission.ACCESS_COARSE_LOCATION] == true) {
            showLastLocation()
            startLocationUpdates()
            enableMyLocationLayer()
        } else locationTextView.text = "Location permission denied. Allow it in App settings to continue."
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        locationTextView = findViewById(R.id.locationTextView)
        (supportFragmentManager.findFragmentById(R.id.map) as SupportMapFragment).getMapAsync { googleMap ->
            map = googleMap
            enableMyLocationLayer()
        }
        if (hasLocationPermission()) showLastLocation()
        else permissionLauncher.launch(arrayOf(Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION))
    }

    override fun onResume() {
        super.onResume()
        if (::locationTextView.isInitialized && hasLocationPermission()) startLocationUpdates()
    }

    override fun onPause() {
        locationCallback?.let { fusedLocationClient.removeLocationUpdates(it) }
        locationCallback = null
        super.onPause()
    }

    private fun hasLocationPermission() =
        ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED ||
            ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_COARSE_LOCATION) == PackageManager.PERMISSION_GRANTED

    private fun showLastLocation() {
        if (!hasLocationPermission()) return
        try {
            fusedLocationClient.lastLocation.addOnSuccessListener { location ->
                if (location != null) displayLocation(location)
                else locationTextView.text = "Location unavailable yet. Waiting for a fresh fix…"
            }.addOnFailureListener { locationTextView.text = "Could not get location: ${it.localizedMessage ?: "unknown error"}" }
        } catch (_: SecurityException) { locationTextView.text = "Location permission is required." }
    }

    private fun startLocationUpdates() {
        if (!hasLocationPermission() || locationCallback != null) return
        val request = LocationRequest.Builder(Priority.PRIORITY_HIGH_ACCURACY, 5_000L).setMinUpdateIntervalMillis(2_500L).build()
        locationCallback = object : LocationCallback() {
            override fun onLocationResult(result: LocationResult) { result.lastLocation?.let(::displayLocation) }
        }
        try { fusedLocationClient.requestLocationUpdates(request, locationCallback!!, Looper.getMainLooper()) }
        catch (_: SecurityException) { locationCallback = null; locationTextView.text = "Location permission is required." }
    }

    private fun displayLocation(location: Location) {
        locationTextView.text = "Location: ${location.latitude}, ${location.longitude}"
        val point = LatLng(location.latitude, location.longitude)
        pathPoints.add(point)
        map?.let { googleMap ->
            googleMap.clear()
            if (pathPoints.size > 1) googleMap.addPolyline(PolylineOptions().addAll(pathPoints).color(Color.BLUE).width(10f))
            googleMap.animateCamera(CameraUpdateFactory.newLatLngZoom(point, 16f))
            enableMyLocationLayer()
        }
    }

    private fun enableMyLocationLayer() {
        val googleMap = map ?: return
        if (!hasLocationPermission()) return
        try { googleMap.isMyLocationEnabled = true } catch (_: SecurityException) { }
    }
}
