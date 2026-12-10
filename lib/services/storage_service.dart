import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/room_booking.dart';

class StorageService {
  static const String _fileName = 'room_bookings.json';

  static Future<File> _getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  static Future<void> saveRooms(List<RoomBooking> rooms) async {
    final jsonString =
        jsonEncode(rooms.map((r) => r.toJson(nim: '20240801121')).toList());

    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_fileName, jsonString);
      return;
    }

    final file = await _getLocalFile();
    await file.writeAsString(jsonString);
  }

  static Future<List<RoomBooking>> loadRooms() async {
    try {
      String? rawJson;
      if (kIsWeb) {
        final prefs = await SharedPreferences.getInstance();
        rawJson = prefs.getString(_fileName);
      } else {
        final file = await _getLocalFile();
        if (await file.exists()) {
          rawJson = await file.readAsString();
        }
      }

      if (rawJson == null || rawJson.isEmpty) return [];
      final List decoded = jsonDecode(rawJson);
      return decoded.map((e) => RoomBooking.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }
}