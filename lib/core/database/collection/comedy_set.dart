import 'package:isar/isar.dart';
import 'comedy_bit.dart';

part 'comedy_set.g.dart';

@collection
class ComedySet {
  Id id = Isar.autoIncrement;

  String venueName = '';

  @Index()
  DateTime performDate = DateTime.now();

  short? audienceRating;

  String? notes;

  final bits = IsarLinks<ComedyBit>();
}