import 'package:geolocator/geolocator.dart';

class LbsService {
  static const double fallbackLat = -6.178306;
  static const double fallbackLng = 106.974210;

  static Future<Map<String, double>> getCurrentCoordinates() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return {'latitude': fallbackLat, 'longitude': fallbackLng};
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 4),
        ),
      );
      return {'latitude': pos.latitude, 'longitude': pos.longitude};
    } catch (_) {
      return {'latitude': fallbackLat, 'longitude': fallbackLng};
    }
  }
}