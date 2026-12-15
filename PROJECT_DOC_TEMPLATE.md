# [[PROJECT_NAME]] — Project Documentation

[[Two or three sentences: what the app does, who uses it, and the main value it gives.]]

| | |
|---|---|
| Package | `[[package_name]]` — Android/iOS id `[[com.company.app]]` |
| Version | `[[x.y.z+build]]` (`pubspec.yaml`) |
| Platforms | [[Android, iOS]] |
| Languages | [[Arabic, English (RTL supported)]] |
| Backend | [[Backend type, e.g. Frappe / Laravel / Firebase]] |
| Repo | [[REPO_URL]] — branches [[`main`, `development`]] |

---

## Contents
1. [Tech Stack](#1-tech-stack)
2. [Project Structure](#2-project-structure)
3. [App Startup](#3-app-startup)
4. [Navigation](#4-navigation)
5. [Networking](#5-networking)
6. [State Management (Riverpod)](#6-state-management-riverpod)
7. [Data Models (Freezed)](#7-data-models-freezed)
8. [Features](#8-features)
9. [Business Rules](#9-business-rules)
10. [Localization, Theme & UI Conventions](#10-localization-theme--ui-conventions)
11. [Push Notifications](#11-push-notifications)
12. [Getting Started](#12-getting-started)
13. [Build & Release](#13-build--release)
14. [Known Issues & Tech Debt](#14-known-issues--tech-debt)

---

## 1. Tech Stack

| Area | Packages |
|---|---|
| State | `flutter_riverpod` [[version]], `riverpod_annotation`, `riverpod_generator` |
| Models | `freezed`, `json_serializable` |
| Networking | `dio`, [[...]] |
| Navigation | `go_router` |
| Localization | `easy_localization` |
| UI | `flutter_screenutil`, `google_fonts`, [[...]] |
| [[Area]] | [[packages]] |
| Codegen | `build_runner`, [[...]] |

---

## 2. Project Structure

```text
lib/
├── main.dart
├── features/
│   ├── [[feature]]/              # [[What it does]]
│   └── [[feature]]/              # [[What it does]]
└── src/
    ├── constants/              # [[EndPoints, ApiResponse, Keys, env keys]]
    ├── extensions/             # [[...]]
    ├── localization/           # [[...]]
    ├── network/                # [[Dio client, interceptor, exceptions]]
    ├── routing/                # [[go_router config + Routes]]
    ├── shared_widgets/         # [[App-wide widgets]]
    ├── theme/                  # [[AppColors, AppTextStyle, AppTheme]]
    └── utils/                  # [[Alerts, toasts, validators, helpers]]
```

### Feature anatomy
```text
features/<feature>/
├── data/
│   ├── datasources/            # Calls NetworkService with EndPoints
│   └── repositories/           # Wraps datasource, returns ApiResponse<T>
├── domain/
│   └── model/                  # Freezed models (one folder per model)
└── presentation/
    ├── controller/             # <name>_controller.dart + <name>_state.dart
    ├── screens/
    └── widgets/<screen>_page/  # Small widgets for one screen
```

**Data flow:** `Screen → Controller → Repository → DataSource → NetworkService (Dio) → API`

---

## 3. App Startup

`main.dart` runs these in order:

1. [[Initialization step, e.g. Firebase]]
2. [[Load `.env`]]
3. [[Create ProviderContainer / preload providers]]
4. [[Splash handling]]
5. `runApp`, with the widget tree:
   - [[ProviderScope]]
   - → [[EasyLocalization]]
   - → [[App]].

`App` ([[path]]):
- Wraps the app in [[ScreenUtilInit(width×height)]], then [[...]], then `MaterialApp.router`.
- On start it:
  - [[e.g. checks app version]];
  - [[...]].

---

## 4. Navigation

- `go_router`, created in [[path]] and exposed as [[goRouterProvider]].
- Route paths are in [[path/routes.dart]].
- **Auth gate:**
  - [[What decides login vs home screen]].
  - [[How an expired session is handled]].

| Route | Screen | `extra` |
|---|---|---|
| [[route]] | [[Screen]] | [[type / –]] |
| [[route]] | [[Screen]] | [[type / –]] |

> **Convention:** [[Any project-wide convention, e.g. `id == null` means create, `id != null` means update.]]

### Bottom navigation
[[MainScreen]] ([[path]]) switches tabs with [[provider]]:

| Index | Tab |
|---|---|
| 0 | [[Tab]] |
| 1 | [[Tab]] |

[[Any rule on the center button / tabs.]]

---

## 5. Networking

| Piece | File | Notes |
|---|---|---|
| Dio | [[path]] | [[provider, base URL env key, timeouts]] |
| NetworkService | [[path]] | [[get/post/put/delete wrapper]] |
| Interceptor | [[path]] | [[headers added, 401 handling]] |
| ApiResponse | [[path]] | [[fields, how failure is detected]] |
| Endpoints | [[path]] | [[...]] |
| Exceptions | [[path]] | [[which exception is used]] |

**Important:** [[How errors reach the repository — thrown or resolved — and what repositories must check.]]

### Endpoints by area
| Area | Endpoints |
|---|---|
| [[Auth]] | [[endpoints]] |
| [[Area]] | [[endpoints]] |

---

## 6. State Management (Riverpod)

All providers use **code generation**. After changing one, run `build_runner` (see [§7](#7-data-models-freezed)).

### Conventions
- **Controller + State:** each controller is an `AsyncNotifier` with a state class (`init()` factory + `copyWith`).
- **Field-level loading:** fields that load on their own are `AsyncValue<T>` inside the state.
- **Side effects:** screens react with `ref.listen`:
  - `AsyncLoading` → [[loading dialog]];
  - `AsyncData` → [[pop + success toast]];
  - `AsyncError` → [[pop + error toast]].
- **Which `ref` call to use:**
  - `ref.watch(provider.select(...))` in build;
  - `ref.read` in callbacks;
  - `ref.listen` for dialogs, toasts and navigation.

### Lifetime rules
| Use | Annotation | Examples |
|---|---|---|
| Screen/flow state | `@riverpod` (autoDispose) | [[Controllers]] |
| App-wide state | `@Riverpod(keepAlive: true)` | [[Controllers]] |
| Fetch once & cache | keepAlive functional provider | [[Providers]] |
| One instance per id | family `build(String? id)` | [[Controllers]] |

### Key providers
| Provider | Feature | Purpose |
|---|---|---|
| [[provider]] | [[feature]] | [[purpose]] |
| [[provider]] | [[feature]] | [[purpose]] |

[[Any special sync between providers.]]

---

## 7. Data Models (Freezed)

- Models live in `features/<feature>/domain/model/<model_name>/`.
- Every API model is `@freezed` with `fromJson`, and uses `@JsonKey(name: 'snake_case')`.
- Lists use `@Default([])`.

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated files (`*.g.dart`, `*.freezed.dart`) [[are / are not]] committed.

Main models:
- `[[Model]]`: [[main fields]].
- `[[Model]]`: [[main fields]].

---

## 8. Features

<!-- Copy this block once per feature. -->

### [[feature]]: [[short title]]
| Screen | What it does |
|---|---|
| [[Screen]] | [[What it does]] |

- Controllers:
  - `[[Controller]]` ([[keepAlive / autoDispose]]): [[main methods]].
- Flow:
  1. [[Step]]
  2. [[Step]]
- Notes: [[...]]

---

## 9. Business Rules

| Topic | Rule |
|---|---|
| [[Roles]] | [[...]] |
| [[Statuses]] | [[...]] |
| [[Limits]] | [[...]] |

---

## 10. Localization, Theme & UI Conventions

**Localization:**
- Use `easy_localization` with [[assets/translations/{ar,en}.json]].
- Never hard-code user-facing text: use `'key'.tr()` / `context.tr('key')`.
- Change the language with [[...]].

**Theme:**
- `AppColors` ([[path]]): primary [[#HEX]], [[...]]. Never hard-code colors.
- `AppTextStyle` ([[path]]):
  - Uses `google_fonts` + ScreenUtil `.sp`.
  - Naming is `<font><Weight><Size>`, e.g. [[rubikSemiBold18]].
- The default app font is [[Font]].
- Sizes use ScreenUtil (`.w .h .sp .r`) on a [[width×height]] design.

**Widgets:**
- Keep widgets small and stateless where possible.
- Name them `ScreenName + Description`.
- Put them in `widgets/<screen>_page/<screen>_page_<widget>.dart`.

**Helpers:**
- Messages: [[...]]
- Dialogs: [[...]]
- Buttons and app bar: [[...]]
- States (error / empty): [[...]]
- Lists: [[...]]
- Spacing: [[...]]

---

## 11. Push Notifications

- [[Service path]]:
  - [[What it initializes]].
- [[When / how the device token is sent]].
- **Not finished:** [[... or "N/A"]]

---

## 12. Getting Started

**Requirements:** Flutter [[version]] (Dart [[version]]), Android Studio, Xcode (macOS).

```bash
git clone [[REPO_URL]]
cd [[folder]]
git checkout [[development]]
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

**Config you need:**

| File / setting | Purpose |
|---|---|
| `.env` (root) | [[KEY_NAMES only — never values]] |
| [[file / setting]] | [[purpose / where to get it]] |

**Permissions used:**
- [[Permission]]

---

## 13. Build & Release

- **Versioning:** bump `version:` in `pubspec.yaml` (`x.y.z+build`).
- **Android:** `flutter build appbundle --release`. [[Signing / flavors]].
- **iOS:** `flutter build ipa --release`. Bundle id [[...]].
- **Icons:** [[...]]
- **Splash:** [[...]]
- **Commit style:** [[...]]

---

## 14. Known Issues & Tech Debt

**Security:**
- [[...]]

**Platform:**
- [[...]]

**Code quality:**
- [[...]]

**Bugs:**
- [[...]]

**Unused code** (candidates for removal):
- [[...]]
