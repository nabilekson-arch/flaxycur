# Flaxify Android (No Android Studio Required)

This project is a Kotlin + Jetpack Compose Android app scaffold for Flaxify.

## What is implemented

- Dark-only Spotify-like structure and components
- Bottom navigation tabs: Home, Search, Library, Install
- Routes: Home, Search, Library, Playlist, About, DMCA
- Mini player + expanded player UI
- No-key YouTube search via Piped (YouTube index)
- Local persistence for likes/playlists/track metadata (SharedPreferences)
- Debounced search (600ms)

## Required setup (Windows, no Android Studio)

1. Install JDK 17.
2. Install Android SDK command-line tools.
3. Install platform + build tools with `sdkmanager`.
4. Install Gradle (or generate Gradle wrapper from a machine that has Gradle).

## Build APK from terminal

From project root:

```powershell
gradle wrapper
.\gradlew.bat assembleDebug
```

APK output:

`app\build\outputs\apk\debug\app-debug.apk`

## If Java/Gradle are not installed yet

- Install JDK 17: [https://adoptium.net/temurin/releases/?version=17](https://adoptium.net/temurin/releases/?version=17)
- Install Gradle: [https://gradle.org/install/](https://gradle.org/install/)
- Android command line tools: [https://developer.android.com/studio#command-tools](https://developer.android.com/studio#command-tools)

## Notes

- Playback extraction for YouTube streams is prepared for ExoPlayer + NewPipeExtractor dependency usage.
- If you want, next step is wiring a concrete `PlayerManager` that resolves stream URLs per track id and handles end-to-end playback state syncing with the UI.
