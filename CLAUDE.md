# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Flutter e-commerce app using Clean Architecture, consuming the Route Misr REST API (`https://ecommerce.routemisr.com`). Built as part of Route Academy Cycle 19.

## Common Commands

```bash
# Run the app
flutter run

# Code generation (Retrofit + JSON serialization)
dart run build_runner build --delete-conflicting-outputs

# Watch mode for code generation
dart run build_runner watch --delete-conflicting-outputs

# Analyze code
flutter analyze

# Run tests
flutter test
```

## Architecture

**Clean Architecture** with feature-based organization. Each feature follows the layered structure:

```
lib/features/<feature>/
  api/              # Retrofit service definitions (*.dart + generated *.g.dart)
  data/
    data_source/    # Interface + remote implementation
    models/         # JSON serializable models (*.dart + generated *.g.dart)
    repositories_imp/  # Repository implementation
  domain/
    entities/       # Domain entities / request objects
    repositories/   # Abstract repository contracts
    use_cases/      # Business logic use cases
  presentation/
    manager/        # BLoC (bloc, event, state files using `part` directives)
    pages/screens/  # Screen widgets
    widgets/        # Feature-specific widgets
  di/               # Feature-level dependency injection setup
```

**Features:** auth, main_layout (home/categories/favourite/profile tabs), cart, product_details, products_screen, splash.

## Key Patterns

- **Dependency Injection:** `get_it` with a central `AppDi.init()` in `lib/core/di/app_di.dart`. Each feature has its own `<Feature>Di.setup()` class that registers: API service -> DataSource -> Repository -> UseCase.
- **Networking:** Dio client (`DioApiClient`) wrapped behind `ApiInterface`. Feature API services use **Retrofit** code generation (`@RestApi()` annotations). Generated files are `*.g.dart` via `build_runner`.
- **State Management:** `flutter_bloc` (BLoC pattern). BLoCs use `part` files for events and states. API results use a sealed `ApiResult<T>` class (`SuccessRequest` / `FailureRequest`) pattern-matched in BLoC handlers.
- **JSON Serialization:** `json_serializable` + `json_annotation` with generated `*.g.dart` files.
- **Routing:** Named routes defined in `lib/core/routes_manager/routes.dart`, generated in `RouteGenerator.getRoute()` switch statement. BLoC providers are created at the route level.
- **UI Scaling:** `flutter_screenutil` with design size 430x932.
- **Error Handling:** `ServerFailure` class in `lib/core/failures/`. Failures propagate through `ApiResult.failure()`.

## Core Module (`lib/core/`)

- `network/` - API client, constants, endpoints, interceptors, `ApiResult` sealed class
- `di/` - Root dependency injection
- `routes_manager/` - Route names and generator
- `resources/` - Colors, fonts, styles, assets, dimension values
- `widget/` - Shared widgets (buttons, text fields, product card, validators)
- `handler/` - Auth token persistence (SharedPreferences), BLoC observer
- `service/` - Loading overlay, snackbar utilities

## Naming Conventions

| Element | Convention | Examples |
|---|---|---|
| **Files/Directories** | `snake_case` | `sign_in_screen.dart`, `auth_repositories_imp.dart` |
| **Classes** | `PascalCase` | `AuthBloc`, `SignInUseCase`, `CategoryRepoImp` |
| **Variables/Methods** | `camelCase` | `getRoute`, `signIn`, `configLoading` |
| **Constants** | `camelCase` (static const) | `baseURL`, `signInRoute`, `initialRoute` |
| **BLoC Events** | `PascalCase` ending with `Event` | `SignInEvent`, `SignUpEvent`, `GetCategoriesEvent` |
| **BLoC States** | `PascalCase` ending with state type | `AuthLoading`, `AuthSuccess`, `AuthError`, `AuthInitial` |
| **Repositories** | Abstract: `<Name>Repo` / `<Name>Repositories`, Impl: `<Name>RepoImp` / `<Name>RepositoriesImp` | `CategoryRepo` / `CategoryRepoImp`, `AuthRepositories` / `AuthRepositoriesImp` |
| **Use Cases** | `<Action><Entity>UseCase` | `SignInUseCase`, `GetCategoriesUseCase` |
| **Data Sources** | Interface: `<Name>DataSourceInterface`, Impl: `Remote<Name>DataSource` | `AuthDataSourceInterface`, `RemoteAuthDataSource` |
| **API Services** | `<Name>ApiService` or `<Name>ApiRetrofitService` | `CategoryApiService`, `AuthApiRetrofitService` |
| **DI Classes** | `<Feature>Di` with static `setup()` | `AuthDi`, `CategoryDi` |
| **Widgets** | Descriptive `PascalCase`, files use `snake_case` | `ProductCard` in `product_card.dart`, `FavouriteItem` in `favourite_item.dart` |
| **Resource Managers** | `<Type>Manager` | `ColorManager`, `FontManager`, `AssetsManager` |
| **Routes** | `camelCase` with `Route` suffix | `signInRoute`, `cartRoute`, `mainRoute` |

## Important Notes

- After modifying any Retrofit service or `@JsonSerializable` model, run `build_runner` to regenerate `*.g.dart` files.
- Do not edit `*.g.dart` files manually; they are generated.
- New features should follow the existing DI registration pattern: create a `<Feature>Di` class and call its `setup()` from `AppDi.init()`.
- The API base URL is in `lib/core/network/api_constants.dart`.
- Endpoints are centralized in `lib/core/network/end_points.dart`.
