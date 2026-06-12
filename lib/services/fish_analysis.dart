import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/detection_box.dart';
import '../models/freshness_result.dart';
import '../utils/constants.dart';

class AnalysisResponse {
  final List<DetectionBox> detections;
  final FreshnessResult? freshnessResult;

  AnalysisResponse({
    required this.detections,
    required this.freshnessResult,
  });
}

class FishAnalysisService {
  // =====================================================
  // ANALYZE FISH FRESHNESS (BACKEND API REQUEST)
  // =====================================================

  Future<AnalysisResponse> analyzeFish(File imageFile) async {
    try {
      final uri = Uri.parse("$apiBaseUrl/predict");
      final request = http.MultipartRequest("POST", uri);

      // Attach raw image file
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          imageFile.path,
        ),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode != 200) {
        throw HttpException(
          "Server returned error code ${response.statusCode}: ${response.body}",
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['status'] != 'success') {
        throw Exception("API returned unsuccessful status: ${decoded['status']}");
      }

      final data = decoded['data'] as Map<String, dynamic>;
      final conclusion = data['conclusion'] as Map<String, dynamic>;
      final rawDetections = data['detections'] as List<dynamic>;

      // 1. Parse Detections
      final List<DetectionBox> detections = [];
      for (final raw in rawDetections) {
        final map = raw as Map<String, dynamic>;
        detections.add(DetectionBox.fromApiMap(map));
      }

      final finalStatusScore = conclusion['final_status_score'] as int;

      // 2. Handle cases where eye/gill not detected
      if (finalStatusScore == -1 || detections.isEmpty) {
        return AnalysisResponse(
          detections: [],
          freshnessResult: null,
        );
      }

      // 3. Calculate averaged confidence score, estimated storage hours, and status index
      double sumConf = 0.0;
      double sumHours = 0.0;
      double sumStatusIdx = 0.0;

      for (final raw in rawDetections) {
        final map = raw as Map<String, dynamic>;
        sumConf += ((map['conf'] ?? 0) as num).toDouble() / 100.0;
        sumHours += ((map['jam'] ?? 0) as num).toDouble();
        sumStatusIdx += ((map['idx'] ?? 0) as num).toDouble();
      }

      final double avgConf = sumConf / rawDetections.length;
      final double avgHours = sumHours / rawDetections.length;
      final double avgStatusIdx = sumStatusIdx / rawDetections.length;

      // Map rounded status index to target freshness status label
      final int roundedStatusIdx = avgStatusIdx.round().clamp(0, 3);
      final List<String> targetNames = ['Busuk', 'Mulai Busuk', 'Cukup Segar', 'Segar'];
      final String statusLabel = targetNames[roundedStatusIdx];

      final freshnessResult = FreshnessResult(
        freshnessLabel: statusLabel,
        freshnessScore: avgConf,
        estimatedHours: avgHours,
      );

      return AnalysisResponse(
        detections: detections,
        freshnessResult: freshnessResult,
      );
    } catch (e) {
      debugPrint("❌ Error in FishAnalysisService.analyzeFish: $e");
      rethrow;
    }
  }
}