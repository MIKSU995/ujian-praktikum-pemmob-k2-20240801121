import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/main.dart';
import 'package:ujian_praktikum/models/room_booking.dart';
import 'package:ujian_praktikum/screens/detail_reservasi_screen.dart';
import 'package:ujian_praktikum/l10n/app_localizations.dart';

void main() {
  // 1. Unit Test Model (RoomBooking.fromJson)
  test('Unit Test 1: Konversi JSON menjadi objek RoomBooking', () {
    final jsonSample = {
      'id': 1,
      'roomName': 'Ruang Diskusi Perpus B',
      'bookerName': 'Fahmi Hartanto',
      'notes': 'Diskusi kelompok Pemrograman Mobile',
      'isBooked': true,
      'latitude': -6.178306,
      'longitude': 106.974210,
    };

    final room = RoomBooking.fromJson(jsonSample);

    expect(room.id, 1);
    expect(room.roomName, 'Ruang Diskusi Perpus B');
    expect(room.bookerName, 'Fahmi Hartanto');
    expect(room.isBooked, true);
    expect(room.latitude, -6.178306);
  });

  // 2. Unit Test Ringkasan Reservasi
  test('Unit Test 2: Hitung jumlah ruang berstatus isBooked == true', () {
    final listRuang = [
      RoomBooking(
        id: 1,
        roomName: 'Ruang A',
        bookerName: 'Fahmi',
        notes: 'Catatan A',
        isBooked: true,
        latitude: -6.17,
        longitude: 106.97,
      ),
      RoomBooking(
        id: 2,
        roomName: 'Ruang B',
        bookerName: '',
        notes: 'Catatan B',
        isBooked: false,
        latitude: -6.17,
        longitude: 106.97,
      ),
    ];

    expect(RoomBooking.countBookedRooms(listRuang), 1);

    // Simulasi pembatalan reservasi Ruang A
    listRuang[0] = listRuang[0].copyWith(bookerName: '', isBooked: false);
    expect(RoomBooking.countBookedRooms(listRuang), 0);
  });

  // 3. Widget Test Antarmuka: Judul AppBar #121 & validasi form kosong
  testWidgets('Widget Test 3: Judul AppBar #121 & validasi form kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudyRoomApp());
    await tester.pumpAndSettle();

    // Uji judul AppBar memuat format #121
    expect(find.textContaining('#121'), findsOneWidget);

    // Uji validasi form reservasi (nama pemesan tidak boleh kosong)
    final dummyRoom = RoomBooking(
      id: 1,
      roomName: 'Ruang Uji',
      bookerName: '',
      notes: 'Wi-Fi',
      isBooked: false,
      latitude: -6.178306,
      longitude: 106.974210,
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DetailReservasiScreen(room: dummyRoom),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('btn_confirm_book')));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
  });
}