import 'package:isar/isar.dart';

part 'story_entry.g.dart';

@collection
class StoryEntry {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  DateTime date = DateTime.now();

  @Index(type: IndexType.value)
  String content = '';

  bool isFavorite = false;
}