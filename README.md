# 🎭 NIKI (日記)

*NIKI is derived from the Japanese word "nikki" (日記), which translates to "diary" or "journal."*

NIKI is a personal productivity, journaling, and stand-up comedy management app built with Flutter. Designed with a clean MVVM architecture, reactive state management, and an offline-first database, it serves as a blazing-fast digital pocket companion for your daily thoughts and creative bits.

## 📱 Platform & Language Composition

- **Primary Language:** Dart (Flutter framework)
- **UI Markup:** HTML (for web support and documentation)
- **Supported Platforms:** Android, iOS, Web

## 🚀 Tech Stack

* **Framework:** Flutter (Material 3)
* **Language:** Dart
* **Architecture Pattern:** MVVM (Model-View-ViewModel)
* **State Management & Dependency Injection:** [Riverpod](https://riverpod.dev/) (`flutter_riverpod`)
* **Local Database:** [Isar Database](https://isar.dev/) (NoSQL, Rust-based, blazing fast)
* **Build System:** `build_runner` for code generation
* **Key UI Packages:**
  * `grouped_list` (For sticky header list views)
  * `flutter_speed_dial` (For Expandable FAB / Speed Dial)
  * `intl` (For Date/Time formatting)

## 🏗️ Architecture Highlights

The application strictly follows the **MVVM (Model-View-ViewModel)** architectural pattern to ensure separation of concerns, testability, and scalability:

* **Model (Data Layer):** Powered by Isar Database and Repository classes. This layer handles all local data operations, offline-first logic, and data mapping.
* **ViewModel (Logic Layer):** Implemented using Riverpod (Providers/Notifiers). It acts as the bridge between the View and the Model, holding the UI state (such as `AsyncValue`), processing business logic, and exposing reactive data streams.
* **View (UI Layer):** Fully declarative and reactive Flutter widgets (primarily `ConsumerWidget`). The View strictly observes the ViewModel for state changes and delegates all user actions back to the ViewModel without containing any business logic.
* **Reactive UI:** Utilizing Isar's `watch()` combined with Riverpod's `StreamProvider` to automatically emit state changes to the UI whenever database records are updated, eliminating manual `setState()` calls.

## 🌟 Core Features

### 1. Comedy Lab 🎭
A dedicated workspace for stand-up comedy materials.
* **Bits Tracker:** Track Title, Setup, Punchline, and Status (WIP, Tested, Polished, Killed).
* **Sets Manager:** Group bits into a setlist for specific open mics or shows, including venue, date, and post-show notes.
* **Performance Insights:** View audience ratings and notes from previous performances.

### 2. Storyworthy 📖
A daily journaling tool to capture the most interesting story of the day.
* **One Story a Day:** Enforced via Isar's `@Index(unique: true, replace: true)`.
* **Timeline View:** Displayed using a beautifully crafted `GroupedListView` with sticky headers grouped by Month and Year.
* **Favorites:** Mark stories as favorites for quick recall.

### 3. Mind Journal 🧠
A Cognitive Behavioral Therapy (CBT) inspired mood tracker.
* Track mood scores (1-10), specific emotions, triggers, and thought records.
* View mood patterns over time to understand emotional trends.
* Structured journaling following CBT principles for mental wellness.

## 🗄️ Database Schema (Isar)

The app uses an offline-first NoSQL structure. Models are generated using `build_runner`.

* **`ComedyBit`**: `id`, `title`, `setup`, `punchline`, `status` (Enum), `tags`.
  - Stores individual comedy bits with full track of development stage
  
* **`ComedySet`**: `id`, `venueName`, `performDate`, `audienceRating`, `notes`, `bits` (IsarLinks).
  - Groups bits into setlists for specific performances
  
* **`StoryEntry`**: `id`, `date` (Unique Index), `content`, `isFavorite`.
  - Captures one story per day with timestamp
  
* **`MindLog`**: `id`, `timestamp`, `moodScore`, `emotions`, `trigger`, `thoughtRecord`.
  - Tracks mood and emotional insights with CBT-structured entries

**Key Features:**
- Offline-first architecture ensures data persistence without internet
- Relationships managed through `IsarLinks` for efficient querying
- Unique indices enforce business logic (e.g., one story per day)

## 🛠️ Getting Started & Installation

### 1. Prerequisites

Ensure you have the following installed:
- **Flutter SDK:** Latest stable version ([Download](https://flutter.dev/docs/get-started/install))
- **Dart SDK:** Comes with Flutter (v3.0+)
- **Android Setup:** 
  - Java 17 (required due to AGP 8.0+ requirements)
  - Android SDK with API 21+
  - Android emulator or physical device with `adb` configured
- **iOS Setup (for macOS users):**
  - Xcode 13.0+
  - iOS deployment target 11.0+
  - CocoaPods

### 2. Install Dependencies

```bash
flutter pub get
```

This command fetches all Dart packages defined in `pubspec.yaml`, including Riverpod, Isar, and UI packages.

### 3. Generate Isar Core Files (Required)

Since Isar relies on code generation for its schema, you must run `build_runner` every time you modify a model (`@collection`):

```bash
dart run build_runner build --delete-conflicting-outputs
```

**Note:** Generated files include:
- `*.g.dart` - Isar collection implementations
- `*.freezed.dart` - Immutable model copies (if using freezed)

### 4. Run the App

```bash
flutter run
```

For specific targets:
```bash
flutter run -d emulator-5554        # Run on specific Android emulator
flutter run -d iphone              # Run on iOS simulator
flutter run -d chrome              # Run on web (if web support is enabled)
```

## 📁 Project Structure

```
project-niki/
├── lib/
│   ├── models/              # Data models (with @collection annotations)
│   ├── repositories/        # Data access layer
│   ├── viewmodels/          # Business logic (Riverpod providers)
│   ├── views/               # UI screens and widgets
│   ├── widgets/             # Reusable UI components
│   └── main.dart            # App entry point
├── android/                 # Android-specific configuration
├── ios/                     # iOS-specific configuration
├── pubspec.yaml             # Dart dependencies
└── build_runner_config.yaml # Code generation configuration
```

## 🐛 Known Android Troubleshooting

### Issue 1: Gradle hangs or `Namespace not specified` error

**Problem:** Gradle `assembleDebug` hangs infinitely or throws a `Namespace not specified` error for legacy plugins when using AGP 8.0+.

**Solution:** A custom Kotlin DSL script has been injected into `android/build.gradle.kts` to automatically provide namespaces for older Flutter plugins:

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

### Issue 2: Java version mismatch

**Problem:** Build fails with "Unsupported class-file format" or "Java 17 required"

**Solution:** Ensure Java 17 is installed and set as the default:
```bash
java -version                    # Verify Java 17
export JAVA_HOME=/path/to/java17 # Set if needed
```

## 🚀 Development Workflow

### Adding a New Feature

1. **Create a new model** in `lib/models/` with `@collection` annotation
2. **Run build_runner** to generate Isar files:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Create a repository** in `lib/repositories/` for data access
4. **Build a ViewModel** in `lib/viewmodels/` using Riverpod providers
5. **Design the UI** in `lib/views/` using `ConsumerWidget`

### Testing

Run tests with:
```bash
flutter test
```

## 📦 Dependencies

Key dependencies in `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.x.x
  riverpod: ^2.x.x
  isar: ^3.x.x
  isar_flutter_libs: ^3.x.x
  grouped_list: ^x.x.x
  flutter_speed_dial: ^x.x.x
  intl: ^x.x.x

dev_dependencies:
  build_runner: ^x.x.x
  isar_generator: ^3.x.x
```

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 👨‍💻 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

For major changes, please open an issue first to discuss what you would like to change.

## 📧 Support & Contact

For issues, feature requests, or suggestions, please open a GitHub issue in this repository.

---

**Built with ❤️ using Flutter and Dart**
```
