import 'package:bloc/bloc.dart';
import '../../models/place.dart';
import '../../services/database_service.dart';
import 'package:uuid/uuid.dart';

class PlacesState {
  final List<Place> places;
  final bool isLoading;

  PlacesState({this.places = const [], this.isLoading = false});
}

class PlacesCubit extends Cubit<PlacesState> {
  final DatabaseService _dbService = DatabaseService();
  final Uuid _uuidGen = const Uuid();

  PlacesCubit() : super(PlacesState()) {
    loadPlaces();
  }

  Future<void> loadPlaces() async {
    emit(PlacesState(places: state.places, isLoading: true));
    final places = await _dbService.getPlaces();
    emit(PlacesState(places: places, isLoading: false));
  }

  Future<void> addPlace(String name, int colorValue) async {
    final newPlace = Place()
      ..uuid = _uuidGen.v4()
      ..name = name
      ..colorValue = colorValue;
    await _dbService.savePlace(newPlace);
    await loadPlaces();
  }

  Future<void> updatePlace(Place place, String newName, int newColorValue) async {
    place.name = newName;
    place.colorValue = newColorValue;
    await _dbService.savePlace(place);
    await loadPlaces();
  }

  Future<void> deletePlace(String uuid) async {
    await _dbService.deletePlace(uuid);
    await loadPlaces();
  }
}
