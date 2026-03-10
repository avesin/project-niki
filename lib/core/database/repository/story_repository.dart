import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:niki/core/database/collection/story_entry.dart';
import '../../../core/database/isar_service.dart';

class StoryRepository {
  final Isar _db;
  StoryRepository(this._db);
  Stream<List<StoryEntry>> watchAllStories() {
    return _db.storyEntrys
        .where()
        .sortByDateDesc()
        .watch(fireImmediately: true);
  }
  Future<void> saveStory(StoryEntry story) async {
    await _db.writeTxn(() async {
      await _db.storyEntrys.put(story);
    });
  }
  Future<void> deleteStory(int id) async {
    await _db.writeTxn(() async {
      await _db.storyEntrys.delete(id);
    });
  }
}
final storyRepositoryProvider = Provider<StoryRepository>((ref) {
  final isar = ref.watch(isarServiceProvider).db;
  return StoryRepository(isar);
});
final storiesStreamProvider = StreamProvider<List<StoryEntry>>((ref) {
  final repo = ref.watch(storyRepositoryProvider);
  return repo.watchAllStories();
});