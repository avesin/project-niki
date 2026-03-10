import 'package:isar/isar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/database/collection/comedy_bit.dart';
import 'package:niki/core/database/collection/comedy_set.dart';
import 'package:niki/core/database/collection/mind_log.dart';
import 'package:niki/core/database/collection/story_entry.dart';
import 'package:path_provider/path_provider.dart';

class IsarService {
  late final Isar db;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();

    db = await Isar.open(
      [
        ComedyBitSchema,
        ComedySetSchema,
        MindLogSchema,
        StoryEntrySchema,
      ],
      directory: dir.path,
      inspector: true,
    );
  }
}

final isarServiceProvider = Provider<IsarService>((ref) {
  throw UnimplementedError('isarServiceProvider belum diinisialisasi di main.dart');
});