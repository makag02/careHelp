import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/care_location_provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/care_location.dart';
import '../services/api_keys.dart';

/// Screen for finding nearby healthcare locations.
///
/// This screen connects to CareLocationProvider, which handles the
/// Geoapify API request and stores coords/loading/error/location state.
///

class FindCareScreen extends StatelessWidget {
  const FindCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Gets translated text from Flutter localization.
    final l10n = AppLocalizations.of(context)!;

    // Watches CareLocationProvider so this screen rebuilds when
    // locations, loading state, or error state changes.
    final provider = context.watch<CareLocationProvider>();

    // determine what button icon to show
    final hasUserLocation =
        provider.userLatitude != null && provider.userLongitude != null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.findCareTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!provider.isLoading)
              ElevatedButton(
                onPressed: () {
                  context
                      .read<CareLocationProvider>()
                      .loadNearbyCareLocationsFromGps();
                },
                child: Text(
                  hasUserLocation ? l10n.updateLocation : l10n.useMyLocation,
                ),
              ),

            const SizedBox(height: 16),

            // Show loading text while Geoapify request is running
            if (provider.isLoading)
              Text(l10n.loadingLocations)
            // Show error message if the Geoapify request failed
            else if (provider.errorMessage != null)
              Text(provider.errorMessage!)
            // Otherwise, show the list of returned healthcare locations
            else
              // LocationCardView(provider: provider), // list view
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      flex: 2,
                      child: LocationMapView(provider: provider),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Displays the Geoapify map with markers for nearby healthcare locations.
///
/// This view depends on CareLocationProvider having the user's latitude
/// and longitude saved after loading nearby care locations.
class LocationMapView extends StatelessWidget {
  final CareLocationProvider provider;

  const LocationMapView({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.userLatitude == null || provider.userLongitude == null) {
      return const Center(
        child: Text('Use your location to show nearby care on the map.'),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CareMapView(
        userLatitude: provider.userLatitude!,
        userLongitude: provider.userLongitude!,
        locations: provider.locations,
      ),
    );
  }
}

/// Builds the map to display by fetching tile's from Geoapify.
/// Should be Called by LocationMapView since CareLocationProvider
/// should have the necessary data to start building the map.
class CareMapView extends StatelessWidget {
  final double userLatitude;
  final double userLongitude;
  final List<CareLocation> locations;

  const CareMapView({
    super.key,
    required this.userLatitude,
    required this.userLongitude,
    required this.locations,
  });

  @override
  Widget build(BuildContext context) {
    final userPoint = LatLng(userLatitude, userLongitude);
    return FlutterMap(
      options: MapOptions(initialCenter: userPoint, initialZoom: 14),
      children: [
        TileLayer(
          urlTemplate:
              'https://maps.geoapify.com/v1/tile/osm-bright/{z}/{x}/{y}.png?apiKey=$geoapifyApiKey',
          userAgentPackageName: 'com.example.carehelp',
        ),
        MapMarker(userPoint: userPoint, locations: locations),
      ],
    );
  }
}

/// Widget to represent a marker pulled from locations[] of GEOapify data
/// of a care location
class MapMarker extends StatelessWidget {
  const MapMarker({
    super.key,
    required this.userPoint,
    required this.locations,
  });

  final LatLng userPoint;
  final List<CareLocation> locations;

  @override
  Widget build(BuildContext context) {
    return MarkerLayer(
      markers: [
        Marker(
          point: userPoint,
          width: 48,
          height: 48,
          child: const Icon(Icons.my_location, size: 36),
        ),
        for (final location in locations)
          Marker(
            point: LatLng(location.latitude, location.longitude),
            width: 48,
            height: 48,
            child: GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      content: _LocationDetails(location: location),
                    );
                  },
                );
              },
              child: const Icon(Icons.local_hospital, size: 36),
            ),
          ),
      ],
    );
  }
}

/// A dialog overlay of the map menu and shows the details of the location that's clicked on.
/// Can click on website to lead user to browser and phone to lead user to devices phone app.
class _LocationDetails extends StatelessWidget {
  final CareLocation location;

  const _LocationDetails({required this.location});

  Future<void> _openPhone(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openWebsite(String website) async {
    final uri = Uri.parse(
      website.startsWith('http') ? website : 'https://$website',
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final distanceText = location.distance == null
        ? null
        : '${(location.distance! / 1609.34).toStringAsFixed(1)} ${l10n.distanceAway}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(location.name, style: Theme.of(context).textTheme.titleLarge),
        Text(location.address),
        const SizedBox(height: 8),
        if (distanceText != null) ...[
          const SizedBox(height: 8),
          Text(distanceText),
        ],
        if (location.phone != null) ...[
          const SizedBox(height: 8),
          InkWell(
            onTap: () {
              _openPhone(location.phone!);
            },
            child: Text(
              '${l10n.phone} ${location.phone}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],

        if (location.website != null) ...[
          const SizedBox(height: 8),
          InkWell(
            onTap: () {
              _openWebsite(location.website!);
            },
            child: Text(
              '${l10n.website}: ${location.website}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Close'),
          ),
        ),
      ],
    );
  }
}