# Generator & Power Cost Calculator

A Flutter app for comparing estimated generator, EDL, and solar/UPS electricity costs. Enter your generator amps and price per amp, daily EDL hours, and load in watts to see the three estimates, the lowest-cost option, and the difference between the highest and lowest estimates.

## Features

- Calculates and displays generator, EDL, and solar/UPS cost estimates.
- Highlights the lowest-cost option and potential savings.
- Validates inputs before calculating.
- Uses a responsive Material 3 interface.

## Getting started

### Requirements

- Flutter SDK (Dart 3.13 or newer)
- A supported Flutter target, such as Android, iOS, or web

### Run the app

From the project directory:

```sh
flutter pub get
flutter run
```

To run on a specific connected device or browser, first check available targets with `flutter devices`, then pass its ID to `flutter run -d <device-id>`.

## Using the calculator

1. Enter generator amps and the price per amp.
2. Enter the number of EDL hours per day (0–24).
3. Enter the electrical load in watts.
4. Tap **Calculate** to compare the estimates.

Inputs must be positive numbers, except EDL hours, which may be zero.

## Calculation notes

The current rates and formulas are illustrative examples defined in `lib/main.dart`, not live tariffs or a quote. EDL and solar/UPS use hard-coded per-kWh rates, and the calculation applies a 30-day estimate. The generator estimate is amps multiplied by price per amp. Update the example rates and formulas to match your local tariffs, billing period, and generator pricing before relying on the results.

## Development checks

```sh
flutter analyze
flutter test
```
