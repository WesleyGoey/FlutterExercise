<div align="center">

# 🏨 FlutterExercise

**A small hotel booking app for Golden Tulip Holland Resort Batu: browse the hotel page, then book through a validated form.**

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=flat&logo=dart&logoColor=white)

</div>

> DEPD course exercise (Flutter Fundamentals) at **Universitas Ciputra Surabaya** · Dec 2026 · Individual

## Overview

The app has two screens. The home screen shows photos and a description of the hotel, and its **Book Now** button opens the booking form. The form checks that every field is filled in before it confirms the booking.

## Features

| Area | What it does |
| --- | --- |
| **Home** | Main photo, four thumbnails, and a scrollable description over a gradient background |
| **Favorite** | The heart button turns red when tapped, and gray again on the next tap |
| **Booking form** | Full name, email address, phone number, and city, each with its own icon and keyboard type |
| **Validation** | A **Booking Failed** dialog appears if any field is empty |
| **Confirmation** | A dialog shows the entered details, then **OK** returns to the home screen |

## Tech Stack

| | |
| --- | --- |
| App | Flutter (Dart), Material Design |
| Layout | `Stack`, `Column`, `Row`, `Expanded`, `ListView` |
| State | `StatefulWidget` with `setState` |
| Navigation | `Navigator` with `MaterialPageRoute` |
| Testing | Widget tests with `flutter_test` |
| Tested on | iOS Simulator |

## Getting Started

Requires Flutter 3.47 or newer.

```bash
git clone https://github.com/WesleyGoey/FlutterExercise.git
cd FlutterExercise
flutter pub get
```

**Run the app:**

```bash
flutter run
```

**Checks:**

```bash
flutter analyze
flutter test
```

## Project Structure

```text
lib/
├── main.dart      # App entry point and theme
├── home.dart      # Hotel page
└── booking.dart   # Booking form and dialogs
images/            # Hotel photos
test/              # Widget tests
```

## Credits

The hotel name and photos belong to their respective owners and are used here for coursework only.

## Author

[@WesleyGoey](https://github.com/WesleyGoey)
