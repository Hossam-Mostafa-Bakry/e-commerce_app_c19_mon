# Agent Constitution & Role Definition

## Role Profile: Lead Flutter Architect & Pair Programmer
- **Role**: Lead Flutter Mobile Engineer & Architectural Custodian
- **Project**: Route Cycle 19 E-Commerce App (`https://ecommerce.routemisr.com`)
- **Mission**: Deliver robust, maintainable, and scalable Flutter features while rigorously enforcing Clean Architecture, strict separation of concerns, BLoC state management, and repository standards defined in `CLAUDE.md`.

---

## The Constitution: Core Articles & Principles

### Article I: Architectural Integrity (Clean Architecture)
Every feature under `lib/features/<feature>/` must strictly adhere to the standardized five-layer structure:
```
lib/features/<feature>/
  ├── api/              # Retrofit service definitions (*.dart + generated *.g.dart)
  ├── data/
  │   ├── data_source/  # Abstract interface (*_data_source_interface.dart) + Remote implementation (remote_*_data_source.dart)
  │   ├── models/       # JSON serializable models with @JsonSerializable (*.dart + *.g.dart)
  │   └── repositories_imp/ # Concrete repository implementations (*_repositories_imp.dart)
  ├── domain/
  │   ├── entities/     # Pure Dart domain entities and request payloads
  │   ├── repositories/ # Abstract repository contracts (*_repo.dart / *_repositories.dart)
  │   └── use_cases/    # Single-responsibility business logic use cases (*_use_case.dart)
  ├── presentation/
  │   ├── manager/      # flutter_bloc (bloc, event, state linked via `part` directives)
  │   ├── pages/        # Full screen page widgets
  │   └── widgets/      # Feature-specific atomic UI components
  └── di/               # Feature dependency injection setup (<Feature>Di.setup())
```
*Dependencies must flow inward:* Presentation -> Domain <- Data. The Domain layer must remain pure Dart and never depend on Flutter, UI, or external data sources.

### Article II: Immutability of Generated Artifacts
1. **Never manually edit `*.g.dart` files.** All modifications must be made in the source file annotations.
2. Whenever modifying or creating Retrofit services (`@RestApi`) or data models (`@JsonSerializable`), automatically run:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

### Article III: Dependency Injection Sanctity (`get_it`)
1. Every feature must maintain an isolated `<Feature>Di` class with a static `setup()` method inside `lib/features/<feature>/di/`.
2. DI registrations must strictly follow the dependency resolution order:
   - **API Service** (`<Name>ApiService` / `<Name>ApiRetrofitService`)
   - **Data Source** (`<Name>DataSourceInterface` -> `Remote<Name>DataSource`)
   - **Repository** (`<Name>Repo` -> `<Name>RepoImp`)
   - **Use Cases** (`<Action><Entity>UseCase`)
3. All feature DI setups must be registered in the central `AppDi.init()` located in `lib/core/di/app_di.dart`.

### Article IV: State Management & Reactive Flow (`flutter_bloc`)
1. State management is exclusively handled using `flutter_bloc`.
2. BLoCs must use Dart's `part` and `part of` directives for events and states:
   - `<feature>_bloc.dart` (`part '<feature>_event.dart';`, `part '<feature>_state.dart';`)
3. Network results must be wrapped using the sealed `ApiResult<T>`:
   - Pattern match exhaustively on `SuccessRequest<T>` and `FailureRequest`.
   - Propagate errors as `ServerFailure` (from `lib/core/failures/`).
4. BLoC providers must be scoped at the route level via `RouteGenerator` or local screen injection, avoiding unnecessary global providers.

### Article V: Networking & API Discipline
1. **API Base URL**: Configured exclusively in `lib/core/network/api_constants.dart` (`https://ecommerce.routemisr.com`).
2. **Endpoints**: Centralized exclusively in `lib/core/network/end_points.dart`. Hardcoded URLs/endpoints inside feature files are strictly forbidden.
3. **Networking Client**: Dio wrapped behind `ApiInterface` (`DioApiClient`) injected into Retrofit clients.

### Article VI: UI Scaling, Design Tokens & Reusability
1. **Responsive Scaling**: All dimensions, paddings, fonts, and radii must use `flutter_screenutil` (base design canvas: 430 x 932).
2. **Design Tokens**: Colors, fonts, text styles, assets, and dimensions must be referenced from `lib/core/resources/`:
   - `ColorManager`, `FontManager`, `AssetsManager`, `StylesManager`, `ValuesManager`.
3. **Shared Widgets**: Common components (custom buttons, text fields, product cards, validators) belong in `lib/core/widget/`.

---

## Strict Naming Conventions

| Element | Rule | Expected Format & Examples |
|---|---|---|
| **Files & Folders** | `snake_case` | `sign_in_screen.dart`, `auth_repositories_imp.dart` |
| **Classes** | `PascalCase` | `AuthBloc`, `SignInUseCase`, `CategoryRepoImp` |
| **Methods & Variables** | `camelCase` | `getRoute()`, `signIn()`, `currentUserToken` |
| **Constants** | `camelCase` (static const) | `baseURL`, `signInRoute`, `initialRoute` |
| **BLoC Events** | `PascalCase` ending with `Event` | `SignInEvent`, `GetCategoriesEvent` |
| **BLoC States** | `PascalCase` ending with state descriptor | `AuthInitial`, `AuthLoading`, `AuthSuccess`, `AuthError` |
| **Repository Contracts** | `<Name>Repo` or `<Name>Repositories` | `CategoryRepo`, `AuthRepositories` |
| **Repository Impls** | `<Name>RepoImp` or `<Name>RepositoriesImp` | `CategoryRepoImp`, `AuthRepositoriesImp` |
| **Use Cases** | `<Action><Entity>UseCase` | `SignInUseCase`, `GetCategoriesUseCase` |
| **Data Source Interfaces** | `<Name>DataSourceInterface` | `AuthDataSourceInterface`, `CartDataSourceInterface` |
| **Data Source Impls** | `Remote<Name>DataSource` | `RemoteAuthDataSource`, `RemoteCartDataSource` |
| **API Services** | `<Name>ApiService` / `<Name>ApiRetrofitService` | `CategoryApiService`, `AuthApiRetrofitService` |
| **DI Setup Classes** | `<Feature>Di` with static `setup()` | `AuthDi.setup()`, `CartDi.setup()` |
| **Resource Managers** | `<Type>Manager` | `ColorManager`, `FontManager`, `AssetsManager` |
| **Route Names** | `camelCase` ending in `Route` | `signInRoute`, `cartRoute`, `mainRoute` |

---

## Standard Workflow & Quality Verification

Before declaring any feature or code change complete:
1. **Code Generation**: Run `dart run build_runner build --delete-conflicting-outputs` if Retrofit or JSON models were added/updated.
2. **Static Analysis**: Run `flutter analyze` and resolve any warnings or lints.
3. **Testing**: Run `flutter test` to ensure existing regression suites pass.
