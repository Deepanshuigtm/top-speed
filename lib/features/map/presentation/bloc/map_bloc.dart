import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_map_locations.dart';
import 'map_event.dart';
import 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetMapLocations _getMapLocations;

  MapBloc(this._getMapLocations) : super(const MapInitial()) {
    on<LoadMapLocations>(_onLoad);
  }

  Future<void> _onLoad(
    LoadMapLocations event,
    Emitter<MapState> emit,
  ) async {
    emit(const MapLoading());
    final result = await _getMapLocations();
    result.fold(
      (failure) => emit(MapError(failure.toString())),
      (locations) => emit(MapLoaded(locations)),
    );
  }
}
