# AGENTS.md

> Full architecture & naming reference: `CLAUDE.md` (injected alongside this file in some sessions). This file holds repo-specific gotchas only.

## Commands

```bash
dart run build_runner build --delete-conflicting-outputs   # after any @RestApi or @JsonSerializable change
flutter analyze        # static analysis (flutter_lints) — only quality gate; test suite is empty
flutter test           # currently empty dir; safe to skip
```

Run `flutter analyze` after every change. `build_runner` only when you touched Retrofit annotations or `@JsonSerializable` models.

## Auth Header (Critical Gotcha)

The Dio interceptor sends auth as `options.headers['token']` — **not** `Authorization: Bearer`. If you add an authenticated endpoint, do not set a Bearer header. The `token` header is added automatically by `lib/core/network/dio_api_client.dart`.

Token is persisted via SharedPreferences (`AuthSharedPrefHandlerImp`), accessed through `getIt<AuthSharedPrefHandlerImp>()`.

## Feature Directory Structure

Every new feature under `lib/features/<name>/` must follow:

```
api/          → Retrofit service (*.dart + *.g.dart)
data/
  data_source/    → Interface + RemoteXxxDataSource impl
  models/         → @JsonSerializable models + *.g.dart
  repositories_imp/  → XxxRepoImp (concrete repo)
domain/
  entities/       → Pure Dart entities (no Flutter imports)
  repositories/   → Abstract contracts (XxxRepo)
  use_cases/      → One class per action
presentation/
  manager/        → BLoC (xxx_bloc.dart + part 'xxx_event.dart'; part 'xxx_state.dart';)
  pages/ or screens/  → Full-screen widgets
  widgets/        → Feature-local sub-widgets
di/             → XxxDi with static setup() registered in AppDi.init()
```

## DI Wiring (Often Missed)

1. Create `lib/features/<name>/di/<name>_di.dart` with a `<Name>Di.setup()` method.
2. **Register it in** `lib/core/di/app_di.dart` inside `AppDi.init()` — forget this and nothing resolves.
3. Order inside `setup()`: API Service → DataSource → Repository → UseCase.

## Endpoints

All endpoints live in `lib/core/network/end_points.dart`. Feature Retrofit services reference them as `@GET(EndPoints.xxx)` / `@POST(EndPoints.xxx)` — never hardcode URL strings in feature files. Dynamic path segments use Dart string interpolation with the constant:

```dart
@DELETE("${EndPoints.wishlist}/{productId}")
Future<WishlistActionResponse> removeFromWishlist(@Path("productId") String productId);
```

## Networking Flow

- Client: `DioApiClient` (implements `ApiInterface`) — injected into all Retrofit services via DI.
- Sealed result type: `ApiResult<T>` with two subtypes: `SuccessRequest<T>` and `FailureRequest`.
- Every BLoC handler must exhaustively pattern-match both. Failures carry a `ServerFailure` from `lib/core/failures/`.

## Routing & BLoC Providers

- Named routes defined in `lib/core/routes_manager/routes.dart`, wired in `RouteGenerator.getRoute()`.
- BLoC providers are created at the **route level** inside `RouteGenerator` — not globally.

## UI Scaling

`flutter_screenutil` — design canvas is **430 × 932**. All dimensions (`w`, `h`, `r`, `sp`) must use `.w`, `.h`, `.r`, `.sp` extensions. Colors/fonts/text styles reference `lib/core/resources/` managers.

## Spec-Driven Feature Workflow

New features follow a spec-driven process using `speckit-*` skills (`.claude/skills/speckit-*`):

1. `spec.md` — requirements in `specs/NNN-feature-name/`
2. `plan.md` — implementation plan
3. `tasks.md` — ordered, dependency-aware tasks
4. `research.md` / `data-model.md` / `contracts/` — supporting artifacts

Before implementing a new feature, check if `specs/` already has a planned spec for it.

## Naming Notes

- Repo contracts: `<Name>Repo` or `<Name>Repositories` — pick one and stay consistent.
- Repo impls: `<Name>RepoImp` or `<Name>RepositoriesImp`.
- BLoC states: PascalCase ending in state descriptor (e.g. `AuthLoading`, `AuthSuccess`, `AuthError`).
- Events: PascalCase ending in `Event`.
- Route constants: camelCase ending in `Route`.

## Branch

Active development branch: `vibe-coding`. Feature work branches off this.
