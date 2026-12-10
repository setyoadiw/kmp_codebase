# KMP Codebase Starter 🚀

A clean, modular **Compose Multiplatform** starter for **Android and iOS**: one Kotlin codebase for business logic *and* UI. It follows **Clean Architecture** with the **Repository pattern** and **MVI**, and ships with **Koin** (DI), **Ktor** (networking), **Room** (local persistence), **Coil** (images) and **Navigation Compose**.

The sample feature shows top headlines from [NewsAPI](https://newsapi.org).

---

## ✨ Features

- 📱 Shared UI with Compose Multiplatform (Android and iOS)
- 🧱 Clean Architecture layers: `data` → `domain` → `presentation`
- 🔁 MVI-style `BaseViewModel` with `State`, `Action` and one-off `Event`s
- 🌐 Ktor client with timeouts, logging (API key masked) and typed error handling (`ApiResult` / `Resource`)
- 🗄️ Room KMP database with the bundled SQLite driver
- 💉 Koin modules split into shared, platform and view model modules
- 🧭 Type-safe navigation with `@Serializable` routes
- 🔑 API key read from `local.properties`, never committed
- 🍏 One-command iOS run from the terminal (`./run-ios.sh`)

## 🛠️ Tech Stack

| Area | Library | Version |
|---|---|---|
| Language | Kotlin | 2.2.0 |
| UI | Compose Multiplatform | 1.8.2 |
| Navigation | JetBrains Navigation Compose | 2.9.0-beta03 |
| Lifecycle / ViewModel | JetBrains Lifecycle | 2.9.1 |
| DI | Koin | 4.1.0 |
| Networking | Ktor (OkHttp on Android, Darwin on iOS) | 3.2.2 |
| Serialization | kotlinx.serialization | 1.9.0 |
| Database | Room + SQLite bundled | 2.7.2 / 2.5.2 |
| Images | Coil 3 | 3.2.0 |
| Build | Android Gradle Plugin / KSP | 8.11.1 / 2.2.0-2.0.2 |

All versions live in [`gradle/libs.versions.toml`](gradle/libs.versions.toml).

## 📂 Project Structure

```
kmp_codebase/
├── androidApp/                 # Android application (MainActivity, Application, Koin start)
├── composeApp/                 # Shared KMP module (logic + UI)
│   ├── schemas/                # Exported Room schemas
│   └── src/
│       ├── commonMain/
│       │   ├── composeResources/   # Fonts, strings
│       │   └── kotlin/com/setyo/mycmpapplication/
│       │       ├── app/            # MainApp, NavHost, routes
│       │       ├── core/
│       │       │   ├── data/       # database/, network/ (HttpClientFactory, ApiResult, NetworkOnlyResource)
│       │       │   ├── domain/     # Resource, ErrorType
│       │       │   └── presentation/  # BaseViewModel, theme
│       │       ├── di/             # Koin modules
│       │       └── news/           # Sample feature
│       │           ├── data/       # DTOs, mappers, remote data source, repository impl
│       │           ├── domain/     # Models, repository interface
│       │           └── presentation/  # NewsPage, NewsViewModel, State/Action/Event
│       ├── androidMain/        # OkHttp engine, Android DatabaseFactory
│       └── iosMain/            # Darwin engine, iOS DatabaseFactory, MainViewController
├── iosApp/                     # Xcode project (SwiftUI host, CocoaPods)
└── run-ios.sh                  # Build and run on the iOS simulator from the terminal
```

## 🏛️ Architecture

```
Composable ──Action──▶ ViewModel ──▶ Repository (interface, domain)
    ▲                     │                 │
    └──── StateFlow ◀─────┘                 ▼
          Event (one-off)          RepositoryImpl (data)
                                    ├── RemoteDataSource (Ktor) ─▶ ApiResult<T>
                                    └── Room DAO
                                            │
                              NetworkOnlyResource ─▶ Flow<Resource<T>>
                                                    (Loading / Success / Error)
```

- **`ApiResult<T>`**: the raw network outcome. `networkCallResult {}` maps HTTP status codes and exceptions to `ErrorType.Remote` (timeout, no internet, unauthorized, server and so on).
- **`Resource<T>`**: what the UI layer sees, with a localized error message from `composeResources`.
- **`BaseViewModel<State, Action, Event>`**: holds `state: StateFlow`, an `effect` flow for one-off events, `onAction()` for user intents, and `onStart()`, which runs when the UI starts collecting.

## ✅ Requirements

- macOS (required for iOS; Android also builds on Windows and Linux)
- **JDK 17+**
- **Android Studio** or **IntelliJ IDEA** with the Android and Kotlin Multiplatform plugins
- Android SDK 35
- For iOS: **Xcode** (16+) and **CocoaPods** (`brew install cocoapods`)

## ⚙️ Setup

1. Clone the repo and open the root folder in Android Studio or IntelliJ IDEA.
2. Get a free API key at [newsapi.org](https://newsapi.org) and add it to `local.properties` in the project root:
   ```properties
   sdk.dir=/path/to/Android/sdk
   NEWS_API_KEY=your_api_key_here
   ```
   At build time the key is turned into a generated `ApiConfig` object (`composeApp/build/generated/apiConfig`) and sent in the `X-Api-Key` header. `local.properties` is git-ignored. If the key is missing, the app shows *"Invalid or missing API key."*
3. Let Gradle sync finish.

## ▶️ Run

### Android

Select the **androidApp** run configuration and press ▶, or from the terminal:

```bash
./gradlew :androidApp:installDebug
```

### iOS

**From the terminal, without opening Xcode:**

```bash
./run-ios.sh                  # default simulator: iPhone 17 Pro
./run-ios.sh "iPhone 17"      # pick another simulator
```

The script runs `pod install` if needed, boots the simulator, builds with `xcodebuild` (which also builds the Kotlin framework through Gradle), installs the app, launches it and streams its logs. List available simulators with `xcrun simctl list devices available`.

**From the IDE:** select the **iosApp** run configuration (needs the Kotlin Multiplatform plugin).

**From Xcode:** run `cd iosApp && pod install`, then open **`iosApp/iosApp.xcworkspace`** (not the `.xcodeproj`) and run it.

## 🧩 Adding a New Feature

1. **Domain**: create models and a repository interface in `feature/domain/`.
2. **Data**: add DTOs (`@Serializable`), a mapper, a remote data source using `networkCallResult { client.get(...) }`, and a repository implementation that returns `NetworkOnlyResource<...>().asFlow()`.
3. **Presentation**: add `State`, `Action` and `Event` types, a ViewModel extending `BaseViewModel`, and a Composable page.
4. **DI**: register the data source and repository in `di/sharedModule.kt` and the ViewModel in `di/viewModelModules.kt`.
5. **Navigation**: add a `@Serializable` route to `AppRoute` and a `composable<...>` entry in `AppNavHost`.

For a **Room** change, add the entity to `NewsDatabase`, bump its `version`, and rebuild. KSP regenerates the database for every target, and the schema is exported to `composeApp/schemas/`.

## 🧰 Useful Commands

```bash
./gradlew :androidApp:assembleDebug                            # build Android APK
./gradlew :composeApp:compileKotlinIosSimulatorArm64           # compile shared code for iOS
./gradlew :composeApp:linkPodDebugFrameworkIosSimulatorArm64   # build the iOS framework
./gradlew clean                                                # clean build outputs
```

## 🩺 Troubleshooting

| Problem | Fix |
|---|---|
| `Unsupported class file major version` / JDK errors | Set the Gradle JDK to 17+ (*Settings → Build Tools → Gradle*) |
| No **androidApp** run configuration | Enable the Android plugin and re-sync Gradle |
| iOS: `No such module 'composeApp'` / pod errors | `cd iosApp && pod install`, then rebuild |
| iOS link fails with `Failed to build cache for …` | Check that library versions are compatible with the Kotlin version, or try `kotlin.native.cacheKind=none` in `gradle.properties` |
| News list is empty / "Invalid or missing API key" | Set `NEWS_API_KEY` in `local.properties` and rebuild |
| KSP / Room errors after editing entities | `./gradlew clean`, then build again |

## 📄 License

No license has been specified yet.
