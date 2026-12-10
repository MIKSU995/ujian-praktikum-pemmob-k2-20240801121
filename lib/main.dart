import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'screens/portal_screen.dart';

void main() => runApp(const StudyRoomApp());

class StudyRoomApp extends StatefulWidget {
  const StudyRoomApp({super.key});

  @override
  State<StudyRoomApp> createState() => _StudyRoomAppState();
}

class _StudyRoomAppState extends State<StudyRoomApp> {
  // NIM Ganjil (20240801121): Default Dark Mode & Bahasa Indonesia ('id')
  bool isDarkMode = true;
  Locale currentLocale = const Locale('id');

  void toggleTheme() => setState(() => isDarkMode = !isDarkMode);
  void toggleLocale() {
    setState(() {
      currentLocale = currentLocale.languageCode == 'id'
          ? const Locale('en')
          : const Locale('id');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Room Booking #121',
      locale: currentLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Ketentuan B: Warna Primer Oranye / Amber untuk NIM Ganjil
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.amber,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.amber,
        brightness: Brightness.dark,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(
              onToggleLocale: toggleLocale,
            ),
        '/portal': (context) => PortalUtamaScreen(
              isDarkMode: isDarkMode,
              currentLocale: currentLocale,
              onToggleTheme: toggleTheme,
              onToggleLocale: toggleLocale,
            ),
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  final VoidCallback onToggleLocale;
  const SplashScreen({super.key, required this.onToggleLocale});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            onPressed: onToggleLocale,
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.meeting_room, size: 80, color: Colors.amber),
              const SizedBox(height: 16),
              Text(l10n.appTitle,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Fahmi Hartanto • NIM: 20240801121'),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/portal'),
                child: Text(l10n.bookRoom),
              ),
            ],
          ),
        ),
      ),
    );
  }
}