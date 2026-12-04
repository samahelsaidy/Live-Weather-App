# Live Weather App 🌤️

| Student Information | Details                            |
| ------------------- | ---------------------------------- |
| **Student Name**    | Samah Ramadan Nagy                 |
| **University**      | Kafr El-Sheikh University          |
| **Faculty**         | Faculty of Artificial Intelligence |
| **Course**          | Mobile Development                 |
| **Assignment**      | Section 8 – Live Weather App       |

## Project Overview

A Flutter mobile application that displays real-time weather information for five cities using the free [Open-Meteo API](https://open-meteo.com/) (no API key required).

The application uses **Riverpod** for state management and **Dio** for HTTP requests.

## Features

- Fetch real temperature and wind speed from Open-Meteo.
- Choose between five cities: Cairo, Amman, Riyadh, Dubai, and London.
- Automatically reload weather data when the selected city changes.
- Display loading, data, and error states.
- Friendly error message with a "Try Again" button.
- Refresh button to reload weather data.
- Weather icons based on temperature (hot, mild, and cold).

## Packages

- `flutter_riverpod` – State management.
- `dio` – HTTP requests.

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── city.dart
│   └── weather.dart
├── repo/
│   └── weather_repo.dart
├── providers/
│   ├── city_provider.dart
│   └── weather_providers.dart
└── screens/
    └── weather_screen.dart
```

## API

This project uses the free [Open-Meteo Forecast API](https://api.open-meteo.com/v1/forecast).

No API key is required.

## Setup

1. Install [Flutter](https://docs.flutter.dev/get-started/install).

2. Clone this repository:

   ```bash
   git clone https://github.com/samahelsaidy/Live-Weather-App.git
   ```

3. Open the project folder.

4. Install dependencies:

   ```bash
   flutter pub get
   ```

5. Run the application:

   ```bash
   flutter run
   ```

## Screenshots

\<p align="center">   \<img src="screenshots/loading.png" width="220" alt="Loading State">   \<img src="screenshots/weather_data.png" width="220" alt="Weather Data State"> \</p>

## Demo Video

[Watch the Live Weather App Demo](https://drive.google.com/file/d/1qVo4mlKQGTMzdSjtoQyCC1Szjgj72nSq/view?usp=sharing)

## State Management

Riverpod manages the selected city and weather data. When the user selects a different city, the weather provider automatically fetches updated weather information.
