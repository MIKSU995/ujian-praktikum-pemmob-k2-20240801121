import 'package:flutter/material.dart';

class SplashOnboardingScreen extends StatelessWidget {
  final bool isEnglish;
  final VoidCallback onToggleLang;

  const SplashOnboardingScreen({
    super.key,
    required this.isEnglish,
    required this.onToggleLang,
  });

  String t(String idText, String enText) => isEnglish ? enText : idText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          TextButton.icon(
            onPressed: onToggleLang,
            icon: const Icon(Icons.language),
            label: Text(isEnglish ? 'EN' : 'ID'),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.meeting_room_rounded,
                  size: 84, color: Colors.tealAccent),
              const SizedBox(height: 20),
              Text(
                t('Portal Reservasi Ruang Diskusi',
                    'Study Room Booking Portal'),
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                t('Perpustakaan & Gedung Kampus Universitas Esa Unggul',
                    'Library & Campus Building Reservation System'),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 28),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Fahmi Hartanto',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text('NIM: 20240801121 (NIM Ganjil)'),
                      const SizedBox(height: 4),
                      Text(
                        t('Navigasi Drawer • GridView 2 Kolom • Dark Mode',
                            'Drawer Navigation • 2-Column GridView • Dark Mode'),
                        style: const TextStyle(
                            fontSize: 12, color: Colors.tealAccent),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/portal'),
                  icon: const Icon(Icons.login),
                  label: Text(t('Masuk ke Portal Reservasi Ruang',
                      'Enter Room Booking Portal')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}