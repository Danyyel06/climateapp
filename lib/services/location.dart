import 'package:geolocator/geolocator.dart';

class Location {
  late double latitude;
  late double longitude;

  Future<void> getCurrentLocation() async {
    // Check if location services are enabled on the device.
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled; return an error or show a message.
      print('Location services are disabled.');
      return Future.error('Location services are disabled.');
    }

    // Check for and request location permissions.
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are still denied; return an error or show a message.
        print('Location permissions are denied');
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are permanently denied; cannot request permissions again.
      print('Location permissions are permanently denied.');
      return Future.error('Location permissions are permanently denied.');
    }

    // Permissions are granted, so get the position.
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      // If successful, initialize the late variables.
      latitude = position.latitude;
      longitude = position.longitude;
      print(position.latitude);
      print(position.longitude);
      print(position.accuracy);
    } catch (e) {
      // This catch block handles other exceptions like timeouts.
      print(e);
      return Future.error(e.toString());
    }
  }
}
