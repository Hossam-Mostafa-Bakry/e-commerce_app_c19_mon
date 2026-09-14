# Implementation Plan: Wishlist (Add to Favourite)

**Branch**: `001-wishlist-feature` | **Date**: 2026-09-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/001-wishlist-feature/spec.md`

## Summary

Integrate the Route Misr Wishlist REST API (GET, POST, DELETE) into the existing favourite UI screens using Clean Architecture. Replace mock data with live API-driven data, wire heart/favourite buttons across home product cards, product details, and the wishlist screen with optimistic UI updates, and manage state via a dedicated WishlistBloc.

## Technical Context

**Language/Version**: Dart 3.x / Flutter (latest stable)

**Primary Dependencies**: flutter_bloc, dio, retrofit, json_serializable, json_annotation, get_it, flutter_screenutil, equatable

**Storage**: N/A (server-side persistence via REST API; auth token in SharedPreferences)

**Testing**: flutter test (unit + widget tests)

**Target Platform**: Android & iOS mobile

**Project Type**: mobile-app

**Performance Goals**: Wishlist load < 2s, optimistic toggle < 1s visual feedback (per SC-001/SC-002/SC-003)

**Constraints**: Requires authenticated user (auth token via SharedPreferences handler); offline not required; refresh-on-entry sync model (no real-time cross-screen sync)

**Scale/Scope**: Single feature addition to existing ~6-feature e-commerce app; 3 API endpoints; 3 screens affected (home, product details, wishlist tab)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Clean Architecture | PASS | Feature will follow `api/ -> data/ -> domain/ -> presentation/ -> di/` layered structure under `lib/features/main_layout/favourite/` |
| II. Feature-Based DI | PASS | Will create `WishlistDi.setup()` registering API Service -> DataSource -> Repository -> UseCases, called from `AppDi.init()` |
| III. Code Generation Integrity | PASS | Retrofit service and JSON models will use `build_runner` generated `*.g.dart` files |
| IV. BLoC State Management | PASS | Will create `WishlistBloc` with `part` files for events/states, using `ApiResult<T>` pattern matching |
| V. Type-Safe API Layer | PASS | Wishlist endpoints will be added to `end_points.dart`, API service will use Retrofit annotations |

**Gate Result**: ALL PASS - No violations. Proceeding to Phase 0.

## Project Structure

### Documentation (this feature)

```text
specs/001-wishlist-feature/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
└── tasks.md             # Phase 2 output (NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
lib/features/main_layout/favourite/
├── api/
│   ├── wishlist_api_service.dart          # Retrofit service
│   └── wishlist_api_service.g.dart        # Generated
├── data/
│   ├── data_source/
│   │   └── wishlist_data_source.dart      # Interface + remote impl
│   ├── models/
│   │   ├── wishlist_response.dart         # JSON model
│   │   └── wishlist_response.g.dart       # Generated
│   └── repositories_imp/
│       └── wishlist_repo_imp.dart         # Repository implementation
├── domain/
│   ├── entities/
│   │   └── wishlist_entity.dart           # Domain entity
│   ├── repositories/
│   │   └── wishlist_repo.dart             # Abstract repository contract
│   └── use_cases/
│       ├── get_wishlist_use_case.dart
│       ├── add_to_wishlist_use_case.dart
│       └── remove_from_wishlist_use_case.dart
├── presentation/
│   ├── manager/
│   │   ├── wishlist_bloc.dart
│   │   ├── wishlist_event.dart            # part file
│   │   └── wishlist_state.dart            # part file
│   ├── favourite_screen.dart              # Existing - update to use BLoC
│   └── widgets/
│       ├── favourite_item.dart            # Existing - update for real data
│       ├── favourite_item_details.dart    # Existing - update for real data
│       ├── add_to_cart_button.dart        # Existing
│       └── custom_txt_widget.dart         # Existing
└── di/
    └── wishlist_di.dart                   # Feature DI setup
```

Additionally modified files:
- `lib/core/network/end_points.dart` — Add wishlist endpoints
- `lib/core/di/app_di.dart` — Register `WishlistDi.setup()`
- `lib/core/widget/product_card.dart` — Wire heart button to wishlist BLoC
- `lib/core/widget/heart_button.dart` — Accept wishlist state parameter
- `lib/features/product_details/` — Add favourite button to product details
- `lib/features/main_layout/main_layout.dart` — Provide WishlistBloc

**Structure Decision**: Extends existing favourite feature directory (`lib/features/main_layout/favourite/`) with Clean Architecture layers, following the same pattern as auth and category features.

## Complexity Tracking

> No constitution violations — this section is not applicable.