import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../domain/entities/location_entity.dart';
import '../domain/repo/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  @override
  Future<LocationEntity> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception("Permission denied");
    }

    Position position = await Geolocator.getCurrentPosition();

    List<Placemark> placemarks =
    await placemarkFromCoordinates(position.latitude, position.longitude);

    final place = placemarks.first;

    return LocationEntity(
      address:
      "${place.street}, ${place.locality}, ${place.administrativeArea}",
      pincode: place.postalCode ?? "",
    );
  }
}
