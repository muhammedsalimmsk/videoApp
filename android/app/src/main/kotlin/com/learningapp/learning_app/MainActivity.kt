package com.learningapp.learning_app

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Configure ExoPlayer to allow cleartext HTTP
        System.setProperty("http.agent", "ExoPlayer")
    }
}
