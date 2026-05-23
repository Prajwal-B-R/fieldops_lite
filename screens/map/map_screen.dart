import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../providers/asset_provider.dart';
import '../../models/asset.dart';

class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsAsync = ref.watch(assetStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Asset Map'),
      ),
      body: assetsAsync.when(
        data: (assets) {
          final center = assets.isNotEmpty
              ? LatLng(assets.first.latitude, assets.first.longitude)
              : const LatLng(12.9716, 77.5946);

          return FlutterMap(
            options: MapOptions(
              initialCenter: center,
              initialZoom: 10,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.fieldops_lite',
              ),
              MarkerLayer(
                markers: assets.map((a) => _buildMarker(context, a)).toList(),
              ),
            ],
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Error: $e',
              style: const TextStyle(color: Colors.red)),
        ),
      ),
    );
  }

  Marker _buildMarker(BuildContext context, Asset a) {
    Color markerColor;
    switch (a.status) {
      case 'Active':
        markerColor = Colors.green;
        break;
      case 'Under Maintenance':
        markerColor = Colors.orange;
        break;
      default:
        markerColor = Colors.grey;
    }

    return Marker(
      point: LatLng(a.latitude, a.longitude),
      width: 80,
      height: 80,
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.white),
                  const SizedBox(width: 8),
                  Text('${a.name} — ${a.status}'),
                ],
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Text(
                a.name,
                style: const TextStyle(
                    fontSize: 10, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.location_pin,
              color: markerColor,
              size: 36,
            ),
          ],
        ),
      ),
    );
  }
}