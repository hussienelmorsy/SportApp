# Sports App

A Flutter football app that lists leagues from the [AllSportsAPI](https://allsportsapi.com/). It has an onboarding flow and a splash screen, and uses Cubit for state management.

## Tech stack

- Flutter and Dart
- flutter_bloc / bloc (Cubit)
- http for API requests
- google_fonts, carousel_slider, smooth_page_indicator

## Getting started

1. Clone the project:
   ```bash
   git clone https://github.com/hussienelmorsy/SportApp.git
   cd SportApp
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Get an API key from [allsportsapi.com](https://allsportsapi.com/).
4. Run the app and pass the key at build time. It is not stored in the code:
   ```bash
   flutter run --dart-define=ALLSPORTS_API_KEY=your_key
   ```

Without the key the API request fails and the league screen shows its error state.

## Project structure

```
lib/
  Cubits/     LeagueCubit, SliderCubit
  Genral/     data models, repository and helpers
  screens/    splash, onboarding, home and league screens
test/         model and cubit tests
```
