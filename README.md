# 🎬 CinePhi — Local Movie Discovery & AI Recommendation App

\<p align="center">   \<b>Discover movies. Explore recommendations. Find your next favorite.\</b> \</p>

CinePhi is a Flutter-based movie discovery and recommendation application designed to make exploring movies more interactive and convenient. It combines a movie-matching experience with a conversational interface, allowing users to explore movie suggestions, maintain favorites, and revisit their search activity through a clean and responsive application UI.

The project focuses on bringing movie discovery, recommendation workflows, and a conversational user experience together in a single application.

---

## ✨ Features

### 🎥 Movie Discovery & Recommendations

- Explore movies through the application's movie-matching workflow.
- View movie recommendations presented through a dedicated movie interface.
- Discover relevant movie suggestions through search and conversational interaction.

### 💬 AI Chat Interface

- Interactive chat interface for exploring movie-related queries.
- Movie suggestions presented alongside conversational responses.
- Chat history maintained during the application session.
- Designed to make movie discovery more natural than traditional filtering alone.

### ❤️ Favorites

- Dedicated favorites section for movies you want to revisit.
- Convenient access to selected movies.

### 🕘 Search Archive

- Maintains a search archive for revisiting previous queries.
- Helps users continue their movie discovery journey without starting from scratch.

### 🎨 User Interface

- Flutter-based cross-platform UI architecture.
- Dedicated screens and reusable widgets.
- Theme-change support.
- Separate movie details, chat, favorites, and settings components.

---

## 🛠️ Tech Stack

| Technology             | Purpose                                         |
| ---------------------- | ----------------------------------------------- |
| Flutter                | Cross-platform application UI                   |
| Dart                   | Application logic and development               |
| CSV Movie Data         | Movie information used by the matching workflow |
| Provider / App State   | Application state and data coordination         |
| Material UI Components | Interface elements and layouts                  |

---

## 🧱 Project Structure

```text
cinephi/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── movie_models.dart
│   ├── providers/
│   │   └── app_state_provider.dart
│   ├── screens/
│   │   └── movie_chat_screen.dart
│   └── widgets/
│       ├── chat_tab_view.dart
│       ├── favorites_tab_view.dart
│       ├── movie_details_modal.dart
│       ├── movie_slider_panel.dart
│       └── settings_drawer.dart
├── test/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

### Architecture Overview

The application follows a modular Flutter structure:

- **Models:** Define movie-related data and chat/search archive objects.
- **Provider:** Coordinates application state, chat history, search archive, and movie suggestions.
- **Screens:** Provide the primary application interface and navigation.
- **Widgets:** Implement reusable UI components for chat, favorites, movie details, sliders, and settings.

---

## 🚀 Getting Started

### Prerequisites

Install the following before running the project:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
- Android Studio, VS Code, or another Flutter-compatible IDE
- Android Emulator, iOS Simulator, or a supported physical device

Verify your Flutter installation:

```bash
flutter doctor
```

### Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/CinePhi.git
```

Navigate to the project directory:

```bash
cd CinePhi
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

---

## 🧪 Testing & Code Analysis

Run the Flutter test suite:

```bash
flutter test
```

Analyze the codebase:

```bash
flutter analyze
```

---

## 📸 Screenshots

Application screenshots will be added here to demonstrate the interface and core features.

Suggested screenshots:

- Main movie discovery screen
- AI Chat Box
- Movie recommendation results
- Movie details view
- Favorites List
- Settings and theme interface

---

## 🔮 Future Improvements

Potential areas for further development:

- More advanced movie recommendation and ranking logic.
- Improved natural-language movie search.
- Expanded movie metadata and filtering options.
- Persistent chat and search history.
- Enhanced movie details and recommendation explanations.
- Additional UI and accessibility refinements.
- Automated testing for core recommendation workflows.

---

## 🎓 Project Purpose

CinePhi is a personal development project exploring the intersection of Flutter application development, movie discovery, recommendation workflows, and conversational user interfaces.

It demonstrates modular UI development, application state management, data-driven movie matching, and the integration of recommendation-oriented functionality into a mobile application.

---

## 👨‍💻 Author

**Tejas Mali**

AI & Data Science Engineering Student | Flutter & Cross-Platform Application Developer

---

## 📄 License

A license has not yet been specified for this repository.

If you intend to allow others to reuse, modify, or distribute the project, consider adding an appropriate open-source license such as the MIT License.
