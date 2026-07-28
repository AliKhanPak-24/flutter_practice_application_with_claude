# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```
flutter pub get                                  # install/resolve dependencies
flutter analyze                                   # static analysis - must be clean before calling work done
flutter test                                      # run the full test suite
flutter test test/widget_test.dart                # run a single test file
flutter test --plain-name "Tapping a Pokemon row navigates to its detail screen"  # run a single test by name
flutter run                                       # run on a connected device/emulator
flutter run -d chrome                             # run on web (app uses path-based URL strategy, no "#/")
```

There is no separate lint command — `flutter analyze` covers both type errors and the `flutter_lints` rule set from `analysis_options.yaml`.

## Architecture

This app's folder structure and infrastructure (not its business logic) were deliberately modeled after an existing production Flutter project, then adapted and cleaned up. Features built so far: `login`, `signup` (both mock/local-only — see below), and `pokemon` (list + detail, real PokeAPI-backed). A project skill at `.claude/skills/flutter-feature/SKILL.md` (`/flutter-feature`) codifies the pattern for adding more.

Not every feature needs every layer described below — `login`/`signup` skip `entity/model/datasource` entirely since they have no real backend; they go straight from `controller/` to a `repository/` that wraps `AppPreferences`. Only add a layer when there's a real reason for it.

**Stack**: GetX (`get`) for state management *and* as the DI/service-locator — not Provider/Riverpod/Bloc/setState. `go_router` for routing. `dio` for HTTP. `get_storage` for local key/value persistence. `flutter_screenutil` + `responsive_framework` for responsive layout.

### Layer map

- **`lib/modules/<feature>/`** — feature-first. Each feature owns:
  - `entity/` — plain domain object, no JSON/serialization concerns.
  - `model/` — wire-format DTOs (`fromJson`), with a `toEntity()` mapper. Never leaves `datasource`/`repository_impl`.
  - `datasource/` — the only place that knows the raw endpoint/JSON shape; calls the shared `ApiClient`, returns `Model`s.
  - `repository/` — an abstract interface (`xxx_repository.dart`) plus a concrete `xxx_repository_impl.dart` that maps `Model → Entity`. This interface/impl split and the `entity/` layer are *not* part of the original reference architecture — they were added deliberately for testability (see "Controller/view wiring" below).
  - `controller/` — a `GetxController` that owns UI state (`.obs` fields, an enum-typed loading state) and calls the repository.
  - `view/` — the screen widget(s).
  - `widget/` — feature-local widgets (shared/generic widgets live in `core/global_widgets/` instead).
- **`lib/core/`** — cross-cutting, feature-agnostic:
  - `global_widgets/` — generic reusable UI: buttons, dialogs, toasts, loading/empty states, and two table widgets (`custom_table_widget.dart` for a standalone table, `custom_sliver_table_widget.dart` for one that composes into a `CustomScrollView`'s `slivers` list with lazily-built rows — see the sticky-header gotcha below before enabling `isHeaderSticky`).
  - `utils/` — `AppColors` (starter palette via `parseColor`), `AppTextStyle` (size/weight presets over the active `ThemeData.textTheme`), `App.log`, `Message` (GetX snackbar helpers).
  - `extensions/`, `preferences/` (`AppPreferences`, a static wrapper over `GetStorage`), `assets/`, `strings/`.
- **`lib/data/api/`** — one shared `ApiClient` (Dio wrapper with `get`/`post`), `AppInterceptors` (bearer-token injection + a `DioException` subclass taxonomy), and `api_endpoints.dart` (every endpoint path/base-URL constant, app-wide, in one file).
- **`lib/global_models/`** — models shared across more than one feature. Feature-local models stay inside that feature's `model/`.
- **`lib/routes/`** — `app_routes.dart` (path constants, plus any path-builder helpers like `Routes.pokemonDetailPath(id)` for routes with params), `routes_constant.dart` (`GoRoute.name` constants), `app_router.dart` (the single `GoRouter` instance, including the auth redirect gate — see below).

### Auth gate

`app_router.dart`'s `redirect` callback checks `AppPreferences.getApiToken` (set by `LoginRepositoryImpl`/`SignupRepositoryImpl` on success) via `_isLoggedIn`: unauthenticated users get bounced to `Routes.login`, authenticated users hitting `login`/`signup` get bounced to `Routes.pokemonList`. Any new top-level route is auth-gated by default through this same check — only `login` and `signup` are exempt (see `_isAuthRoute`). There's no real backend, so "logged in" just means a session marker exists in `GetStorage`.
- **`lib/services/`** — app-wide `GetxService` singletons registered in `main.dart` before `runApp` (currently `AppBootstrapService`, which builds the app's light/dark `ThemeData`).

### Naming convention

snake_case for every file and folder, **singular** subfolder names (`controller/`, `model/`, `repository/` — not the plural forms), PascalCase classes, `k`-prefixed camelCase for global constants. This is an intentional, consistently-enforced choice — keep new code matching it.

### Controller/view wiring (testability seam)

Controllers construct their own repository inside `onInit()`, but the repository field is typed as the abstract interface, and the controller's constructor accepts an *optional* repository override (see `PokemonController`). Views fetch/create the controller with:

```dart
Get.isRegistered<XController>() ? Get.find<XController>() : Get.put(XController())
```

instead of an unconditional `Get.put`. Together these two things are what let a widget test pre-register a controller wired to a fake repository — without them, building the view triggers a real network call inside `onInit()`, which breaks widget tests (a real Dio call leaves a pending timer that fails `flutter test`'s teardown assertion). Any new controller that owns a repository should follow the same pattern; see `test/widget_test.dart` for the working example (fake repository + `Get.put` in `setUp`, `Get.reset()` in `tearDown`).

### Dependency policy

`pubspec.yaml`'s dependencies were deliberately curated: only generic/architectural packages were kept (state/DI/routing/networking/storage, responsive layout, and small generic utilities). Anything domain-specific to the original reference project (rich-text/PDF/report editors, admin form pickers, calendar widgets, file/image pickers) was intentionally left out. Don't add a new dependency without checking whether an existing one already covers the need.

### SDK gotchas hit while building this

- `get` exports its own extensions on core types (e.g. `String.capitalize`, `.obs`). A custom extension with the same member name causes an unresolvable ambiguity if both are imported into the same file — see `toCapitalized()` in `core/extensions/string_extensions.dart` for why it isn't named `capitalize()`.
- Use `DioException`, not the deprecated `DioError`, with `dio ^5.x`.
- Use `Color.withValues(alpha: ...)`, not the deprecated `withOpacity()`.
- `SliverMainAxisGroup` (grouping multiple slivers into one) ships in the Flutter SDK itself — no need for the `sliver_tools` package.
- Avoid `dart:html` even in web-focused code, since this project also targets Android/iOS and there's no conditional-import shim in place for it.
- `Get.put<T>()` on a type that's already registered does **not** replace the existing singleton — the second `put` is effectively a no-op and `Get.find<T>()` keeps returning the first instance. This matters in tests: don't pre-register a default fake in a shared `setUp` and then `Get.put` a different fake inside a specific test expecting it to take over — it won't. Register exactly once per test (see `test/widget_test.dart`), or `Get.delete<T>()` first.
- A `SliverPersistentHeader(pinned: true, ...)` inside a `SliverMainAxisGroup` (as in `custom_sliver_table_widget.dart`) can throw a `SliverGeometry`/`layoutExtent exceeds paintExtent` assertion when the widget is disposed mid route-transition (reproduced navigating from the Pokemon list to its detail screen). `CustomSliverTableWidget.isHeaderSticky` therefore defaults to `false`; only set it `true` on a screen that's never navigated away from while mounted.
