# 🍞 Roti Bank – Flutter Application

An assignment given by **Roti Bank** as part of the internship selection process.

This project is a Flutter-based application that demonstrates Firebase Realtime Database integration, city and country listing, database updates, and weather information retrieval.

## ✨ Features

The application provides three main functionalities:

### 1. City & Country List
- Displays a list of cities along with their respective countries.

### 2. Update City Name
- Allows users to update a city name.
- Updates the corresponding information in Firebase Realtime Database.

### 3. Search City Weather
- Allows users to search for weather information by entering a city name.
- Fetches and displays weather information for the selected city.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| Firebase Realtime Database | Cloud database for storing city information |
| BLoC | State management |
| Equatable | Simplifies state and event comparisons |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Firebase account

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/vidyaarumugam/Roti-Bank-Assignment.git
   ```

2. Navigate to the project directory:

   ```bash
   cd roti-bank
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase:
   - Create or select a Firebase project.
   - Configure Firebase Realtime Database.
   - Add the appropriate `google-services.json` file under `android/app/`.
   - Configure database security rules according to the application's requirements.

5. Run the application:

   ```bash
   flutter run
   ```

## 🔥 Firebase Integration

Firebase Realtime Database is used to store city information. The application connects to Firebase to perform database write operations.

## 📌 Project Purpose

This application was developed as part of the Roti Bank internship qualification assignment to demonstrate practical knowledge of Flutter development, Firebase integration, API interaction, and state management.

---