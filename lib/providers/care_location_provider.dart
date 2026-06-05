import 'package:flutter/material.dart';

import '../models/care_location.dart';
import '../services/geoapify_service.dart';
import '../services/location_service.dart';

/// Provider for managing healthcare location search state
///
/// Provider connects Find Care view to GeoapifyService
/// Provider stores nearby care, locations, loading state, user location, and error messages
/// UI should read provider to decide what to display

class CareLocationProvider extends ChangeNotifier {
  // Service to call Geoapify places API.
  final GeoapifyService geoapifyService;
  final LocationService locationService;

  // track location for map use
  double? _userLatitude;
  double? _userLongitude;

  double? get userLatitude => _userLatitude;
  double? get userLongitude => _userLongitude;

  // Creates a provider
  CareLocationProvider({
    required this.geoapifyService,
    required this.locationService,
  });

  // Storage for healthcare locations
  List<CareLocation> _locations = [];

  // Flag to see if app is loading locations
  bool _isLoading = false;

  // Error message if search fails
  String? _errorMessage;

  // Read-only list of nearby CareLoactions
  List<CareLocation> get locations {
    return List.unmodifiable(_locations);
  }

  // Getter to see if is loading
  bool get isLoading {
    return _isLoading;
  }

  // Getter for error message
  String? get errorMessage {
    return _errorMessage;
  }

  /// Loads nearby healthcare locations using coords
  ///
  /// Should be called by FindCareScreen after app has gotten users
  /// location coords
  Future<void> loadNearbyCareLocationsFromGps() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final coords = await locationService.getCurrentLocation();

      _userLatitude = coords.latitude;
      _userLongitude = coords.longitude;

      _locations = await geoapifyService.fetchNearbyCareLocations(
        latitude: coords.latitude,
        longitude: coords.longitude,
      );
    } catch (error) {
      // On failure store error and clear old results
      _errorMessage = error.toString();
      _locations = [];
    }
    _isLoading = false;
    notifyListeners();
  }
}
