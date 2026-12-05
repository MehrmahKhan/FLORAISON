# Floraison

Floraison is our final year project at FAST NUCES Lahore. It's an AI plant care and breeding app.

You take a photo of a plant and the app tells you what it is, checks its health, works out its growth stage and finds flowers, buds and fruit. It keeps a history of each plant and gives care tips. For breeders, it records crosses, compares how they did, and gives an early estimate of how a planned cross might turn out.

## Team

Maryam Batool, Sarah Shahid and Mehrmah Khan

Advisor: Daniyal Farhat

## What's in this repo

| Folder | What it holds |
|---|---|
| `app/` | The Flutter app. One codebase for the web version and the Android app. |
| `backend/` | The application server and model service (coming later). |
| `ml/` | Model training code and notebooks (coming later). Datasets are not stored here. |

## Running the app

You need Flutter installed. Check with `flutter doctor`.

```
cd app
flutter pub get
flutter run -d chrome
```

Use `flutter run -d chrome` for the web version, or plain `flutter run` with an Android phone or emulator connected.

## Screens so far

Home, Identify, Health check, Growth stage, Cross results and Predict a cross. They use sample data for now. Later they will connect to the backend and the models.
