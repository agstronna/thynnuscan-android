import 'package:flutter/material.dart';

// =====================================================
// APP COLORS
// =====================================================

const Color oceanBlue = Color(0xFF084E6B);

const Color primaryTeal = Color(0xFF1C838D);

const Color skyBlue = Color(0xFF90E0EF);

const Color sunOrange = Color(0xFFFB8500);

const Color lightBg = Color(0xFFF8FBFF);

const Color freshGreen = Color(0xFF2D6A4F);

// =====================================================
// MODEL CONFIG
// =====================================================

const int mobileNetInputSize = 224;

const int yoloInputSize = 640;

// =====================================================
// STORAGE ESTIMATION
// =====================================================

const double maxStorageHours = 18.0;

const double minStorageHours = 0.0;

// =====================================================
// YOLO LABELS
// =====================================================

const String eyeLabel = "mata";

const String gillLabel = "insang";

// =====================================================
// THRESHOLDS
// =====================================================

const double yoloConfidenceThreshold =
    0.5;

const double yoloNmsThreshold =
    0.45;

// =====================================================
// API CONFIG
// =====================================================

const String apiBaseUrl =
    "http://10.137.119.187:8000"; // IP Laptop Anda untuk koneksi HP Android Fisik