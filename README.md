# OnBalance

OnBalance is a Flutter mobile app for tracking body metrics collected from a smart bioimpedance scale over Bluetooth Low Energy (BLE).

The goal of the project is to make weight and body composition data easy to capture, understand, and follow over time. OnBalance is designed for people who want a clearer view of their progress beyond weight alone, including metrics such as body fat, muscle mass, hydration, BMI, and related measurements provided by compatible smart scales.

## Project Overview

OnBalance connects to a BLE-enabled bioimpedance scale, reads measurement data, and presents it in a clean tracking experience. The app focuses on consistent personal monitoring, trend visualization, and accessible summaries of body composition changes.

## Core Features

- Smart scale communication through Bluetooth Low Energy.
- Weight tracking from connected measurements.
- Body fat and body composition tracking.
- Support for bioimpedance-based metrics such as muscle mass, hydration, BMI, and related indicators.
- Onboarding flow that introduces scale pairing, data analysis, and progress tracking.
- Light and dark themes through a shared Flutter `AppTheme`.

## Tech Stack

- Flutter
- Dart
- Material 3
- Google Fonts
- BLE smart scale integration

## Current Status

The project is in early development. The current app includes the project theme, onboarding assets, and an example onboarding screen that introduces the main product flow.

## Project Structure

```text
lib/
  domain/
    presentation/
      app_theme.dart
      onboarding/
        onboarding_page.dart

assets/
  images/
    onboarding/
```

## Getting Started

Install the Flutter dependencies and run the app with your preferred Flutter target.

```bash
flutter pub get
flutter run
```

## Product Direction

OnBalance aims to become a reliable personal body metrics tracker for users with smart bioimpedance scales. Future work may include BLE device discovery, scale pairing, measurement parsing, historical charts, goal tracking, local persistence, and optional cloud sync.
