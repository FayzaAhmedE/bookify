# Bookify 📚

A Flutter book discovery application featuring onboarding, Firebase authentication, book browsing and search, and book details, built with **MVVM** architecture and **BLoC / Cubit** state management.

## ✨ Features

- **Splash & Onboarding:** Smooth entry experience introducing the app flow.
- **Authentication:** User sign-up and login powered by Firebase Authentication and Cloud Firestore.
- **Book Discovery & Search:** Browse books and search for titles seamlessly.
- **Book Details:** View detailed book information and available actions.
- **State & Error Handling:** Predictable state management with BLoC/Cubit and structured error handling.

## 🏗️ Architecture & Tech Stack

- **Architecture:** MVVM (Model–View–ViewModel) with feature-based organization
- **State Management:** `flutter_bloc` (BLoC / Cubit)
- **Backend & Auth:** Firebase Authentication, Cloud Firestore
- **Networking & Navigation:** `dio`, `go_router`

## 📁 Project Structure (Overview)

```text
lib/
├── core/
│   ├── API/
│   ├── constants/
│   ├── errors/
│   ├── router/
│   ├── theme/
│   └── utils/
│       └── widgets/
├── features/
│   ├── Auth/
│   │   ├── data/
│   │   │   └── repos/
│   │   └── presentation/
│   │       ├── views/
│   │       │   └── widgets/
│   │       └── view_model/
│   │           ├── login_cubit/
│   │           └── signup_cubit/
│   ├── home/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── book_details/
│   │   │   │   ├── book_model/
│   │   │   │   └── rating/
│   │   │   └── repos/
│   │   └── presentation/
│   │       ├── views/
│   │       │   ├── helper/
│   │       │   └── widgets/
│   │       └── view_model/
│   │           ├── book_details_cubit/
│   │           ├── featured_books_cubit/
│   │           ├── newest_books_cubit/
│   │           └── similar_books_cubit/
│   ├── onboarding/
│   │   ├── data/
│   │   │   └── repos/
│   │   └── presentation/
│   │       ├── models/
│   │       └── views/
│   │           └── widgets/
│   ├── search/
│   │   ├── model/
│   │   │   └── repos/
│   │   └── presentation/
│   │       ├── views/
│   │       │   └── widgets/
│   │       └── view_model/
│   └── splash/
│       ├── model/
│       └── presentation/
│           ├── views/
│           │   └── widgets/
│           └── view_models/
└── main.dart
```

#🚀 Getting Started

  - **Clone the repository: ** [git clone https://github.com/FayzaAhmedE/bookify.git]


## Install dependencies

  - ** flutter pub get

 ## Configure Firebase

  - Add your google-services.json under android/app/ (and iOS configuration if targeting iOS).

   - Ensure Firebase Authentication and Cloud Firestore are enabled in your Firebase console.
     
  ## Run the app

   - **flutter run

## 📱 Preview

| Screen 1 | Screen 2 | Screen 3 |
| :---: | :---: | :---: |
| <img src="https://github.com/user-attachments/assets/22800b4b-e0ad-4c80-8922-e3d04c8b2d01" width="240" alt="Screen 1" /> | <img src="https://github.com/user-attachments/assets/764f3c35-40fd-465b-85d0-87a60580fbf8" width="240" alt="Screen 2" /> | <img src="https://github.com/user-attachments/assets/d8705739-c75e-45c9-afe7-8524a19b59d7" width="240" alt="Screen 3" /> |
| <img src="https://github.com/user-attachments/assets/01a9e27a-ab5e-4d4d-af56-52ade16824a0" width="240" alt="Screen 4" /> | <img src="https://github.com/user-attachments/assets/32ea9ca5-695c-4f0e-91b8-9f657de0ad60" width="240" alt="Screen 5" /> | <img src="https://github.com/user-attachments/assets/18a33e13-a029-43e9-b5ab-66fcf40036e9" width="240" alt="Screen 6" /> |
| <img src="https://github.com/user-attachments/assets/48778052-6944-4258-b1f2-400fb4af4d07" width="240" alt="Screen 7" /> | <img src="https://github.com/user-attachments/assets/718af4d8-268f-4547-b5be-a5fed119a27a" width="240" alt="Screen 8" /> | <img src="https://github.com/user-attachments/assets/0a88316a-1e0d-412a-883e-3068da374aeb" width="240" alt="Screen 9" /> |


