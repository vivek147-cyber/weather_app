# 🌦️ Weather App

A simple Flutter weather application that allows users to search for cities and view current weather information with offline support.

## 📱 Features

- Search for any city and get current weather data
- Display temperature, weather condition, and city name
- Loading and error state handling
- Offline/online network detection with snackbar notifications
- Persist last searched city data locally
- Clean Architecture implementation
- Unit tests included

## 🛠️ Tech Stack

- **Flutter**: ≥3.0.0
- **State Management**: Riverpod
- **HTTP Client**: http package
- **Local Storage**: shared_preferences
- **Network Detection**: connectivity_plus
- **Testing**: flutter_test

## 📂 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   ├── errors/
│   │   └── failures.dart
│   ├── network/
│   │   └── network_info.dart
│   └── utils/
│       └── snackbar_utils.dart
├── features/
│   └── weather/
│       ├── data/
│       │   ├── models/
│       │   │   └── weather_model.dart
│       │   ├── datasources/
│       │   │   ├── weather_remote_datasource.dart
│       │   │   └── weather_local_datasource.dart
│       │   └── repositories/
│       │       └── weather_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── weather_entity.dart
│       │   └── repositories/
│       │       └── weather_repository.dart
│       │       └── weather_repository_impl.dart
│       └── presentation/
│           ├── providers/
│           │   └── weather_provider.dart
│           │   └── weather_notifier.dart
│           ├── pages/
│           │   └── weather_page.dart
│           ├── state/
│           │   └── weather_state.dart
│           └── widgets/
│               ├── weather_display.dart
│               ├── search_widget.dart
│               └── loading_widget.dart
└── main.dart
```

## 🔧 Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repo link>
   cd weather_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Weather API**

   - Get your API key from [OpenWeatherMap](https://openweathermap.org/api)
   - Replace `your_openweathermap_api_key_here` in `.env` file with your actual API key:
     ```
     WEATHER_API_KEY=your_actual_api_key_here
     ```

4. **Run the app**
   ```bash
   flutter run
   ```

5. **Run tests**
   ```bash
   flutter test
   ```

## 🏗️ Architecture

The app follows **Clean Architecture** principles:

- **Core Layer**: Contains utilities, constants, and error handling
- **Data Layer**: Models, API services, and local storage implementation
- **Domain Layer**: Business entities and repository interfaces
- **Presentation Layer**: UI components and state management with Riverpod

## 💾 Persistence Strategy

Using `shared_preferences` for simple key-value storage:
- Stores the last successful weather data as JSON
- Automatically loads cached data on app startup
- Falls back to cached data when offline

## 🌐 Network Handling

- Uses `connectivity_plus` to monitor network status
- Shows snackbar when going offline/online
- Automatically fetches fresh data when connection is restored
- Falls back to cached data when offline

## 🧪 Testing

The project includes unit tests for:
- JSON parsing in WeatherModel
- Repository logic
- Network connectivity checks

## 📋 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.4.9
  http: ^1.1.2
  shared_preferences: ^2.2.2
  connectivity_plus: ^5.0.2
  flutter_dotenv: ^5.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.4.4
```

## 🚀 Building APK

```bash
flutter build apk --release
```

