import 'package:location/location.dart';

class LocationService {
  final Location _location = Location();

  Future<bool> _checkPermission() async {
    var permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return false;
      }
    }
    return true;
  }

  Future<LocationData?> getLocation() async {
    final hasPermission = await _checkPermission();
    if (!hasPermission) {
      return null;
    }
    return await _location.getLocation();
  }
}
