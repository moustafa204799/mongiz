import 'package:isar/isar.dart';

part 'place.g.dart';

@collection
class Place {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String name;

  // A 32-bit int representing the ARGB color of the place
  late int colorValue; 
}
