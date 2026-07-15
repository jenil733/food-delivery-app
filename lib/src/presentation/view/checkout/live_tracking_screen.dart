import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  static const _fallbackDestination = LatLng(13.0418, 80.2341);
  static const _fallbackRider = LatLng(13.0471, 80.2408);
  static const _fallbackRestaurant = LatLng(13.0525, 80.2498);

  final MapController _mapController = MapController();
  LatLng _destination = _fallbackDestination;
  LatLng _rider = _fallbackRider;
  LatLng _restaurant = _fallbackRestaurant;
  bool _locating = true;
  String? _locationMessage;

  List<LatLng> get _route => [
    _restaurant,
    _between(_restaurant, _rider, .35),
    _between(_restaurant, _rider, .7),
    _rider,
    _between(_rider, _destination, .55),
    _destination,
  ];

  LatLng _between(LatLng start, LatLng end, double amount) => LatLng(
    start.latitude + (end.latitude - start.latitude) * amount,
    start.longitude + (end.longitude - start.longitude) * amount,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _useDeviceLocation());
  }

  Future<void> _useDeviceLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (mounted) {
          setState(() {
            _locating = false;
            _locationMessage = 'Location is off — showing delivery area';
          });
        }
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          setState(() {
            _locating = false;
            _locationMessage = 'Allow location for precise tracking';
          });
        }
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      final destination = LatLng(position.latitude, position.longitude);
      final rider = LatLng(position.latitude + .003, position.longitude + .002);
      final restaurant = LatLng(
        position.latitude + .008,
        position.longitude + .007,
      );

      if (!mounted) return;
      setState(() {
        _destination = destination;
        _rider = rider;
        _restaurant = restaurant;
        _locating = false;
        _locationMessage = 'Using your precise location';
      });
      _mapController.move(destination, 15.5);
    } catch (_) {
      if (mounted) {
        setState(() {
          _locating = false;
          _locationMessage = 'Showing the latest delivery location';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Live Tracking',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: Stack(
        children: [
          FlutterMap(
            key: const Key('liveDeliveryMap'),
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: _fallbackRider,
              initialZoom: 14.2,
              minZoom: 3,
              maxZoom: 19,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.delivery',
                maxNativeZoom: 19,
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _route,
                    strokeWidth: 4,
                    color: AppColors.secondary,
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _restaurant,
                    width: 120,
                    height: 58,
                    alignment: Alignment.bottomCenter,
                    child: const _MapMarker(
                      label: 'ORDER PICKED',
                      icon: Icons.storefront_rounded,
                    ),
                  ),
                  Marker(
                    point: _rider,
                    width: 125,
                    height: 58,
                    alignment: Alignment.bottomCenter,
                    child: const _MapMarker(
                      label: 'TRACKING #3642',
                      icon: Icons.delivery_dining_rounded,
                    ),
                  ),
                  Marker(
                    point: _destination,
                    width: 125,
                    height: 58,
                    alignment: Alignment.bottomCenter,
                    child: const _MapMarker(
                      label: 'YOUR LOCATION',
                      icon: Icons.location_on_rounded,
                    ),
                  ),
                ],
              ),
              const RichAttributionWidget(
                attributions: [
                  TextSourceAttribution('OpenStreetMap contributors'),
                ],
              ),
            ],
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: IgnorePointer(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Container(
                  key: ValueKey(_locating),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .94),
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .08),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_locating)
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.secondary,
                          ),
                        )
                      else
                        const Icon(
                          Icons.gps_fixed_rounded,
                          size: 16,
                          color: AppColors.secondary,
                        ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          _locating
                              ? 'Getting accurate location…'
                              : _locationMessage ?? 'Live order tracking',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextHelper.textbutton.copyWith(fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapMarker extends StatelessWidget {
  const _MapMarker({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: TextHelper.textbutton.copyWith(
              fontSize: 8,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Icon(icon, size: 30, color: AppColors.secondary),
      ],
    );
  }
}
