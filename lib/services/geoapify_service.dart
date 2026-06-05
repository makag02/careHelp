import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/care_location.dart';

// Service class for calling the Geoapify Places API.
//
// This file is responsible for building the API request,
// sending the HTTP request, checking for errors, and converting
// Geoapify JSON results into CareLocation model objects.

class GeoapifyService {
  /// Base endpoint Geoapify Places API
  static const String _baseUrl = 'https://api.geoapify.com/v2/places';

  final String apiKey;

  // Create our service getter
  const GeoapifyService({required this.apiKey});

  /// Searches for nearby healthcare locations around the given coordinates.
  /// Parameters:
  ///  latitude: user's latitude
  ///  longitude: user's longitude
  ///  radiusMeters: search radius around the user
  ///  limit: maximum number of locations to return
  ///
  /// Geoapify's circle filter uses this format:
  ///
  /// text
  /// circle:longitude,latitude,radius
  ///
  /// The API uses longitude before latitude, so the order is:
  ///
  /// dart
  /// 'filter': 'circle:$longitude,$latitude,$radiusMeters'
  ///
  /// Returns a list of CareLocation objects parsed from Geoapify results.
  Future<List<CareLocation>> fetchNearbyCareLocations({
    required double latitude,
    required double longitude,
    int radiusMeters = 5000,
    int limit = 20,
  }) async {
    // Build the full url
    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        // Search for healthcare-related places.
        'categories': 'healthcare',

        // Limit results to a circle around the user's location.
        // Format: circle:longitude,latitude,radiusInMeters
        'filter': 'circle:$longitude,$latitude,$radiusMeters',

        // Prefer results closer to the user's location.
        // Format: proximity:longitude,latitude
        'bias': 'proximity:$longitude,$latitude',

        // Limit how many places Geoapify returns.
        'limit': limit.toString(),

        // Geoapify API key.
        'apiKey': apiKey,
      },
    );
    // Send GET request
    final response = await http.get(uri);

    // Error check
    if (response.statusCode != 200) {
      throw Exception(
        'Geaoapify request failed with status ${response.statusCode}',
      );
    }

    // Decode response into Map
    final data = jsonDecode(response.body) as Map<String, dynamic>;

    // Geoapify returns locations inside 'features'
    final features = data['features'] as List<dynamic>? ?? [];

    // Convert feature into a CareLocation
    return features
        .map(
          (feature) =>
              CareLocation.fromGeoapifyFeature(feature as Map<String, dynamic>),
        )
        .toList();
  }
}
