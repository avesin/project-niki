# 🎭 NIKI (日記)

*NIKI is derived from the Japanese word "nikki" (日記), which translates to "diary" or "journal."*

NIKI is a personal productivity, journaling, and stand-up comedy management app built with Flutter. Designed with a clean architecture, reactive state management, and an offline-first database, it serves as a blazing-fast digital pocket companion for your daily thoughts and creative bits.

## 🚀 Tech Stack
* **Framework:** Flutter (Material 3)
* **State Management & DI:** [Riverpod](https://riverpod.dev/) (`flutter_riverpod`)
* **Local Database:** [Isar Database](https://isar.dev/) (NoSQL, Rust-based, blazing fast)
* **Key UI Packages:**
    * `grouped_list` (For sticky header list views)
    * `flutter_speed_dial` (For Expandable FAB / Speed Dial)
    * `intl` (For Date/Time formatting)

## 🏗️ Architecture Highlights
Built with an "Android Lead" mindset, translating native best practices into the Flutter ecosystem:
* **Stateless UI:** Complete elimination of `StatefulWidget` for navigation, fully relying on Riverpod `StateProvider`.
* **Reactive Streams:** Utilizing Isar's `watch()` combined with Riverpod's `StreamProvider`. The UI automatically updates (rebuilds) when database records change, eliminating the need for manual `refresh()` or `setState()`.
* **Nested Scaffolds:** Custom implementation to place the Navigation Drawer *underneath* a static AppBar, using `GlobalKey<ScaffoldState>`.
* **Keyboard-Safe Bottom Sheets:** Dynamic `viewInsets.bottom` handling combined with `SingleChildScrollView` to prevent keyboard overlap during data entry.

## 🌟 Core Features

### 1. Comedy Lab 🎭
A dedicated workspace for stand-up comedy materials.
* **Bits Tracker:** Track Title, Setup, Punchline, and Status (WIP, Tested, Polished, Killed).
* **Sets Manager:** Group bits into a setlist for specific open mics or shows, including venue, date, and post-show notes.

### 2. Storyworthy 📖
A daily journaling tool to capture the most interesting story of the day.
* **One Story a Day:** Enforced via Isar's `@Index(unique: true, replace: true)`.
* **Timeline View:** Displayed using a beautifully crafted `GroupedListView` with sticky headers grouped by Month and Year.

### 3. Mind Journal 🧠
A Cognitive Behavioral Therapy (CBT) inspired mood tracker.
* Track mood scores (1-10), specific emotions, triggers, and thought records.

## 🗄️ Database Schema (Isar)
The app uses an offline-first NoSQL structure. Models are generated using `build_runner`.

* **`ComedyBit`**: `id`, `title`, `setup`, `punchline`, `status` (Enum), `tags`.
* **`ComedySet`**: `id`, `venueName`, `performDate`, `audienceRating`, `notes`, `bits` (IsarLinks).
* **`StoryEntry`**: `id`, `date` (Unique Index), `content`, `isFavorite`.
* **`MindLog`**: `id`, `timestamp`, `moodScore`, `emotions`, `trigger`, `thoughtRecord`.

## 🛠️ Getting Started & Installation

### 1. Prerequisites
Ensure you have Flutter installed and an emulator/device ready via `adb`.
For Android development, the app expects **Java 17** due to AGP 8.0+ requirements.

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Generate Isar Core Files (Required)
Since Isar relies on code generation for its schema, you must run `build_runner` every time you modify a model (`@collection`):
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the App
```bash
flutter run
```

## 🐛 Known Android Troubleshooting
**Issue:** Gradle `assembleDebug` hangs infinitely or throws a `Namespace not specified` error for legacy plugins (like `isar_flutter_libs`).

**Solution:** A custom Kotlin DSL script has been injected into `android/build.gradle.kts` to automatically provide namespaces for older Flutter plugins complying with AGP 8.0+:

```kotlin
subprojects {
    afterEvaluate {
        if (plugins.hasPlugin("com.android.library")) {
            extensions.configure<com.android.build.gradle.LibraryExtension>("android") {
                if (namespace == null) {
                    namespace = project.group.toString()
                }
            }
        }
    }
}
```