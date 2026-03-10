import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/database/collection/comedy_bit.dart';
import 'package:niki/core/database/repository/comedy_repositoy.dart';
import 'package:niki/core/utils/log.dart';

final addComedyViewModelProvider =
StateNotifierProvider<AddComedyViewModel, AddComedyState>((ref) {
  final repo = ref.read(comedyRepositoryProvider);
  return AddComedyViewModel(repo);
});

class AddComedyState {
  final bool hasActOut;
  final int seconds;
  final int aditional_minutes;
  final BitStatus status;

  AddComedyState({
    this.hasActOut = false,
    this.seconds = 0,
    this.aditional_minutes = 0,
    this.status = BitStatus.wip,
  });

  AddComedyState copyWith({
    bool? hasActOut,
    int? seconds,
    int? aditional_minutes,
    BitStatus? status,
  }) {
    return AddComedyState(
      hasActOut: hasActOut ?? this.hasActOut,
      seconds: seconds ?? this.seconds,
      status: status ?? this.status,
      aditional_minutes: aditional_minutes ?? this.aditional_minutes,
    );
  }
}

class AddComedyViewModel extends StateNotifier<AddComedyState>{
  final ComedyRepository repository;
  AddComedyViewModel(this.repository) : super(AddComedyState());

  void toggleActOut(bool value) {
    state = state.copyWith(hasActOut: value);
  }

  void increaseMinute() {
    state = state.copyWith(aditional_minutes: state.aditional_minutes + 1);
  }

  void decreaseMinute() {
    if (state.aditional_minutes > 0) {
      state = state.copyWith(aditional_minutes: state.aditional_minutes - 1);
    }
  }

  int totalMinutes(){
    return state.aditional_minutes + (state.seconds / 60).ceil().toInt();
  }

  void updateSetupPunchline(String text, {double wpm = 1.5}){
    final words = text.trim().split(RegExp(r'\s+')).length;
    var seconds = words / wpm;
    state = state.copyWith(seconds: seconds.ceil().toInt());
  }

  Future<void> saveBit({
    required String title,
    required String setup,
    required String punchline,
    required String actOut,
  }) async {
    if (title.trim().isEmpty) return;

    final bit = ComedyBit()
      ..title = title.trim()
      ..setup = setup.trim()
      ..punchline = punchline.trim()
      ..act_out = actOut.trim()
      ..durationSeconds = (state.aditional_minutes * 60) + state.seconds
      ..status = state.status
      ..createdAt = DateTime.now()
      ..updatedAt = DateTime.now();

    await repository.saveBit(bit);
  }
}