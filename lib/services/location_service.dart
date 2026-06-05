import 'package:geolocator/geolocator.dart';
import '../models/user_location.dart';

/// Get's users location
///
/// Checks if location services are enabled.
/// Checks location permissions
/// Requests permission
/// Returns user's latitude and longitude using device GPS.
class LocationService {
  Future<UserCoordinates> getCurrentLocation() async {
    // check permissions, and user config.
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw Exception('Location services are denied.');
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location services are permanently denied, check your devices settings.',
      );
    }

    // get location
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    return UserCoordinates(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }
}
