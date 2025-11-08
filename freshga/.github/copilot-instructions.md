## What this repo is

This is a small Flutter mobile app (multi-platform scaffolding present for Android/iOS/Linux/Windows/macOS). The app uses a Material 3 theme and a simple named-route navigation setup. Key app entry points:

- `lib/main.dart` — app root, MaterialApp, `initialRoute` and `routes` map.
- `lib/screens/splash_screen.dart` — startup splash; after a 3s delay it calls `Navigator.pushReplacementNamed(context, '/onboarding')`.
- `pubspec.yaml` — SDK constraint, lints, and assets/fonts (fonts section present but commented).

## Immediate hotspots for an AI agent

- The `routes` map in `lib/main.dart` drives navigation. Use the named-route strings (e.g. `'/'`, `'/onboarding'`) when adding screens.
- `lib/screens/splash_screen.dart` demonstrates the project's UI conventions: Material widgets, `ThemeData` with `useMaterial3`, `colorSchemeSeed`, and `google_fonts` usage.
- Notice: `lib/screens/onboarding/onboarding_screen.dart` is referenced from `main.dart` but is missing from the workspace — expect runtime failures until that file is added or the route removed/changed.

## How to run / build locally (developer workflow)

1. Ensure Flutter SDK is installed and on PATH. Project SDK in `pubspec.yaml` targets Dart >=3.5.3.
2. From project root:

   - Get deps: `flutter pub get`
   - Run on a device: `flutter run -d <device-id>` (PowerShell is the default terminal for this workspace)
   - Build release APK: `flutter build apk`

Notes: `pubspec.yaml` currently does not list `google_fonts` even though `splash_screen.dart` imports it — update `pubspec.yaml` to add `google_fonts: ^X.Y.Z` before running if the package is absent.

## Tests and linting

- Dev dependencies include `flutter_test` and `flutter_lints`. Run tests with `flutter test`.
- Lints are configured via `analysis_options.yaml` at repo root.

## Patterns & conventions to follow when editing/adding code

- Navigation: use named routes in `MaterialApp.routes`. Avoid pushing raw Widgets directly in multiple places — prefer centralized route names.
- The app uses a single global theme in `main.dart`. Change the app-wide color by updating `colorSchemeSeed` there.
- Fonts: when adding custom fonts, update the `flutter:` -> `fonts:` section in `pubspec.yaml`. The repo currently relies on `google_fonts` for the splash screen.
- Assets: `assets/` and `img/` exist; register required assets in `pubspec.yaml` before use.

## Integrations and external dependencies

- No network, database, or Firebase packages are present in code currently. If you add networking (http/dio) or persistent storage (shared_preferences, hive, sqflite), keep platform config files in mind (Android `AndroidManifest.xml`, iOS entitlements).

## Safe edits & PR guidance for AI agents

- Small, local changes are safe: update `pubspec.yaml` to add missing package entries (e.g., `google_fonts`), then run `flutter pub get`.
- When adding new screens, wire them into `lib/main.dart`'s `routes` map and add a constructor with `const` where possible for performance.
- If you add platform permissions (e.g., network, camera), update platform files under `android/`, `ios/`, and document the change in the PR.

## Quick checklist for first PR from an AI agent

1. Run `flutter pub get` and `flutter analyze` locally to catch obvious errors.
2. Verify `lib/main.dart` routes all referenced screen files exist (e.g., `onboarding_screen.dart`).
3. If adding dependencies, update `pubspec.yaml` and confirm no version conflicts.
4. Add small focused tests for new behavior under `test/`.

---
If any of the above points are unclear or you want the instructions adapted (for example, stricter style/lint rules or an example PR template), tell me which area to expand and I will update this file.
