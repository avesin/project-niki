import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/constants/app_colors.dart';
import 'package:niki/core/database/collection/story_entry.dart';
import 'package:niki/core/database/repository/story_repository.dart';

class AddStoryBottomSheet extends ConsumerStatefulWidget {
  const AddStoryBottomSheet({super.key});

  @override
  ConsumerState<AddStoryBottomSheet> createState() =>
      _AddStoryBottomSheetState();
}

class _AddStoryBottomSheetState extends ConsumerState<AddStoryBottomSheet> {
  final _contentController = TextEditingController();
  bool _isFavorite = false;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _saveStory() {
    final content = _contentController.text.trim();
    if (content.isEmpty) return;
    final newStory = StoryEntry()
      ..date = DateTime.now()
      ..content = content
      ..isFavorite = _isFavorite;
    ref.read(storyRepositoryProvider).saveStory(newStory);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        bottom: bottomInset,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: Column(
        // Wrap_content ke atas
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Storyworthy Hari Ini 📖',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _contentController,
            autofocus: true,
            maxLines: 4,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: 'Apa satu hal paling menarik yang terjadi hari ini?',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text('Tandai Favorit'),
                  Switch(
                    value: _isFavorite,
                    activeThumbColor: AppColors.pink,
                    onChanged: (val) => setState(() => _isFavorite = val),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
              constraints: BoxConstraints.expand(height: 50),
              child: ElevatedButton.icon(
                onPressed: _saveStory,
                icon: const Icon(Icons.save),
                label: const Text('Simpan'),
              )),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
