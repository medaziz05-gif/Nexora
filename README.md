# Nexora

A real-time chat application built with **Flutter** and **Firebase**. Users can create an account, find other users, and exchange messages instantly, with a clean interface that supports light and dark themes.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)

## ✨ Features

- **Authentication**: register and log in with email and password, with a "forgot password" flow
- **Real-time messaging**: one-to-one chats powered by Cloud Firestore streams
- **Delete messages**: remove messages you sent
- **User search**: browse all registered users and filter them by name
- **Profile page**: view and edit your first and last name
- **Dark mode**: switch between light and dark themes from Settings
- **Push notifications**: Firebase Cloud Messaging integration
- **Auth gate**: automatically routes users to the login page or the home page depending on their session

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| Framework | Flutter (Dart) |
| Authentication | Firebase Auth |
| Database | Cloud Firestore |
| Notifications | Firebase Cloud Messaging |

## 📁 Project Structure

```
lib/
├── Components/          # Reusable widgets
│   ├── chat_bubble.dart
│   ├── drawer.dart
│   ├── search_bar.dart
│   └── user_tile.dart
├── models/
│   └── message.dart     # Message data model
├── pages/
│   ├── login_page.dart
│   ├── register_page.dart
│   ├── forgot_pw_page.dart
│   ├── home_page.dart   # List of users
│   ├── chat_page.dart   # Conversation screen
│   ├── profile_page.dart
│   └── setting_page.dart
├── services/
│   ├── auth/            # AuthService, AuthGate, login/register switch
│   ├── chat/            # ChatService (send, receive, delete messages)
│   └── notification/    # Firebase Messaging setup
├── firebase_options.dart
└── main.dart
```

## 🗄️ Firestore Data Model

```
users/{uid}
  ├── firstName
  ├── lastName
  ├── email
  └── uid

chat_rooms/{uidA_uidB}/messages/{messageId}
  ├── senderId
  ├── senderEmail
  ├── receiverID
  ├── message
  └── timestamp
```

The chat room ID is built by sorting the two user IDs and joining them with `_`, so both users always share the same conversation.

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- A [Firebase](https://console.firebase.google.com/) project with **Authentication** (Email/Password) and **Cloud Firestore** enabled
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/medaziz05-gif/Nexora.git
   cd Nexora
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Connect your own Firebase project**
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This regenerates `lib/firebase_options.dart` for your project.

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔒 Firestore Security Rules (recommended)

Restrict access so only signed-in users can read and write:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

For production, tighten these rules so users can only access their own chats.

## 🗺️ Roadmap

- [ ] Profile pictures
- [ ] Read receipts and typing indicators
- [ ] Group chats
- [ ] Image and file sharing
- [ ] Persist the theme choice between sessions

## 🤝 Contributing

1. Fork the project
2. Create your branch (`git checkout -b feature/NewFeature`)
3. Commit your changes (`git commit -m "Add NewFeature"`)
4. Push to the branch (`git push origin feature/NewFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 👤 Author

**Med Aziz**: [@medaziz05-gif](https://github.com/medaziz05-gif)