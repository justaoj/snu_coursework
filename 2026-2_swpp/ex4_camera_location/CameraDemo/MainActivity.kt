package com.example.camerademo

import android.Manifest
import android.content.ContentValues
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Matrix
import android.os.Bundle
import android.os.Environment
import android.provider.MediaStore
import android.view.Surface
import android.view.View
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageAnalysis
import androidx.camera.core.ImageCapture
import androidx.camera.core.ImageCaptureException
import androidx.camera.core.ImageProxy
import androidx.camera.core.Preview
import androidx.camera.core.UseCase
import androidx.camera.core.resolutionselector.ResolutionSelector
import androidx.camera.core.resolutionselector.ResolutionStrategy
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.core.content.ContextCompat
import androidx.lifecycle.LifecycleOwner
import org.tensorflow.lite.Interpreter
import org.tensorflow.lite.support.common.FileUtil
import java.io.IOException
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

class MainActivity : AppCompatActivity() {
    // Advance this as each exercise is completed: 4 = camera switch, 5 = capture, 6 = inference.
    private val currentExercise = 6
    private lateinit var previewView: PreviewView
    private lateinit var classTextView: TextView
    private lateinit var cameraExecutor: ExecutorService
    private var imageCapture: ImageCapture? = null
    private var tflite: Interpreter? = null
    private var labels: List<String> = emptyList()
    private var lensFacing = CameraSelector.LENS_FACING_BACK
    private var cameraProvider: ProcessCameraProvider? = null

    private val requestCameraPermission = registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
        if (granted) startCamera() else classTextView.text = "Camera permission is required to use this demo."
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        previewView = findViewById(R.id.previewer)
        classTextView = findViewById(R.id.classTextView)
        findViewById<View>(R.id.exerciseControls).visibility = if (currentExercise >= 4) View.VISIBLE else View.GONE
        findViewById<View>(R.id.switchCameraButton).visibility = if (currentExercise >= 4) View.VISIBLE else View.GONE
        findViewById<View>(R.id.takePictureButton).visibility = if (currentExercise >= 5) View.VISIBLE else View.GONE
        classTextView.visibility = if (currentExercise >= 6) View.VISIBLE else View.GONE
        cameraExecutor = Executors.newSingleThreadExecutor()
        loadModel()
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) startCamera()
        else requestCameraPermission.launch(Manifest.permission.CAMERA)
    }

    private fun loadModel() {
        try {
            val model = FileUtil.loadMappedFile(this, "mobilenet.tflite")
            labels = FileUtil.loadLabels(this, "ImageNetLabels.txt")
            tflite = Interpreter(model)
            classTextView.text = "Point the camera at an object to classify it"
        } catch (e: Exception) {
            tflite = null
            classTextView.text = "Add mobilenet.tflite and ImageNetLabels.txt to app/src/main/assets for Exercise 6"
        }
    }

    private fun startCamera() {
        val providerFuture = ProcessCameraProvider.getInstance(this)
        providerFuture.addListener({
            try {
                cameraProvider = providerFuture.get()
                bindUseCases()
            } catch (e: Exception) {
                classTextView.text = "Could not start camera: ${e.localizedMessage ?: "camera unavailable"}"
            }
        }, ContextCompat.getMainExecutor(this))
    }

    private fun bindUseCases() {
        val provider = cameraProvider ?: return
        val selector = CameraSelector.Builder().requireLensFacing(lensFacing).build()
        val preview = Preview.Builder().build().also { it.setSurfaceProvider(previewView.surfaceProvider) }
        val rotation = previewView.display?.rotation ?: Surface.ROTATION_0
        val capture = ImageCapture.Builder().setTargetRotation(rotation).build()
        val useCases = mutableListOf<UseCase>(preview, capture)
        if (currentExercise >= 6) {
            val analysis = ImageAnalysis.Builder()
                .setResolutionSelector(
                    ResolutionSelector.Builder().setResolutionStrategy(
                        ResolutionStrategy(android.util.Size(1280, 720), ResolutionStrategy.FALLBACK_RULE_CLOSEST_HIGHER_THEN_LOWER)
                    ).build()
                )
                .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
                .build()
            analysis.setAnalyzer(cameraExecutor) { image ->
                try { analyze(image) } catch (e: Exception) {
                    runOnUiThread { classTextView.text = "Inference error: ${e.localizedMessage ?: "unknown error"}" }
                } finally { image.close() }
            }
            useCases += analysis
        }
        try {
            provider.unbindAll()
            imageCapture = capture
            provider.bindToLifecycle(this as LifecycleOwner, selector, *useCases.toTypedArray())
        } catch (e: Exception) {
            classTextView.text = "Could not bind camera: ${e.localizedMessage ?: "camera unavailable"}"
        }
    }

    fun onSwitchCamera(view: View) {
        lensFacing = if (lensFacing == CameraSelector.LENS_FACING_BACK) CameraSelector.LENS_FACING_FRONT else CameraSelector.LENS_FACING_BACK
        bindUseCases()
    }

    fun onTakePicture(view: View) {
        val capture = imageCapture ?: run { Toast.makeText(this, "Camera is not ready yet", Toast.LENGTH_SHORT).show(); return }
        val stamp = SimpleDateFormat("yyyyMMdd_HHmmss", Locale.getDefault()).format(Date())
        val values = ContentValues().apply {
            put(MediaStore.Images.Media.DISPLAY_NAME, "Sensors_$stamp.jpg")
            put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg")
            put(MediaStore.Images.Media.DATE_TAKEN, System.currentTimeMillis())
            put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES)
        }
        val options = ImageCapture.OutputFileOptions.Builder(
            contentResolver, MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values
        ).build()
        capture.takePicture(options, cameraExecutor, object : ImageCapture.OnImageSavedCallback {
            override fun onImageSaved(result: ImageCapture.OutputFileResults) {
                runOnUiThread { Toast.makeText(this@MainActivity, "Image saved to Pictures", Toast.LENGTH_SHORT).show() }
            }
            override fun onError(exception: ImageCaptureException) {
                runOnUiThread { Toast.makeText(this@MainActivity, "Capture failed: ${exception.message}", Toast.LENGTH_LONG).show() }
            }
        })
    }

    private fun analyze(image: ImageProxy) {
        val interpreter = tflite ?: return
        if (image.format != android.graphics.ImageFormat.YUV_420_888) return
        val bitmap = imageToBitmap(image)
        val scaled = Bitmap.createScaledBitmap(bitmap, 224, 224, true)
        if (scaled !== bitmap) bitmap.recycle()
        val input = ByteBuffer.allocateDirect(224 * 224 * 3).order(ByteOrder.nativeOrder())
        for (y in 0 until 224) for (x in 0 until 224) {
            val pixel = scaled.getPixel(x, y)
            input.put(((pixel shr 16) and 0xff).toByte())
            input.put(((pixel shr 8) and 0xff).toByte())
            input.put((pixel and 0xff).toByte())
        }
        scaled.recycle()
        input.rewind()
        val output = Array(1) { ByteArray(1001) }
        interpreter.run(input, output)
        val (index, probability) = output[0].indices
            .map { it to ((output[0][it].toInt() and 0xff) / 255f) }
            .maxByOrNull { it.second } ?: return
        val rawLabel = labels.getOrNull(index).orEmpty()
        val name = (if (rawLabel.substringBefore(':').toIntOrNull() != null) rawLabel.substringAfter(':') else rawLabel)
            .trim().ifBlank { "class $index" }
        val confidence = if (probability > 0.85f) "" else " (low confidence)"
        runOnUiThread { classTextView.text = "Class: $name  •  Probability: ${"%.2f".format(Locale.US, probability)}$confidence" }
    }

    /** Convert YUV_420_888 while respecting each plane's row and pixel stride. */
    private fun imageToBitmap(image: ImageProxy): Bitmap {
        val yPlane = image.planes[0]; val uPlane = image.planes[1]; val vPlane = image.planes[2]
        val yBuffer = yPlane.buffer.duplicate(); val uBuffer = uPlane.buffer.duplicate(); val vBuffer = vPlane.buffer.duplicate()
        val width = image.width; val height = image.height
        val pixels = IntArray(width * height)
        for (row in 0 until height) for (col in 0 until width) {
            val y = yBuffer.get(row * yPlane.rowStride + col * yPlane.pixelStride).toInt() and 0xff
            val uvRow = (row / 2) * uPlane.rowStride
            val uvCol = (col / 2) * uPlane.pixelStride
            val u = (uBuffer.get(uvRow + uvCol).toInt() and 0xff) - 128
            val v = (vBuffer.get((row / 2) * vPlane.rowStride + (col / 2) * vPlane.pixelStride).toInt() and 0xff) - 128
            val yy = (y - 16).coerceAtLeast(0) * 1192
            val r = (yy + 1634 * v).coerceIn(0, 262143) shr 10
            val g = (yy - 833 * v - 400 * u).coerceIn(0, 262143) shr 10
            val b = (yy + 2066 * u).coerceIn(0, 262143) shr 10
            pixels[row * width + col] = (0xff shl 24) or (r shl 16) or (g shl 8) or b
        }
        val raw = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888)
        val degrees = image.imageInfo.rotationDegrees
        if (degrees == 0) return raw
        val matrix = Matrix().apply { postRotate(degrees.toFloat()) }
        val rotated = Bitmap.createBitmap(raw, 0, 0, raw.width, raw.height, matrix, true)
        raw.recycle()
        return rotated
    }

    override fun onDestroy() {
        super.onDestroy()
        cameraExecutor.shutdown()
        tflite?.close()
    }
}
