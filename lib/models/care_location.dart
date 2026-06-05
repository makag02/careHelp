/// Example: clinic name, address, latitude, longitude, phone number, website, categories, and distance.
///
/// Data model for one healthcare location returne by Geoapify.
///
/// A CareLocation should be a clinic, hospital, urgent care, or other healthcare location

class CareLocation {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String? phone;
  final String? website;
  final double? distance;

  // Creates a CareLocation
  const CareLocation({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.phone,
    this.website,
    this.distance,
  });

  /// Factory constructor to create a CareLocatoin from one Geoapify feature
  ///
  /// Geoapify returns results as a JSON style feature map
  /// The feature contains:
  ///  properties: palce details such as name, adress, phone and website
  ///  geometry: coordinate data (lat, long)
  ///
  /// If optional fields (phone, website) are missing, fallback vals are used so app
  /// can still display location.
  factory CareLocation.fromGeoapifyFeature(Map<String, dynamic> feature) {
    final properties = feature['properties'] as Map<String, dynamic>? ?? {};
    final geometry = feature['geometry'] as Map<String, dynamic>? ?? {};
    final coordinates = geometry['coordinates'] as List<dynamic>? ?? [0, 0];

    // Geoapify holds original OSM/Wikidata attributes under datasource.raw
    final datasource = properties['datasource'] as Map<String, dynamic>? ?? {};
    final rawData = datasource['raw'] as Map<String, dynamic>? ?? {};

    return CareLocation(
      id: properties['place_id']?.toString() ?? '',
      name: properties['name']?.toString() ?? 'Unknown location',
      address: properties['formatted']?.toString() ?? 'No address available',
      latitude: (coordinates[1] as num).toDouble(),
      longitude: (coordinates[0] as num).toDouble(),
      // Extracting the phone securely from the raw data mapping
      phone:
          rawData['phone']?.toString() ?? rawData['contact:phone']?.toString(),
      // Checking both Geoapify's formatted website and raw source data
      website:
          properties['website']?.toString() ?? rawData['website']?.toString(),
      // straight line distance from coords that's returned by Geoapify
      distance: properties['distance'] != null
          ? (properties['distance'] as num).toDouble()
          : null,
    );
  }
}
