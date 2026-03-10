import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/constants/app_colors.dart';
import 'package:niki/features/module/comedy_lab/viewmodels/add_comedy_view_model.dart';

class AddComedyBottomSheet extends ConsumerStatefulWidget {
  const AddComedyBottomSheet({super.key});

  @override
  ConsumerState<AddComedyBottomSheet> createState() =>
      _AddComedyBottomSheetState();
}

class _AddComedyBottomSheetState extends ConsumerState<AddComedyBottomSheet> {
  final _titleController = TextEditingController();
  final _setupController = TextEditingController();
  final _punchlineController = TextEditingController();
  final _actoutController = TextEditingController();
  AddComedyViewModel? _notifier = null;

  @override
  void initState() {
    super.initState();
    _setupController.addListener((){
      _notifier?.updateSetupPunchline("${_punchlineController.text} ${_setupController.text}}");
    });
    _punchlineController.addListener((){
      _notifier?.updateSetupPunchline("${_punchlineController.text} ${_setupController.text}}");
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final vm = ref.watch(addComedyViewModelProvider);
    _notifier = ref.read(addComedyViewModelProvider.notifier);

    return Padding(
      padding: EdgeInsets.only(
        bottom: bottomInset,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Tulis Materi Baru 🎙️',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              autofocus: true,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),
            const SizedBox(height: 12),

            // 2. INPUT SETUP
            TextField(
              controller: _setupController,
              maxLines: 3,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Setup'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _punchlineController,
              maxLines: 2,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(labelText: 'Punchline'),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Text(
                "ada act-out ?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Switch(
                  activeThumbColor: AppColors.pink,
                  value: vm.hasActOut,
                  onChanged: (v) =>
                      setState(() => _notifier?.toggleActOut(!vm.hasActOut))),
            ]),
            const SizedBox(height: 12),
            vm.hasActOut
                ? TextField(
                    controller: _actoutController,
                    maxLines: 2,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(labelText: 'Act Out'),
                  )
                : const SizedBox(height: 0),
            const SizedBox(height: 24),
            Row(
              children: [
                ElevatedButton.icon(
                    onPressed: () => _notifier?.decreaseMinute(),
                    label: Text(""),
                    icon: Icon(Icons.exposure_minus_1)),
                Expanded(
                    child: Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        child: Text("${_notifier?.totalMinutes() ?? 0}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)))),
                Text(" Minute(s)   "),
                ElevatedButton.icon(
                    onPressed: () => _notifier?.increaseMinute(),
                    label: Text(""),
                    icon: Icon(Icons.exposure_plus_1))
              ],
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                await _notifier?.saveBit(
                  title: _titleController.text,
                  setup: _setupController.text,
                  punchline: _punchlineController.text,
                  actOut: _actoutController.text,
                );
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child:
                  const Text('Simpan Materi', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _setupController.dispose();
    _punchlineController.dispose();
    _actoutController.dispose();
    super.dispose();
  }
}
