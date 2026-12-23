# World Time

A Flutter application that allows users to view the current time and date across different time zones.

## Features

- View local time across 20 locations.
- Live clock updates without repeated API requests.
- Automatic day and night themes based on the selected location's time.
- Searchable location list with country flags.
- UTC offset and time difference relative to the user's device.
- Loading indicators and error handling.

## Tech Stack

- Flutter
- Dart
- TimeAPI.io
- HTTP, Intl and Flutter SpinKit packages

## Getting Started

Make sure Flutter is installed on your system.

Clone the repository:

```bash
git clone https://github.com/ankitasatpathy03/world_time.git
cd world_time
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

An internet connection is required to fetch time data.

## About

This project was built to explore mobile application development using Flutter, with a focus on API integration, dynamic UI updates, state management and navigation.