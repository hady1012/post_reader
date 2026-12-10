# Post Reader

A Flutter app that reads and sends data through a REST API. It loads posts from [JSONPlaceholder](https://jsonplaceholder.typicode.com), shows them in a scrollable list, and sends a new post back with an HTTP POST request. It also includes an optional **Ask AI** screen that sends a prompt to a large language model through the same request pattern.

> Built for the *AI-Based Mobile Apps* course, Kinneret Academic College (Lab: Calling a REST API from Flutter).

---

## Features

- **GET request:** loads 100 posts with `http.get`, with a 10-second timeout and a status-code check
- **JSON parsing:** turns the JSON response into typed `Post` objects (`fromJson` / `toJson`)
- **Three UI states with `FutureBuilder`:** a loading spinner, an error screen with **Retry**, and the data list
- **Pull-to-refresh:** reloads the posts from the server
- **POST request:** sends a new post and shows the server's reply (`Created post #101`)
- **Ask AI (optional challenge):** sends a prompt to the Claude Messages API, with the same three states
- **No secrets in code:** the API key is passed at run time with `--dart-define`

## Tech stack

| | |
|---|---|
| Framework | Flutter (Dart 3) |
| HTTP client | [`http`](https://pub.dev/packages/http) |
| Data API | JSONPlaceholder (free fake REST API) |
| AI API | Anthropic Claude Messages API (optional) |

## How it works

```
http.get(uri)  →  JSONPlaceholder /posts  →  jsonDecode()  →  Post.fromJson()  →  FutureBuilder
   request             JSON text              lists & maps      typed objects       UI state
```

The request starts **once** in `initState()` and is stored in a field. It is never started inside `build()`, because `build()` runs on every rebuild and would send a new request each time.

## Project structure

```
lib/
├── main.dart            # Post list screen: loading / error / data, refresh, send button
├── post.dart            # Post model with fromJson and toJson
├── api_service.dart     # fetchPosts() (GET) and createPost() (POST)
├── ai_service.dart      # AiService.ask(prompt) for the Claude API
└── ask_ai_screen.dart   # Ask AI screen: text field, Send, answer area
test/
└── widget_test.dart     # Unit test for the Post model
```

## API endpoints

| Endpoint | Method | Success code | Returns |
|---|---|---|---|
| `/posts` | GET | `200 OK` | A list of all posts |
| `/posts` | POST | `201 Created` | The new post, with id `101` |

## Getting started

### Prerequisites
- Flutter SDK (`flutter doctor` shows no errors)
- Chrome, an Android emulator or the iOS Simulator

### Install and run
```bash
git clone https://github.com/hady1012/post_reader.git
cd post_reader
flutter pub get
flutter run -d chrome
```

### Run with the Ask AI screen
```bash
flutter run -d chrome --dart-define=AI_API_KEY=your_key_here
```
Open it from the robot icon in the app bar.

### Run the tests
```bash
flutter test
```

## Security note

The API key is **never** stored in the source code or committed to Git. It is read at build time with `String.fromEnvironment('AI_API_KEY')`. Even so, a key built into a shipped app can be extracted, so a production app should call its own backend and keep the key only on the server.

## Screenshots

| Post list | Created post |
|---|---|
| ![Post list](screenshots/post_list.png) | ![Created post #101](screenshots/created_post.png) |

**Ask AI error state:** the request reached the API, but the account had no credit, so the error screen with **Retry** is shown.

![Ask AI error](screenshots/ask_ai_error.png)

## What I learned

- Sending HTTP GET and POST requests with the `http` package
- Writing asynchronous code with `Future` and `async` / `await`
- Mapping JSON to a typed Dart model class
- Handling the loading, error and data states in the UI
- Keeping API keys out of source code

## Author

**Hady Amasha**, fourth-year Software Engineering student
GitHub: [@hady1012](https://github.com/hady1012)
