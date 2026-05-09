# Task Manager App

A modern, intuitive task management application built with Flutter and Firebase. This app helps users stay organized by tracking their daily tasks, setting due dates, and monitoring task progress. It also provides motivational quotes to keep users inspired throughout their day.

## Features

- **User Authentication**: Secure sign-up and login functionality using Firebase Authentication.
- **Task Management**: Create, read, update, and delete (CRUD) tasks effortlessly.
- **Task Status Tracking**: Categorize tasks by status: Pending, In Progress, and Completed.
- **Real-time Sync**: Tasks are instantly synchronized across devices using Cloud Firestore.
- **Daily Inspiration**: Fetches and displays motivational quotes to keep users engaged and productive.
- **Modern UI**: Clean and responsive user interface built with Material Design principles.

## Tech Stack

- **Frontend**: [Flutter](https://flutter.dev/) (Dart)
- **Backend/Database**: [Firebase](https://firebase.google.com/) (Authentication & Cloud Firestore)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **API Requests**: [http](https://pub.dev/packages/http) (for fetching quotes)
- **Typography**: [Google Fonts](https://pub.dev/packages/google_fonts)
- **Date Formatting**: [Intl](https://pub.dev/packages/intl)

## Firebase Setup

To run this project, you need to connect it to your own Firebase project:

1. Go to the [Firebase Console](https://console.firebase.google.com/).
2. Create a new project.
3. Enable **Authentication** (Email/Password provider).
4. Enable **Cloud Firestore** and set up the necessary security rules:
   ```text
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId} {
         allow read, write: if request.auth != null && request.auth.uid == userId;
         match /tasks/{taskId} {
           allow read, write: if request.auth != null && request.auth.uid == userId;
         }
       }
     }
   }
   ```
5. Register your Android, iOS, and Web apps in the Firebase console.
6. Run `flutterfire configure` in the project root to generate the `firebase_options.dart` file and configure your platforms.

## Installation Steps

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd task_manager_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   Ensure you have completed the Firebase Setup steps above.

4. **Run the app:**
   ```bash
   flutter run
   ```

## APK Build Command

To generate a release APK for Android, run the following command in the root of the project:

```bash
flutter build apk --release
```

The generated APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

## Folder Structure

```text
task_manager_app/
├── android/                 # Android-specific build configuration
├── ios/                     # iOS-specific build configuration
├── lib/                     # Main source code directory
│   ├── models/              # Data models (e.g., Task)
│   ├── screens/             # UI screens (Home, Login, Signup, Add/Edit Task)
│   ├── services/            # API and Firebase services (Auth, Firestore, Quotes)
│   ├── theme/               # Application styling and theming
│   ├── firebase_options.dart# Firebase configuration file
│   └── main.dart            # Application entry point
├── web/                     # Web-specific build configuration
├── pubspec.yaml             # Project dependencies and assets
└── README.md                # Project documentation
```

