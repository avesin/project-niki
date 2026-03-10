import 'package:isar/isar.dart';

// Wajib: ini nama file yang akan di-generate oleh Isar
part 'comedy_bit.g.dart';

enum BitStatus {
  wip,
  tested,
  polished,
  killed
}

@collection
class ComedyBit {
  Id id = Isar.autoIncrement;

  @Index(type: IndexType.value)
  String title = '';

  String setup = '';

  String punchline = '';

  String? act_out;

  @enumerated
  @Index()
  BitStatus status = BitStatus.wip;

  int? durationSeconds;

  List<String>? tags;

  DateTime createdAt = DateTime.now();

  DateTime updatedAt = DateTime.now();
}