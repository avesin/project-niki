import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'package:niki/core/database/collection/story_entry.dart';
import 'package:niki/core/database/repository/story_repository.dart';
import 'package:niki/core/constants/app_colors.dart';

class StoryScreen extends ConsumerWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesAsyncValue = ref.watch(storiesStreamProvider);

    return Scaffold(
      body: storiesAsyncValue.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Terjadi kesalahan: $error')),
        data: (stories) {
          if (stories.isEmpty) {
            return const Center(child: Text('Belum ada cerita.'));
          }

          return GroupedListView<StoryEntry, String>(
            elements: stories,
            groupBy: (element) => DateFormat('MMMM yyyy').format(element.date).toUpperCase(),
            order: GroupedListOrder.DESC,
            useStickyGroupSeparators: true,
            floatingHeader: false,

            groupSeparatorBuilder: (String value) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              color: AppColors.grey.withAlpha(100),
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  color: AppColors.blue,
                ),
              ),
            ),
            itemBuilder: (context, element) => _buildStoryItem(element),
          );
        },
      ),
    );
  }

  Widget _buildStoryItem(StoryEntry story) {
    final dayNum = DateFormat('dd').format(story.date);
    final dayName = DateFormat('EEEE').format(story.date);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '[   $dayNum   ]',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dayName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      story.content,
                      style: const TextStyle(fontSize: 15, height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1),
      ],
    );
  }
}