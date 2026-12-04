# Live Weather App 🌤️

**Student Name:** Samah Ramadan Nagy
**University:** Kafr El-Sheikh University
**Faculty:** Faculty of Artificial Intelligence
**Course:** Mobile Development
**Assignment:** Section 8 – Live Weather App
**Academic Year:** 2026–2027

---

## Project Overview

A Flutter mobile application that displays real-time weather information for five cities using the free [Open-Meteo API](https://open-meteo.com/).

The application uses **Riverpod** for state management and **Dio** for handling HTTP requests.

## Features

- Fetch real temperature and wind speed from Open-Meteo.
- Choose between five cities: Cairo, Amman, Riyadh, Dubai, and London.
- Automatically fetch updated weather data when the selected city changes.
- Display loading, data, and error states.
- Show a friendly error message with a "Try Again" button.
- Refresh weather data using the refresh button.
- Display weather icons based on temperature (hot, mild, and cold).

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

## Screenshots

\<table>   \<tr>     \<th align="center">Loading State\</th>     \<th align="center">Weather Data State\</th>   \</tr>   \<tr>     \<td align="center">       \<img src="screenshots/loading.png" width="280" alt="Loading State"/>     \</td>     \<td align="center">       \<img src="screenshots/weather_data.png" width="280" alt="Weather Data State"/>     \</td>   \</tr> \</table>

## Demo Video

[Watch the Live Weather App Demo](https://drive.google.com/file/d/1qVo4mlKQGTMzdSjtoQyCC1Szjgj72nSq/view?usp=sharing)

## State Management

Riverpod manages the selected city and weather data.

When the user selects a different city, the weather provider automatically fetches updated weather information. The application also handles loading and error states using Riverpod's `AsyncValue`.
