package com.example.hisper_assesment

import android.view.View
import android.view.ViewGroup
import android.view.SurfaceHolder
import android.view.SurfaceView
import android.hardware.Camera
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
import io.flutter.plugin.common.StandardMessageCodec

private const val VIDEO_CHANNEL = "com.example.hisper_assesment/video"
private const val LOCAL_VIEW_TYPE = "local-video-view"
private const val REMOTE_VIEW_TYPE = "remote-video-view"
private const val REMOTE_SAMPLE_URL =
    "https://samplelib.com/lib/preview/mp4/sample-5s.mp4"

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Register platform views
        flutterEngine
            .platformViewsController
            .registry
            .registerViewFactory(
                LOCAL_VIEW_TYPE,
                LocalVideoViewFactory()
            )

        flutterEngine
            .platformViewsController
            .registry
            .registerViewFactory(
                REMOTE_VIEW_TYPE,
                RemoteVideoViewFactory()
            )

        // Method channel for controlling mock call
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, VIDEO_CHANNEL)
            .setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
                when (call.method) {
                    "startLocalVideo" -> {
                        result.success(null)
                    }
                    "stopLocalVideo" -> {
                        result.success(null)
                    }
                    "startRemoteVideo" -> {
                        result.success(null)
                    }
                    "stopRemoteVideo" -> {
                        result.success(null)
                    }
                    "toggleMute" -> {
                        result.success(null)
                    }
                    "toggleCamera" -> {
                        result.success(null)
                    }
                    "connectRemoteUser" -> {
                        val meetingId = call.argument<String>("meetingId") ?: ""
                        val remoteView = RemoteMockPlatformView.currentInstance
                        if (remoteView != null) {
                            remoteView.connectRemote(meetingId)
                        } else {
                            RemoteMockPlatformView.pendingMeetingId = meetingId
                        }
                        result.success(null)
                    }
                    "disconnectRemoteUser" -> {
                        RemoteMockPlatformView.pendingMeetingId = null
                        RemoteMockPlatformView.currentInstance?.disconnectRemote()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}

// --- Platform view factories and views ---

class LocalVideoViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: android.content.Context, viewId: Int, args: Any?): PlatformView {
        return LocalCameraPlatformView(context)
    }
}

class RemoteVideoViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: android.content.Context, viewId: Int, args: Any?): PlatformView {
        return RemoteMockPlatformView(context)
    }
}

class LocalCameraPlatformView(context: android.content.Context) : PlatformView, SurfaceHolder.Callback {
    private val surfaceView: SurfaceView = SurfaceView(context)
    private var camera: Camera? = null

    init {
        surfaceView.layoutParams = ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.MATCH_PARENT
        )
        surfaceView.holder.addCallback(this)
    }

    override fun getView(): View = surfaceView

    override fun dispose() {
        stopCamera()
    }

    private fun startCamera(holder: SurfaceHolder) {
        try {
            camera = Camera.open(Camera.CameraInfo.CAMERA_FACING_FRONT)
            camera?.setPreviewDisplay(holder)
            camera?.setDisplayOrientation(90)
            camera?.startPreview()
        } catch (e: Exception) {
            e.printStackTrace()
            stopCamera()
        }
    }

    private fun stopCamera() {
        try {
            camera?.stopPreview()
        } catch (_: Exception) {
        }
        camera?.release()
        camera = null
    }

    override fun surfaceCreated(holder: SurfaceHolder) {
        startCamera(holder)
    }

    override fun surfaceChanged(holder: SurfaceHolder, format: Int, width: Int, height: Int) {
        // Restart preview on surface changes
        if (holder.surface == null) return
        try {
            camera?.stopPreview()
        } catch (_: Exception) {
        }
        startCamera(holder)
    }

    override fun surfaceDestroyed(holder: SurfaceHolder) {
        stopCamera()
    }
}

class RemoteMockPlatformView(context: android.content.Context) : PlatformView, SurfaceHolder.Callback {
    private val surfaceView: SurfaceView = SurfaceView(context)
    private var mediaPlayer: MediaPlayer? = null
    private var shouldStart = false

    companion object {
        var currentInstance: RemoteMockPlatformView? = null
            private set
        var pendingMeetingId: String? = null
    }

    init {
        surfaceView.layoutParams = ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.MATCH_PARENT
        )
        surfaceView.holder.addCallback(this)
        currentInstance = this
        pendingMeetingId?.let {
            connectRemote(it)
        }
    }

    fun connectRemote(meetingId: String) {
        pendingMeetingId = meetingId
        if (surfaceView.holder.surface.isValid) {
            startRemoteStream()
        } else {
            shouldStart = true
        }
    }

    fun disconnectRemote() {
        shouldStart = false
        stopRemoteStream()
        pendingMeetingId = null
    }

    private fun startRemoteStream() {
        if (mediaPlayer != null) return
        mediaPlayer = MediaPlayer().apply {
            setDataSource(surfaceView.context, Uri.parse(REMOTE_SAMPLE_URL))
            isLooping = true
            setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_MOVIE)
                    .build()
            )
            setSurface(surfaceView.holder.surface)
            setOnPreparedListener { it.start() }
            prepareAsync()
        }
    }

    private fun stopRemoteStream() {
        mediaPlayer?.stop()
        mediaPlayer?.release()
        mediaPlayer = null
    }

    override fun getView(): View = surfaceView

    override fun dispose() {
        stopRemoteStream()
        if (currentInstance == this) {
            currentInstance = null
        }
    }

    override fun surfaceCreated(holder: SurfaceHolder) {
        if (shouldStart) {
            shouldStart = false
            startRemoteStream()
        }
    }

    override fun surfaceChanged(holder: SurfaceHolder, format: Int, width: Int, height: Int) {
        // no-op
    }

    override fun surfaceDestroyed(holder: SurfaceHolder) {
        stopRemoteStream()
    }
}
