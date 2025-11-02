import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';

class LocationProvider extends ChangeNotifier {
  final Logger logger = Logger();

  String latitude = "";
  String longitude = "";
  String address = "";

  //======================= Get Location ==================
  Future<void> getLocation() async {
    try {
      Position position = await _determinePosition();

      // Convert to String
      latitude = position.latitude.toString();
      longitude = position.longitude.toString();

      logger.i("Longitude: $longitude");
      logger.i("Latitude: $latitude");

      // Get formatted address
      await getFormattedAddress(position.latitude, position.longitude);

      notifyListeners();
    } catch (e) {
      logger.e("Get Location error: $e");
    }
  }

  //================== Convert to readable address ===============
  Future<void> getFormattedAddress(double lat, double lon) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);
      logger.i("FPlaceMarks: $placemarks");
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;

        address = "${place.street ?? ''}, ${place.locality ?? ''}, ${place.country ?? ''}";
        logger.i("Formatted Address: $address");
        logger.d("Placemark Data: ${placemarks.first.toJson()}");

      } else {
        address = "Unknown location";
        logger.w("Placemark list empty!");
      }
    } catch (e) {
      logger.e("Error while getting formatted address: $e");
      address = "Address not found";
    }
  }

  //======================= Determine current position =================
  Future<Position> _determinePosition() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return Future.error("Location services are disabled.");
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Future.error("Location permission denied");
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return Future.error("Location permission permanently denied.");
      }

      // Return current position
      return await Geolocator.getCurrentPosition();
    } catch (e) {
      throw Exception("Error determining position: $e");
    }
  }
}

