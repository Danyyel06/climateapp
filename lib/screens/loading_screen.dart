import 'package:flutter/material.dart';
import 'package:weatherapp/services/location.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  void getCurrentLocation() async {
    Location myNewLocation = Location();
    await myNewLocation.getCurrentLocation();
    print(
      "Latitude: {$myNewLocation.latitude}, Longitude: {$myNewLocation.longitude}",
    );
  }

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
