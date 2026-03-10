import 'package:isar/isar.dart';

part 'mind_log.g.dart';

@collection
class MindLog {
  Id id = Isar.autoIncrement;

  @Index()
  DateTime timestamp = DateTime.now();

  short moodScore = 5;

  List<String>? emotions;

  String? trigger;

  String? thoughtRecord;
}