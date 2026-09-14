# Feature Specification: Wishlist (Add to Favourite)

**Feature Branch**: `vibe-coding`

**Created**: 2026-09-10

**Status**: Draft

**Input**: User description: "Complete the add to favourite feature using the wishlist API — GET, POST, and DELETE endpoints"

## Clarifications

### Session 2026-09-10

- Q: From which screens should users be able to add/remove a product from the wishlist? → A: Wishlist screen + product cards on home + product details screen.
- Q: Should the heart button update optimistically or wait for server confirmation? → A: Optimistic — toggle heart instantly, revert if server fails.
- Q: Should heart button state sync across screens in real time? → A: Refresh on entry — each screen fetches/refreshes wishlist state when navigated to.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - View My Wishlist (Priority: P1)

As a logged-in user, I want to see all products I have added to my
wishlist so that I can review items I am interested in purchasing.

**Why this priority**: The wishlist screen already exists with mock data.
Replacing it with real API data is the foundational story — all other
stories (add, remove) depend on it.

**Independent Test**: Can be fully tested by logging in, navigating to the
WishList tab, and verifying that products previously added via the API
appear with correct title, price, and image.

**Acceptance Scenarios**:

1. **Given** a logged-in user with items in their wishlist, **When** they
   navigate to the WishList tab, **Then** they see a list of their
   wishlist products with title, price, and image.
2. **Given** a logged-in user with an empty wishlist, **When** they
   navigate to the WishList tab, **Then** they see an empty-state message
   indicating no items are saved.
3. **Given** a logged-in user on the WishList tab, **When** loading is in
   progress, **Then** they see a loading indicator.
4. **Given** a network error occurs, **When** the wishlist is being
   fetched, **Then** the user sees an error message with an option to retry.

---

### User Story 2 - Add Product to Wishlist (Priority: P1)

As a logged-in user browsing products, I want to tap a heart/favourite
button to add a product to my wishlist so that I can save it for later.
The favourite button MUST be available on: product cards on the home screen,
the product details screen, and the wishlist screen.

**Why this priority**: Adding products is the primary write action — without
it, the wishlist has no user-generated content.

**Independent Test**: Can be tested by tapping the heart button on any
product card and confirming the product appears in the wishlist.

**Acceptance Scenarios**:

1. **Given** a logged-in user viewing a product that is not in their
   wishlist, **When** they tap the favourite button, **Then** the product
   is added to their wishlist and the heart icon fills to indicate success.
2. **Given** a logged-in user, **When** they add a product and then
   navigate to the WishList tab, **Then** the newly added product is
   visible in the list.
3. **Given** a network failure during the add request, **When** the user
   taps the favourite button, **Then** the heart icon does not change and
   the user sees an error notification.

---

### User Story 3 - Remove Product from Wishlist (Priority: P2)

As a logged-in user, I want to remove a product from my wishlist so that I
can keep only the items I am still interested in.

**Why this priority**: Removal is the complement to adding. Without it users
cannot manage their wishlist, but adding and viewing provide standalone value.

**Independent Test**: Can be tested by tapping the heart/remove button on a
wishlisted product and confirming it disappears from the wishlist.

**Acceptance Scenarios**:

1. **Given** a logged-in user on the WishList screen with items, **When**
   they tap the remove/heart button on a product, **Then** the product is
   removed from the list.
2. **Given** a logged-in user viewing a product that is already in their
   wishlist, **When** they tap the favourite button, **Then** the product
   is removed and the heart icon reverts to unfilled.
3. **Given** a network failure during the remove request, **When** the user
   taps the remove button, **Then** the product remains in the list and the
   user sees an error notification.

---

### Edge Cases

- What happens when the user taps the favourite button rapidly multiple
  times? The system MUST debounce or queue requests to prevent duplicate
  adds/removes.
- What happens when the session token is expired or invalid? The system
  MUST handle 401 responses gracefully and redirect to login if needed.
- What happens when the product has already been removed by another session?
  The system MUST handle 404/conflict responses without crashing.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST fetch the user's wishlist from the server when
  the WishList tab is opened.
- **FR-002**: System MUST display each wishlist product's title, price,
  image, and a remove button.
- **FR-003**: System MUST allow users to add a product to the wishlist by
  providing the product's identifier.
- **FR-004**: System MUST allow users to remove a product from the wishlist
  by providing the product's identifier.
- **FR-005**: System MUST use optimistic UI updates — the heart icon toggles
  immediately on tap and reverts if the server request fails.
- **FR-010**: The favourite/heart button MUST be present on product cards
  (home screen), the product details screen, and the wishlist screen.
- **FR-011**: Each screen MUST refresh its wishlist state (heart button
  states) when navigated to, rather than relying on real-time cross-screen
  synchronization.
- **FR-006**: System MUST show appropriate loading states during all
  wishlist operations.
- **FR-007**: System MUST display user-friendly error messages when any
  wishlist operation fails.
- **FR-008**: System MUST include the user's authentication token in all
  wishlist API requests.
- **FR-009**: System MUST show an empty-state view when the wishlist
  contains no products.

### Key Entities

- **WishlistItem**: Represents a product saved to the user's wishlist.
  Key attributes: product identifier, title, price, sale price, image URL,
  brand, category.
- **WishlistResponse**: The server's response containing a list of wishlist
  items and metadata (status, count, message).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Users can view their complete wishlist within 2 seconds of
  navigating to the WishList tab (under normal network conditions).
- **SC-002**: Adding a product to the wishlist provides visual confirmation
  within 1 second of tapping the favourite button.
- **SC-003**: Removing a product from the wishlist reflects in the UI
  within 1 second of tapping the remove button.
- **SC-004**: 100% of wishlist operations display a loading indicator while
  in progress.
- **SC-005**: All error scenarios display a user-friendly message rather
  than a blank screen or crash.

## Assumptions

- Users are authenticated before accessing wishlist functionality (the auth
  feature and token persistence already exist).
- The existing wishlist UI screens and widgets will be reused and connected
  to real data — no new screens need to be designed from scratch.
- The mock data in `AppConstants.favoriteProducts` will be replaced by live
  API data once the backend integration is complete.
- The heart button already present in the UI will be wired to the add/remove
  wishlist actions.
- The wishlist API requires an authentication token sent via request headers
  (handled by the existing Dio interceptor).
