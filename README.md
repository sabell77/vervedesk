# VerveDesk

A cross-platform service-catalog management application built with **Flutter**, **Firebase Authentication**, and **Cloud Firestore**. VerveDesk enables authenticated users to create, view, update, and delete service listings with real-time cloud synchronization.

---

## Features

- **User Authentication:** Secure email and password registration, login, and session logout powered by Firebase Authentication, complete with client-side form validation and descriptive error alerts.
- **Real-Time Service Catalog (CRUD):**
    - **Create:** Add new services with a title, description, and category icon.
    - **Read:** Stream live updates from Cloud Firestore in a responsive catalog layout.
    - **Update:** Edit existing service details and category icons in place.
    - **Delete:** Remove outdated services with instant database synchronization.
- **Automated Widget Testing:** Includes form-validation and UI rendering tests for the Home, Login, and New Account screens (`flutter test`).

---

## Tech Stack

- **Frontend:** Flutter & Dart (Material 3)
- **Authentication:** Firebase Authentication (`firebase_auth`)
- **Database:** Cloud Firestore (`cloud_firestore`)

---

## Project Structure

    lib/
    ├── main.dart                     # App entry point & Firebase initialization
    ├── firebase_options.dart         # Platform-specific Firebase configuration
    ├── models/
    │   └── service_item.dart         # Service data model & Firestore serialization
    ├── services/
    │   ├── auth_service.dart         # Firebase Authentication wrapper
    │   └── firestore_service.dart    # Cloud Firestore CRUD operations
    └── screens/
        ├── home_page.dart            # Landing screen with navigation actions
        ├── new_account_page.dart     # User registration screen
        ├── login_page.dart           # Member sign-in screen
        └── service_page.dart         # Authenticated service catalog & CRUD modals
    test/
    └── widget_test.dart              # Automated UI & form validation tests

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured
- A configured Firebase project with **Email/Password Authentication** and **Cloud Firestore** enabled

## Installation & Setup

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured
- A configured Firebase project with **Email/Password Authentication** and **Cloud Firestore** enabled

### Steps

1. **Clone the repository:**

   ```bash
   git clone https://github.com/sabell77/vervedesk.git
   cd vervedesk
   ```

2. **Install dependencies:**

   ```bash
   flutter pub get
   ```

3. **Run the application:**

   ```bash
   flutter run
   ```

4. **Run automated tests:**

   ```bash
   flutter test
   ```