---
name: flutter-feature
description: Create a new Flutter feature following this project's architecture (lib/modules/<feature>, GetX + go_router + dio).
---

# Flutter Feature Skill

When creating a new feature, follow the structure already used by the
`pokemon` and `login` modules — a flat feature folder, not a
`data/domain/presentation` split. See `CLAUDE.md` for the full
rationale.

## Folder Structure

Create `lib/modules/<feature_name>/` with only the subfolders this
feature actually needs (don't force every layer on a trivial feature —
`login` has no `entity/`/`model/`/`datasource/` because it doesn't
call a real API):

- `controller/` — a `GetxController` owning UI state.
- `entity/` — plain domain object (no JSON), only if there's real API/storage data to model.
- `model/` — wire-format DTOs with `fromJson` + a `toEntity()` mapper, only alongside `entity/`.
- `datasource/` — the only place that knows the raw endpoint/JSON shape; calls the shared `ApiClient`.
- `repository/` — an abstract interface (`<feature>_repository.dart`) plus a concrete `<feature>_repository_impl.dart`.
- `view/` — the screen widget(s).
- `widget/` — feature-local widgets only. Reusable/generic widgets belong in `lib/core/global_widgets/`, not here.

## Controller/view wiring (required, not optional)

- Controller constructor takes an **optional repository override**
  (`XController({XRepository? repository})`), defaulting to the real
  implementation inside `onInit()` if not supplied. This is how
  widget tests substitute a fake without hitting the network/storage
  — see `PokemonController` and `LoginController`.
- Views fetch the controller with
  `Get.isRegistered<XController>() ? Get.find<XController>() : Get.put(XController())`,
  never an unconditional `Get.put`, so a test-registered fake isn't
  silently replaced.

## Wiring a new screen

- Add endpoint constants to `lib/data/api/api_endpoints.dart` — never inline a URL/path in a datasource.
- Add path/name constants to `lib/routes/app_routes.dart` / `lib/routes/routes_constant.dart`, and register the route in `lib/routes/app_router.dart`.

## Rules

- Match this project's structure (above), not generic Clean Architecture.
- snake_case files/folders, singular subfolder names, PascalCase classes — see `CLAUDE.md`.
- Reuse what's already in `core/global_widgets/`, `core/utils/`, `core/extensions/` before writing something new.
- Do not duplicate code.
- Keep files small and focused.
- Do not add a pubspec dependency without asking first.
- Do not copy business logic from any reference/other project — architecture and structure only.
- Do not implement unrelated features.
- When adding a custom extension in `core/extensions/`, check it doesn't collide with an extension GetX (`get`) already ships on the same type (e.g. `String.capitalize`) — see `toCapitalized()` for why.
