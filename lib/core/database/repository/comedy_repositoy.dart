import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:niki/core/database/collection/comedy_bit.dart';
import '../../../core/database/isar_service.dart';

class ComedyRepository {
  final Isar _db;
  ComedyRepository(this._db);

  Future<void> saveBit(ComedyBit bit) async {
    await _db.writeTxn(() async {
      await _db.comedyBits.put(bit);
    });
  }

  Stream<List<ComedyBit>> watchAllBits() {
    return _db.comedyBits.where().sortByUpdatedAtDesc().watch(fireImmediately: true);
  }
}

final comedyRepositoryProvider = Provider<ComedyRepository>((ref) {
  return ComedyRepository(ref.watch(isarServiceProvider).db);
});