<!--
Sync Impact Report
===================
Version change: (none) → 1.0.0
Modified principles: N/A (initial ratification)
Added sections:
  - Core Principles (5 principles)
  - Technology Stack
  - Development Workflow
  - Governance
Removed sections: None
Follow-up TODOs: None
-->

# E-Commerce App C19 Constitution

## Core Principles

### I. Clean Architecture (NON-NEGOTIABLE)

Every feature MUST follow the layered Clean Architecture structure:
`api/ → data/ → domain/ → presentation/ → di/`. Dependencies flow
inward — presentation depends on domain, domain depends on nothing.
Data layer implements domain contracts. No layer may skip or bypass
another (e.g., presentation MUST NOT import data layer directly).

**Rationale:** Enforces separation of concerns, makes features
independently testable, and keeps business logic decoupled from
framework and network details.

### II. Feature-Based Dependency Injection

Each feature MUST have its own `<Feature>Di` class with a static
`setup()` method that registers: API Service → DataSource →
Repository → UseCase. All feature DI classes MUST be called from
`AppDi.init()`. Dependencies MUST be resolved through `get_it`,
never constructed manually in presentation or domain layers.

**Rationale:** Centralised, predictable wiring prevents hidden
coupling and makes it trivial to swap implementations for testing.

### III. Code Generation Integrity

All Retrofit services and `@JsonSerializable` models MUST use
`build_runner`-generated `*.g.dart` files. Generated files MUST
NOT be edited manually. After any change to annotated source files,
`build_runner` MUST be re-run before committing. Generated files
MUST be committed to the repository.

**Rationale:** Hand-editing generated code causes silent drift and
breakage on the next regeneration cycle.

### IV. BLoC State Management

State management MUST use `flutter_bloc`. Each BLoC MUST use `part`
files for events and states. API results MUST be handled through the
`ApiResult<T>` sealed class (`SuccessRequest` / `FailureRequest`)
and pattern-matched in BLoC handlers. BLoC providers MUST be created
at the route level via `RouteGenerator`.

**Rationale:** Consistent state management patterns reduce cognitive
load and ensure predictable, testable UI behaviour across all features.

### V. Type-Safe API Layer

All network calls MUST go through Retrofit-annotated API service
classes behind the `ApiInterface` / `DioApiClient` abstraction.
Endpoints MUST be defined in `end_points.dart`. The base URL MUST
be defined in `api_constants.dart`. Raw Dio calls outside the
Retrofit service layer are prohibited.

**Rationale:** A single, typed network boundary prevents endpoint
sprawl, ensures consistent error handling, and makes API changes
auditable in one place.

## Technology Stack

The following stack is authoritative. Additions or replacements
MUST be justified and documented before adoption.

- **Framework:** Flutter (Dart)
- **State Management:** `flutter_bloc`
- **Networking:** Dio + Retrofit (code-generated)
- **Serialization:** `json_serializable` + `json_annotation`
- **DI:** `get_it`
- **UI Scaling:** `flutter_screenutil` (design size 430x932)
- **API:** Route Misr REST API (`https://ecommerce.routemisr.com`)

## Development Workflow

- New features MUST follow the existing directory and naming
  conventions documented in CLAUDE.md.
- Named routes MUST be registered in `RouteGenerator.getRoute()`
  with BLoC providers created at the route level.
- Error handling MUST use `ServerFailure` and propagate through
  `ApiResult.failure()`.
- Auth tokens MUST be persisted via the `SharedPreferences` handler
  in `lib/core/handler/`.
- Code MUST pass `flutter analyze` with zero issues before merging.

## Governance

This constitution is the highest-authority document for architectural
and process decisions in this project. All code contributions MUST
comply with the principles above.

- **Amendments** require: (1) a written proposal describing the
  change and its rationale, (2) an update to this file with version
  bump, and (3) a migration plan if existing code is affected.
- **Version policy:** MAJOR for principle removal/redefinition, MINOR
  for new principles or material expansions, PATCH for clarifications.
- **Compliance review:** Every PR SHOULD be checked against these
  principles. Violations MUST be resolved before merge.
- Refer to `CLAUDE.md` for runtime development guidance and commands.

**Version**: 1.0.0 | **Ratified**: 2026-09-10 | **Last Amended**: 2026-09-10
