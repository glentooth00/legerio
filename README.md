# legerio

📱 Ledgerio (Flutter Finance App)

A modern Flutter-based finance tracking application featuring a premium UI, animated login experience, and local SQLite authentication system.

✨ Features
🎨 Premium glassmorphism UI design
🌊 Animated floating background bubbles
🔐 User registration & login system
🗄️ Local SQLite database storage
🔑 Password hashing (SHA-256)
🔄 Smooth transition between Login & Register screens
📊 Dashboard landing page after authentication
📱 Responsive mobile-first design

🧱 Tech Stack
Flutter (Dart)
SQLite (sqflite)
Crypto (SHA-256 hashing)
Material Design 3 UI concepts

📂 Project Structure
lib/
│
├── main.dart
├── auth_container.dart
├── login_page.dart
├── registration_page.dart
├── dashboard_page.dart
│
├── services/
│   ├── auth_service.dart
│
├── database/
│   ├── db_helper.dart
│
├── painters/
│   ├── bubble_painter.dart
│
└── assets/
    └── images/
        └── logo.png

        🚀 Getting Started
1. Clone the project
git clone https://github.com/yourusername/ledgerio.git
cd ledgerio
2. Install dependencies
flutter pub get
3. Run the app
flutter run
🗄️ Database Setup

The app uses SQLite with a local database file:

Table: users

- id (INTEGER PRIMARY KEY)
- username (TEXT)
- email (TEXT UNIQUE)
- password (TEXT - hashed)

Database is automatically created on first app launch.

🔐 Authentication Flow
User registers an account
Password is hashed using SHA-256
Data is stored locally in SQLite
User logs in with email + password
Credentials are verified against database
On success → redirected to Dashboard
🎨 UI Highlights
Glassmorphism login card
Soft white premium background
Animated floating bubbles
Smooth fade transition between auth screens
Clean fintech-style interface

⚠️ Security Note

This project uses local SQLite storage with hashed passwords for learning purposes only.
For production apps, use secure authentication systems like:

Firebase Authentication
OAuth 2.0
Supabase Auth