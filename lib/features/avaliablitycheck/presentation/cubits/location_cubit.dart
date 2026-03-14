import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_current_location.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  final GetCurrentLocation getCurrentLocation;

  LocationCubit(this.getCurrentLocation) : super(LocationInitial());

  Future<void> fetchLocation() async {
    emit(LocationLoading());

    try {
      final location = await getCurrentLocation();
      emit(LocationLoaded(location));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
}
