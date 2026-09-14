# Tasks: Wishlist (Add to Favourite)

**Input**: Design documents from `/specs/001-wishlist-feature/`

**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/wishlist-api.md, quickstart.md

**Tests**: Not requested in spec — test tasks omitted.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Add endpoint constants and configure auth token injection in Dio interceptor

- [x] T001 Add wishlist endpoint constant `wishlist = "/api/v1/wishlist"` to `lib/core/network/end_points.dart`
- [x] T002 [P] Modify Dio interceptor in `lib/core/network/dio_api_client.dart` to inject auth token from `AuthSharedPrefHandlerImp.getToken()` as `token` header on every request (per research decision #7)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Build the complete Clean Architecture data pipeline — models, API service, data source, repository, use cases, BLoC, and DI — that ALL user stories depend on

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

### Response & Domain Models

- [x] T003 [P] Create `CategoryInfoResponse` model with `@JsonSerializable(createToJson: false)` and fields: `id` (`@JsonKey(name: '_id')`, `String?`), `name` (`String?`), `slug` (`String?`), `image` (`String?`) in `lib/features/main_layout/favourite/data/models/category_info_response.dart`
- [x] T004 [P] Create `SubcategoryInfoResponse` model with `@JsonSerializable(createToJson: false)` and fields: `id` (`@JsonKey(name: '_id')`, `String?`), `name` (`String?`), `slug` (`String?`), `category` (`String?`) in `lib/features/main_layout/favourite/data/models/subcategory_info_response.dart`
- [x] T005 [P] Create `BrandInfoResponse` model with `@JsonSerializable(createToJson: false)` and fields: `id` (`@JsonKey(name: '_id')`, `String?`), `name` (`String?`), `slug` (`String?`), `image` (`String?`) in `lib/features/main_layout/favourite/data/models/brand_info_response.dart`
- [x] T006 [P] Create `WishlistProduct` domain entity with non-nullable fields: `id` (`String`), `title` (`String`), `slug` (`String`), `description` (`String`), `price` (`num`), `imageCover` (`String`), `images` (`List<String>`), `quantity` (`int`), `sold` (`int`), `ratingsAverage` (`num`), `ratingsQuantity` (`int`), `category` (nested), `subcategory` (nested list), `brand` (nested) in `lib/features/main_layout/favourite/domain/entities/wishlist_entity.dart`
- [x] T007 Create `WishlistProductResponse` model with `@JsonSerializable(createToJson: false)`, all fields nullable, `@JsonKey(name: '_id')` for `id`, nested `CategoryInfoResponse`, `List<SubcategoryInfoResponse>`, `BrandInfoResponse`, and a `toEntity()` method converting to `WishlistProduct` (defaulting nulls to empty string/0) in `lib/features/main_layout/favourite/data/models/wishlist_product_response.dart` (depends on T003, T004, T005, T006)
- [x] T008 [P] Create `WishlistResponse` model with `@JsonSerializable(createToJson: false)` and fields: `status` (`String?`), `count` (`int?`), `data` (`List<WishlistProductResponse>?`) in `lib/features/main_layout/favourite/data/models/wishlist_response.dart`
- [x] T009 [P] Create `WishlistActionResponse` model with `@JsonSerializable(createToJson: false)` and fields: `status` (`String?`), `message` (`String?`), `data` (`List<String>?`) in `lib/features/main_layout/favourite/data/models/wishlist_action_response.dart`
- [x] T010 Run `dart run build_runner build --delete-conflicting-outputs` to generate all `*.g.dart` files for models (depends on T003–T009)

### API Service (Retrofit)

- [x] T011 Create `WishlistApiService` with `@RestApi()` annotation: `getWishlist()` → `GET EndPoints.wishlist` returning `Future<WishlistResponse>`, `addToWishlist(@Body() Map<String, dynamic> body)` → `POST EndPoints.wishlist` returning `Future<WishlistActionResponse>`, `removeFromWishlist(@Path("productId") String productId)` → `DELETE "${EndPoints.wishlist}/{productId}"` returning `Future<WishlistActionResponse>` in `lib/features/main_layout/favourite/api/wishlist_api_service.dart` (depends on T008, T009, T010)
- [x] T012 Run `dart run build_runner build --delete-conflicting-outputs` to generate `wishlist_api_service.g.dart` (depends on T011)

### Data Source

- [x] T013 Create `WishlistDataSourceInterface` (abstract) with methods `getWishlist()`, `addToWishlist(String productId)`, `removeFromWishlist(String productId)` and `RemoteWishlistDataSource` implementation delegating to `WishlistApiService` in `lib/features/main_layout/favourite/data/data_source/wishlist_data_source.dart` (depends on T012)

### Repository

- [x] T014 [P] Create abstract `WishlistRepo` with methods `getWishlist()` → `Future<ApiResult<WishlistResponse>>`, `addToWishlist(String productId)` → `Future<ApiResult<WishlistActionResponse>>`, `removeFromWishlist(String productId)` → `Future<ApiResult<WishlistActionResponse>>` in `lib/features/main_layout/favourite/domain/repositories/wishlist_repo.dart`
- [x] T015 Create `WishlistRepoImp` implementing `WishlistRepo`, wrapping `WishlistDataSourceInterface` calls in try-catch returning `ApiResult.success` / `ApiResult.failure(ServerFailure)` in `lib/features/main_layout/favourite/data/repositories_imp/wishlist_repo_imp.dart` (depends on T013, T014)

### Use Cases

- [x] T016 [P] Create `GetWishlistUseCase` calling `WishlistRepo.getWishlist()` in `lib/features/main_layout/favourite/domain/use_cases/get_wishlist_use_case.dart` (depends on T014)
- [x] T017 [P] Create `AddToWishlistUseCase` calling `WishlistRepo.addToWishlist(productId)` in `lib/features/main_layout/favourite/domain/use_cases/add_to_wishlist_use_case.dart` (depends on T014)
- [x] T018 [P] Create `RemoveFromWishlistUseCase` calling `WishlistRepo.removeFromWishlist(productId)` in `lib/features/main_layout/favourite/domain/use_cases/remove_from_wishlist_use_case.dart` (depends on T014)

### BLoC

- [x] T019 Create `WishlistBloc` with events (`GetWishlistEvent`, `AddToWishlistEvent(productId)`, `RemoveFromWishlistEvent(productId)`) and states (`WishlistInitial`, `WishlistLoading`, `WishlistLoaded(products, productIds)`, `WishlistError(message)`) using `part` directives for event/state files. Implement handlers: `GetWishlistEvent` fetches via use case and pattern-matches `ApiResult`; `AddToWishlistEvent` optimistically adds productId to `productIds` set, calls API, reverts on failure; `RemoveFromWishlistEvent` optimistically removes productId, calls API, reverts on failure. Files: `lib/features/main_layout/favourite/presentation/manager/wishlist_bloc.dart`, `wishlist_event.dart` (part), `wishlist_state.dart` (part) (depends on T016, T017, T018)

### Dependency Injection

- [x] T020 Create `WishlistDi` with static `setup()` registering: `WishlistApiService` (factory with Dio from GetIt) → `RemoteWishlistDataSource` → `WishlistRepoImp` → `GetWishlistUseCase`, `AddToWishlistUseCase`, `RemoveFromWishlistUseCase` in `lib/features/main_layout/favourite/di/wishlist_di.dart` (depends on T011–T018)
- [x] T021 Register `WishlistDi.setup()` call in `AppDi.init()` in `lib/core/di/app_di.dart` (depends on T020)

### BLoC Provider

- [x] T022 Wrap `MainLayout` with `BlocProvider<WishlistBloc>` (or add to existing `MultiBlocProvider`) so all tabs share the same WishlistBloc instance in `lib/features/main_layout/main_layout.dart` (depends on T019, T021)

**Checkpoint**: Full data pipeline from API → BLoC is wired. User story UI work can begin.

---

## Phase 3: User Story 1 — View My Wishlist (Priority: P1) 🎯 MVP

**Goal**: Replace mock wishlist data with live API data; display products with title, price, image; show loading, empty, and error states.

**Independent Test**: Log in, navigate to WishList tab, verify products from API appear with correct title, price, image. Verify empty state when no products. Verify loading indicator. Verify error message on network failure with retry.

### Implementation for User Story 1

- [x] T023 [US1] Update `favourite_screen.dart` to dispatch `GetWishlistEvent` on init (or on tab entry) and use `BlocBuilder<WishlistBloc, WishlistState>` to render: `WishlistLoading` → loading indicator, `WishlistLoaded` → product list, `WishlistError` → error message with retry button, `WishlistLoaded` with empty list → empty-state message (FR-009) in `lib/features/main_layout/favourite/presentation/favourite_screen.dart`
- [x] T024 [US1] Update `favourite_item.dart` to accept `WishlistProduct` entity instead of mock data and display `title`, `price`, `imageCover` from the entity in `lib/features/main_layout/favourite/presentation/widgets/favourite_item.dart`
- [x] T025 [US1] Update `favourite_item_details.dart` to display real product data (title, price, brand, rating) from `WishlistProduct` entity in `lib/features/main_layout/favourite/presentation/widgets/favourite_item_details.dart`
- [x] T026 [US1] Remove mock data references (`AppConstants.favoriteProducts` or similar hardcoded product lists) from favourite screen and replace with BLoC-driven data in `lib/features/main_layout/favourite/presentation/favourite_screen.dart`

**Checkpoint**: WishList tab shows real API data with loading, empty, and error states. MVP is functional.

---

## Phase 4: User Story 2 — Add Product to Wishlist (Priority: P1)

**Goal**: Wire heart/favourite button on product cards (home) and product details screen to add products to wishlist with optimistic UI.

**Independent Test**: Tap heart on a product card on Home tab — heart fills instantly. Navigate to WishList tab — product appears. Test on product details screen similarly.

### Implementation for User Story 2

- [x] T027 [US2] Update product card heart button in `lib/core/widget/product_card.dart` to read wishlist state from `WishlistBloc` (check if product ID is in `productIds` set) and dispatch `AddToWishlistEvent(productId)` on tap when product is NOT in wishlist. Heart icon should reflect wishlisted state (filled vs unfilled).
- [x] T028 [US2] Add favourite/heart button to product details screen that reads wishlist state from `WishlistBloc` and dispatches `AddToWishlistEvent(productId)` on tap when not wishlisted in `lib/features/product_details/` (exact file per existing structure)
- [x] T029 [US2] Ensure `WishlistBloc` is accessible from product details screen — either pass via `BlocProvider.value` from navigation or provide a new instance at route level in `lib/core/routes_manager/routes.dart` (if product details is pushed outside MainLayout widget tree)
- [x] T030 [US2] Show error snackbar when add-to-wishlist API call fails (optimistic revert already handled in BLoC T019) — listen to BLoC state for failure notification in product card and product details contexts

**Checkpoint**: Users can add products from Home tab product cards and product details screen. Heart reflects wishlisted state.

---

## Phase 5: User Story 3 — Remove Product from Wishlist (Priority: P2)

**Goal**: Wire heart/remove button to remove products from wishlist with optimistic UI, across all three screens.

**Independent Test**: On WishList tab, tap remove on a product — it disappears. On Home tab, tap filled heart — it unfills. On product details, tap filled heart — it unfills. Verify server state after refresh.

### Implementation for User Story 3

- [x] T031 [US3] Wire remove/heart button on `favourite_item.dart` to dispatch `RemoveFromWishlistEvent(productId)` on tap — product should disappear from list optimistically in `lib/features/main_layout/favourite/presentation/widgets/favourite_item.dart`
- [x] T032 [US3] Update product card heart button in `lib/core/widget/product_card.dart` to dispatch `RemoveFromWishlistEvent(productId)` when product IS in wishlist (toggle behavior: add if not wishlisted, remove if wishlisted)
- [x] T033 [US3] Update product details heart button to dispatch `RemoveFromWishlistEvent(productId)` when product IS in wishlist (toggle behavior) in `lib/features/product_details/`
- [x] T034 [US3] Show error snackbar when remove-from-wishlist API call fails (optimistic revert already handled in BLoC) — same pattern as T030

**Checkpoint**: Full add/remove toggle works across all three screens with optimistic UI and error handling.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Edge cases, debounce, cross-screen refresh, and final validation

- [x] T035 Implement rapid-tap debounce in `WishlistBloc` — ignore add/remove events for a product ID while a request for that same product is already in-flight (per edge case requirement) in `lib/features/main_layout/favourite/presentation/manager/wishlist_bloc.dart`
- [x] T036 [P] Implement refresh-on-entry for wishlist state: dispatch `GetWishlistEvent` when WishList tab is entered and when Home tab is entered (so heart states are current per FR-011) in `lib/features/main_layout/favourite/presentation/favourite_screen.dart` and `lib/features/main_layout/main_layout.dart`
- [x] T037 [P] Handle 401 responses gracefully — if wishlist API returns 401 (expired/invalid token), show appropriate error and optionally redirect to login (per edge case requirement) in `lib/features/main_layout/favourite/data/repositories_imp/wishlist_repo_imp.dart`
- [x] T038 Run `dart run build_runner build --delete-conflicting-outputs` to ensure all generated files are up-to-date
- [x] T039 Run `flutter analyze` and fix any issues to ensure zero analysis errors
- [x] T040 Run quickstart.md validation scenarios (Scenarios 1–8) manually to verify feature completeness

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately
- **Foundational (Phase 2)**: Depends on Phase 1 (endpoint constant needed by API service) — BLOCKS all user stories
- **User Story 1 (Phase 3)**: Depends on Phase 2 completion
- **User Story 2 (Phase 4)**: Depends on Phase 2 completion — can run in parallel with US1
- **User Story 3 (Phase 5)**: Depends on Phase 2 completion — can run in parallel with US1/US2 but logically follows US2 (toggle behavior extends add)
- **Polish (Phase 6)**: Depends on all user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Independent after Phase 2 — no dependencies on other stories
- **User Story 2 (P1)**: Independent after Phase 2 — no dependencies on other stories (but shares heart button code with US3)
- **User Story 3 (P2)**: Logically extends US2's heart button to support toggle — recommended to implement after US2 to avoid rework on the same widget files

### Within Each User Story

- Models and API layer are pre-built in Phase 2
- UI wiring is the primary work in each story phase
- Screen updates before cross-screen integration

### Parallel Opportunities

- T001, T002 can run in parallel (different files)
- T003, T004, T005, T006 can run in parallel (independent model files)
- T008, T009 can run in parallel (independent response models)
- T014, T016, T017, T018 can run in parallel (abstract repo + use cases depend only on repo interface)
- US1 and US2 can be worked on in parallel after Phase 2 (different screen files primarily)
- T036, T037 can run in parallel (different files)

---

## Parallel Example: Phase 2 Foundation Models

```
# Launch all independent nested models together:
Task T003: "Create CategoryInfoResponse model"
Task T004: "Create SubcategoryInfoResponse model"
Task T005: "Create BrandInfoResponse model"
Task T006: "Create WishlistProduct domain entity"

# After above complete, launch response wrappers:
Task T008: "Create WishlistResponse model"
Task T009: "Create WishlistActionResponse model"
```

## Parallel Example: User Story 2

```
# After Phase 2, launch UI wiring in parallel (different files):
Task T027: "Wire heart button on product_card.dart"
Task T028: "Add heart button to product details screen"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup (T001–T002)
2. Complete Phase 2: Foundational (T003–T022)
3. Complete Phase 3: User Story 1 (T023–T026)
4. **STOP and VALIDATE**: Navigate to WishList tab, verify real data loads
5. Deploy/demo if ready — wishlist viewing is functional

### Incremental Delivery

1. Setup + Foundational → Pipeline ready
2. Add User Story 1 → Viewing works → **MVP**
3. Add User Story 2 → Adding works from Home + Product Details
4. Add User Story 3 → Removing works, full toggle across all screens
5. Polish → Debounce, refresh-on-entry, 401 handling
6. Each story adds value without breaking previous stories

### Single Developer Strategy (Recommended)

1. Phase 1 → Phase 2 → Phase 3 (MVP) → Phase 4 → Phase 5 → Phase 6
2. Sequential execution in priority order (P1 first)
3. Validate at each checkpoint before proceeding

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Run `build_runner` after any model/API service changes (T010, T012, T038)
- The existing `favourite_screen.dart` and widget files will be modified, not replaced
