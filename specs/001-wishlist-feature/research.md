# Research: Wishlist Feature

**Date**: 2026-09-14 | **Feature**: 001-wishlist-feature

## Research Tasks & Findings

### 1. Wishlist API Endpoint Discovery

**Decision**: Use Route Misr REST API wishlist endpoints at `/api/v1/wishlist`

**Rationale**: Verified via live API calls. Three endpoints confirmed:
- `GET /api/v1/wishlist` — Fetch user's wishlist (returns full product objects)
- `POST /api/v1/wishlist` — Add product (request body: `{ "productId": "<id>" }`, returns list of product ID strings)
- `DELETE /api/v1/wishlist/{productId}` — Remove product (returns remaining product ID strings)

**Alternatives considered**: None — the API is prescribed by the project scope.

### 2. Authentication Header Format

**Decision**: Use `token` header (not `Authorization: Bearer`)

**Rationale**: The Route Misr API expects the JWT token in a custom header named `token`. Without it, the API returns `401 { "statusMsg": "fail", "message": "You are not logged in..." }`. The existing `DioApiClient` interceptor has a placeholder for auth but does not currently inject the token. The token must be read from `AuthSharedPrefHandlerImp.getToken()` and added as a `token` header in the Dio interceptor or per-request via Retrofit `@Header` annotation.

**Alternatives considered**:
- Per-request `@Header("token")` annotation in Retrofit — rejected because it would require passing the token through every layer. Better to add it globally in the Dio interceptor.
- Modifying the Dio interceptor to inject the token on all requests — **chosen** as the cleanest approach, consistent with how production apps handle auth tokens.

### 3. Response Model Asymmetry

**Decision**: Create separate response models for GET vs POST/DELETE responses

**Rationale**: The GET endpoint returns `{ "status": "success", "count": N, "data": [<full product objects>] }` while POST and DELETE return `{ "status": "success", "message": "...", "data": [<product ID strings>] }`. The `data` field has different types depending on the operation.

**Alternatives considered**:
- Single generic response model with dynamic `data` — rejected due to loss of type safety.
- **Chosen**: `WishlistResponse` (for GET with full products) and `WishlistActionResponse` (for POST/DELETE with ID list).

### 4. Optimistic UI Strategy

**Decision**: Toggle heart icon immediately on tap; revert on server failure; debounce rapid taps.

**Rationale**: Per FR-005, the UI must update optimistically. The BLoC will emit an immediate state change for the toggled product, then fire the API call. On failure, it reverts the state and shows an error snackbar. A debounce mechanism (ignore taps while a request is in-flight for the same product) prevents duplicate add/remove requests from rapid tapping (per edge case requirement).

**Alternatives considered**:
- Wait for server confirmation before updating UI — rejected per spec requirement for optimistic updates.
- Queue-based request batching — over-engineered for this use case; simple in-flight tracking per product ID suffices.

### 5. Cross-Screen State Synchronization

**Decision**: Refresh-on-entry model — each screen fetches/refreshes wishlist state when navigated to.

**Rationale**: Per clarification and FR-011, screens refresh wishlist data on entry rather than syncing in real-time. The WishlistBloc will be provided at the MainLayout level so all tabs share the same instance. When navigating to the wishlist tab or returning to home, the bloc re-fetches the current wishlist. Product cards and details screen check against the bloc's current product ID set to determine heart state.

**Alternatives considered**:
- Stream-based real-time sync across screens — rejected per spec (refresh-on-entry is sufficient).
- Separate BLoC instances per screen — rejected; shared BLoC at MainLayout level is simpler and enables consistent state.

### 6. BLoC Scope and Placement

**Decision**: Single `WishlistBloc` provided at `MainLayout` level via `MultiBlocProvider`.

**Rationale**: The wishlist state (list of wishlisted product IDs and full product data) is needed across home tab (heart icons on product cards), product details screen, and the wishlist tab. Providing the BLoC at MainLayout ensures all child screens share the same state. The `RouteGenerator` will provide a new WishlistBloc instance for screens navigated outside MainLayout (e.g., product details pushed as a new route) or use `BlocProvider.value` to pass the existing instance.

**Alternatives considered**:
- Global singleton BLoC via GetIt — rejected because BLoC lifecycle should be tied to widget tree, not DI container.
- Per-screen BLoC — rejected because it would lose optimistic state across navigation.

### 7. Dio Interceptor Token Injection

**Decision**: Modify the existing `DioApiClient` interceptor to inject the auth token from `AuthSharedPrefHandlerImp` on every request.

**Rationale**: The token is needed for all authenticated endpoints (wishlist, cart, etc.). Adding it once in the interceptor avoids threading the token through every Retrofit method signature. The existing interceptor in `dio_api_client.dart` already has request/response/error handlers — the token injection fits naturally in `onRequest`.

**Alternatives considered**:
- Retrofit `@Header` annotation per method — rejected as repetitive and error-prone.
- Custom Dio interceptor class — unnecessary; the existing `InterceptorsWrapper` in `DioApiClient` suffices.
