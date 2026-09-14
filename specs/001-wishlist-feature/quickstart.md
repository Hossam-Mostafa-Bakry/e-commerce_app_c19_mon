# Quickstart Validation Guide: Wishlist Feature

**Date**: 2026-09-14 | **Feature**: 001-wishlist-feature

## Prerequisites

- Flutter SDK installed and configured
- Android emulator or iOS simulator running (or physical device connected)
- Valid Route Misr account credentials for login
- Project dependencies installed: `flutter pub get`
- Generated files up-to-date: `dart run build_runner build --delete-conflicting-outputs`

## Setup

1. Run the app:
   ```bash
   flutter run
   ```
2. Log in with valid credentials on the Sign In screen.
3. You should land on the MainLayout with bottom navigation (Home, Category, WishList, Profile).

## Validation Scenarios

### Scenario 1: View Empty Wishlist (FR-009, SC-001)

1. Navigate to the **WishList** tab.
2. **Expected**: Empty-state message is displayed (no products).
3. **Expected**: No loading spinner stuck on screen — loading completes within 2 seconds.

### Scenario 2: Add Product to Wishlist (FR-003, FR-005, FR-010, SC-002)

1. Navigate to the **Home** tab.
2. Locate a product card with a heart/favourite button.
3. Tap the heart button.
4. **Expected**: Heart icon fills immediately (optimistic update, < 1 second).
5. Navigate to the **WishList** tab.
6. **Expected**: The product you just added appears in the list with title, price, and image (FR-002).

### Scenario 3: Remove Product from Wishlist Screen (FR-004, FR-005, SC-003)

1. On the **WishList** tab, tap the remove/heart button on a listed product.
2. **Expected**: Product disappears from the list immediately (optimistic update).
3. Pull to refresh or navigate away and back.
4. **Expected**: Product remains removed (server confirmed).

### Scenario 4: Toggle from Product Details (FR-010)

1. Navigate to a product details screen.
2. Tap the favourite/heart button.
3. **Expected**: Heart fills (added) or unfills (removed) immediately.
4. Navigate to **WishList** tab to confirm the change persisted.

### Scenario 5: Error Handling — Network Failure (FR-007, SC-005)

1. Enable airplane mode on the device/emulator.
2. Tap a heart button on any product card.
3. **Expected**: Heart reverts to its original state after a brief moment.
4. **Expected**: An error snackbar/notification appears with a user-friendly message.

### Scenario 6: Refresh on Entry (FR-011)

1. Add a product to the wishlist from the Home tab.
2. Navigate to the **WishList** tab.
3. **Expected**: The wishlist reflects the latest state (newly added product visible).
4. Remove the product directly from the WishList tab.
5. Navigate to **Home** tab, then back to **WishList** tab.
6. **Expected**: The removed product is no longer shown.

### Scenario 7: Rapid Tap Debounce (Edge Case)

1. Find a product heart button and tap it rapidly 5+ times.
2. **Expected**: Only one API call fires (or requests are serialized). The final state is consistent — the product is either in or out of the wishlist, not stuck in an intermediate state.

### Scenario 8: Loading States (FR-006, SC-004)

1. Navigate to the WishList tab.
2. **Expected**: A loading indicator appears while data is being fetched.
3. Tap a heart button to add a product.
4. **Expected**: The heart toggles optimistically; no blocking spinner on the button.

## Verification Commands

```bash
# Analyze code for issues
flutter analyze

# Run unit tests
flutter test

# Regenerate code after model/API changes
dart run build_runner build --delete-conflicting-outputs
```

## Key Artifacts

- API contract details: [contracts/wishlist-api.md](./contracts/wishlist-api.md)
- Data model definitions: [data-model.md](./data-model.md)
- Research decisions: [research.md](./research.md)
