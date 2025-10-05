# My Note App

A simple note-taking application built with Flutter.

## Features

*   **Create, read, update, and delete notes:** Basic CRUD operations for managing notes.
*   **User authentication:** Secure user accounts with login and logout functionality.
*   **Firebase integration:** Utilizes Firebase for user authentication and storing note data in the cloud.
*   **Deleted Notes:** Ability to view and restore deleted notes.
*   **Theming:** Customizable application theme.

## Getting Started

These instructions will guide you on how to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

*   [Flutter SDK](https://flutter.dev/docs/get-started/install)
*   [Firebase Account](https://firebase.google.com/)

### Installation

1.  **Clone the repository:**

    ```bash
    git clone <repository_url>
    cd my_note_app
    ```

2.  **Set up Firebase:**

    *   Create a new project in the [Firebase Console](https://console.firebase.google.com/).
    *   Configure Firebase Authentication (Email/Password).
    *   Create a Firestore database to store your notes.
    *   Download the [google-services.json](http://_vscodecontentref_/0) (for Android) and `GoogleService-Info.plist` (for iOS) files and place them in the appropriate directories ([app](http://_vscodecontentref_/1) and [Runner](http://_vscodecontentref_/2), respectively).
    *   Enable the Firebase Authentication and Firestore database in the Firebase console.
    *   Update [firebase_options.dart](http://_vscodecontentref_/3) with your Firebase project credentials.

3.  **Install dependencies:**

    ```bash
    flutter pub get
    ```

4.  **Run the app:**

    ```bash
    flutter run
    ```


## Dependencies

*   `flutter_bloc`: State management library.
*   `firebase_core`: Firebase core functionality.
*   `firebase_auth`: Firebase authentication.
*   `cloud_firestore`: Firebase Firestore database.

## Contributing

Contributions are welcome! Please feel free to submit pull requests, report bugs, or suggest new features.


## Author

Kaung Wai Zin
