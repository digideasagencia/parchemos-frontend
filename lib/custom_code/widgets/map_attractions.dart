// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;
import 'dart:async';
import 'package:http/http.dart' as http;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image/image.dart' as img;
import 'package:permission_handler/permission_handler.dart';

class MapAttractions extends StatefulWidget {
  const MapAttractions({
    super.key,
    this.width,
    this.height,
    required this.initialPosition,
    required this.actionTapAttractions,
  });

  final double? width;
  final double? height;
  final LatLng initialPosition; // Usa LatLng personalizado
  final Future Function(DocumentReference eventReference) actionTapAttractions;

  @override
  State<MapAttractions> createState() => _MapAttractionsState();
}

class _MapAttractionsState extends State<MapAttractions> {
  final Completer<gm.GoogleMapController> _controller = Completer();
  Set<gm.Marker> _markers = {};
  List<DocumentSnapshot> _allDocuments = [];
  late gm.GoogleMapController _mapController;

  // Cache de imágenes para evitar descargas repetitivas
  final Map<String, gm.BitmapDescriptor> _imageCache = {};

  // Estilo modo oscuro para el mapa
  final String _darkMapStyle = '''
  [
    {"elementType": "geometry", "stylers": [{"color": "#242f3e"}]},
    {"elementType": "labels.text.stroke", "stylers": [{"color": "#242f3e"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#746855"}]},
    {"featureType": "administrative.locality", "elementType": "labels.text.fill", "stylers": [{"color": "#d59563"}]},
    {"featureType": "poi", "stylers": [{"visibility": "off"}]},
    {"featureType": "poi.business", "stylers": [{"visibility": "off"}]},
    {"featureType": "poi.park", "elementType": "geometry", "stylers": [{"color": "#263c3f"}]},
    {"featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [{"color": "#6b9a76"}]},
    {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#38414e"}]},
    {"featureType": "road", "elementType": "geometry.stroke", "stylers": [{"color": "#212a37"}]},
    {"featureType": "road", "elementType": "labels.text.fill", "stylers": [{"color": "#9ca5b3"}]},
    {"featureType": "road.highway", "elementType": "geometry", "stylers": [{"color": "#746855"}]},
    {"featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{"color": "#1f2835"}]},
    {"featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{"color": "#f3d19c"}]},
    {"featureType": "transit", "elementType": "geometry", "stylers": [{"color": "#2f3948"}]},
    {"featureType": "transit.station", "elementType": "labels.text.fill", "stylers": [{"color": "#d59563"}]},
    {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#17263c"}]},
    {"featureType": "water", "elementType": "labels.text.fill", "stylers": [{"color": "#515c6d"}]},
    {"featureType": "water", "elementType": "labels.text.stroke", "stylers": [{"color": "#17263c"}]}
  ]
  ''';

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _requestLocationPermission();
    }
    _listenForEventUpdates();
  }

  void _requestLocationPermission() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await Permission.locationWhenInUse.request();
    }
  }

  void _listenForEventUpdates() {
    FirebaseFirestore.instance
        .collection('events')
        .where('status', isEqualTo: 'Active')
        .where('statusDelete', isEqualTo: false)
        .snapshots()
        .listen((snapshot) {
      _allDocuments = snapshot.docs;
      _updateMarkers();
    }, onError: (error) => print("Error al escuchar cambios: $error"));
  }

  Future<void> _updateMarkers() async {
    setState(() {
      _markers.clear();
    });

    final List<gm.Marker> newMarkers = [];
    for (var doc in _allDocuments) {
      final data = doc.data() as Map<String, dynamic>;
      final String iconUrl = data['iconUrl'] ??
          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/parchemos-7xdwva/assets/bo39r9c7y26a/PingParchemos.png';

      await _createMarker(doc, iconUrl, newMarkers);
    }

    setState(() {
      _markers = newMarkers.toSet();
    });
  }

  Future<void> _createMarker(
      DocumentSnapshot doc, String iconUrl, List<gm.Marker> newMarkers) async {
    try {
      final gm.BitmapDescriptor icon;
      if (_imageCache.containsKey(iconUrl)) {
        icon = _imageCache[iconUrl]!;
      } else {
        icon = await _getBitmapDescriptorFromNetworkImage(iconUrl);
        _imageCache[iconUrl] = icon;
      }

      final data = doc.data() as Map<String, dynamic>;
      final geoPoint = data['latLng'] as GeoPoint;
      final gm.LatLng position =
          gm.LatLng(geoPoint.latitude, geoPoint.longitude);

      final gm.Marker marker = gm.Marker(
        markerId: gm.MarkerId(doc.id),
        position: position,
        icon: icon,
        onTap: () => widget.actionTapAttractions(doc.reference),
      );

      newMarkers.add(marker);
    } catch (e) {
      print('Error al crear marcador: $e');
    }
  }

  Future<gm.BitmapDescriptor> _getBitmapDescriptorFromNetworkImage(
      String url) async {
    final Uint8List markerIconBytes = await _downloadImageBytes(url);
    // Obtén la densidad de la pantalla del dispositivo
    double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;

    // Ajusta el tamaño de la imagen según la densidad de la pantalla
    final int targetWidth = kIsWeb ? 32 : (32 * devicePixelRatio).toInt();
    final int targetHeight = kIsWeb ? 32 : (32 * devicePixelRatio).toInt();

    // Usa el paquete 'image' para redimensionar la imagen
    final img.Image originalImage = img.decodeImage(markerIconBytes)!;
    final img.Image resizedImage =
        img.copyResize(originalImage, width: targetWidth, height: targetHeight);
    final Uint8List resizedBytes =
        Uint8List.fromList(img.encodePng(resizedImage));

    return gm.BitmapDescriptor.fromBytes(resizedBytes);
  }

  Future<Uint8List> _downloadImageBytes(String imageUrl) async {
    final http.Response response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Failed to load image');
    }
  }

  @override
  Widget build(BuildContext context) {
    final gm.LatLng initialPosition = gm.LatLng(
      widget.initialPosition.latitude,
      widget.initialPosition.longitude,
    );

    return gm.GoogleMap(
      initialCameraPosition: gm.CameraPosition(
        target: initialPosition,
        zoom: 13.5,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      markers: _markers,
      onMapCreated: (gm.GoogleMapController controller) {
        _controller.complete(controller);
        controller.setMapStyle(_darkMapStyle);
        _mapController = controller;
      },
    );
  }
}
