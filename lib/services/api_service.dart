import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/room_booking.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  static const List _katalogRuangKampus = [
    {
      'nama': 'Ruang Diskusi Perpustakaan A',
      'fasilitas': 'Perpustakaan Lt. 2 • Wi-Fi, Whiteboard, AC, 6 Kursi',
    },
    {
      'nama': 'Ruang Kolaborasi Digital B',
      'fasilitas': 'Gedung Utama Lt. 3 • Smart TV, AC, Stopkontak, 8 Kursi',
    },
    {
      'nama': 'Bilik Riset Mahasiswa C',
      'fasilitas': 'Perpustakaan Lt. 3 • Kedap Suara, Meja Bundar, 4 Kursi',
    },
    {
      'nama': 'Ruang Seminar Mini D',
      'fasilitas': 'Gedung Utama Lt. 1 • Proyektor, Papan Kaca, 12 Kursi',
    },
    {
      'nama': 'Ruang Belajar Mandiri E',
      'fasilitas': 'Perpustakaan Lt. 1 • AC, Lampu Baca, Wi-Fi, 6 Kursi',
    },
  ];

  static Future<List<RoomBooking>> getInitialRooms() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl?_limit=5'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List rawList = jsonDecode(response.body);
        return List.generate(rawList.length, (i) {
          final item = rawList[i];
          final ruang = _katalogRuangKampus[i % _katalogRuangKampus.length];
          return RoomBooking(
            id: item['id'] as int,
            roomName: ruang['nama'] as String,
            bookerName: '',
            notes: ruang['fasilitas'] as String,
            isBooked: false,
            latitude: -6.178306,
            longitude: 106.974210,
          );
        });
      }
    } catch (_) {}

    return List.generate(5, (i) {
      final ruang = _katalogRuangKampus[i];
      return RoomBooking(
        id: i + 1,
        roomName: ruang['nama'] as String,
        bookerName: '',
        notes: ruang['fasilitas'] as String,
        isBooked: false,
        latitude: -6.178306,
        longitude: 106.974210,
      );
    });
  }

  static Future<bool> postBooking(RoomBooking booking) async {
    try {
      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(booking.toJson(nim: '20240801121')),
          )
          .timeout(const Duration(seconds: 5));
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> deleteRoom(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/$id'))
          .timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}