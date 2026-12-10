# Post Reader

Flutter lab: Calling a REST API (JSONPlaceholder) + Ask AI challenge (Claude API).

## Setup

```bash
flutter create post_reader
cd post_reader
flutter pub add http
```

Copy the files from `lib/` into your project's `lib/` folder (replace `main.dart`).

Android only: in `android/app/src/main/AndroidManifest.xml`, just above `<application`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

## Run

```bash
flutter run                                         # Parts 1-5
flutter run --dart-define=AI_API_KEY=your_key_here  # with the Ask AI screen
```

Open Ask AI with the robot icon in the app bar. Never commit your key.

## Files

| File | What it does |
|---|---|
| `lib/post.dart` | Post model with `fromJson` / `toJson` |
| `lib/api_service.dart` | `fetchPosts()` (GET) and `createPost()` (POST) |
| `lib/main.dart` | Post list with loading / error / data states, refresh, send button |
| `lib/ai_service.dart` | `AiService.ask(prompt)` calling the Claude Messages API |
| `lib/ask_ai_screen.dart` | Ask AI screen: text field, Send, answer area with 3 states |
