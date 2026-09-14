# Data Model: Wishlist Feature

**Date**: 2026-09-14 | **Feature**: 001-wishlist-feature

## Entities

### WishlistProduct (Domain Entity)

Represents a product in the user's wishlist. Used in the presentation layer.

| Field | Type | Description |
|-------|------|-------------|
| id | `String` | Product unique identifier (`_id` from API) |
| title | `String` | Product name |
| slug | `String` | URL-friendly product name |
| description | `String` | Product description |
| price | `num` | Product price |
| imageCover | `String` | Cover image URL |
| images | `List<String>` | All product image URLs |
| quantity | `int` | Available stock quantity |
| sold | `int` | Number sold |
| ratingsAverage | `num` | Average rating (e.g., 4.5) |
| ratingsQuantity | `int` | Number of ratings |
| category | `CategoryInfo` | Nested: `_id`, `name`, `slug`, `image` |
| subcategory | `List<SubcategoryInfo>` | Nested: `_id`, `name`, `slug`, `category` |
| brand | `BrandInfo` | Nested: `_id`, `name`, `slug`, `image` |

### CategoryInfo (Nested Value Object)

| Field | Type | Description |
|-------|------|-------------|
| id | `String` | Category `_id` |
| name | `String` | Category name |
| slug | `String` | URL slug |
| image | `String` | Category image URL |

### SubcategoryInfo (Nested Value Object)

| Field | Type | Description |
|-------|------|-------------|
| id | `String` | Subcategory `_id` |
| name | `String` | Subcategory name |
| slug | `String` | URL slug |
| category | `String` | Parent category ID |

### BrandInfo (Nested Value Object)

| Field | Type | Description |
|-------|------|-------------|
| id | `String` | Brand `_id` |
| name | `String` | Brand name |
| slug | `String` | URL slug |
| image | `String` | Brand image URL |

## API Response Models (Data Layer)

### WishlistResponse

Maps the GET `/api/v1/wishlist` response.

```
{
  "status": "success",
  "count": <int>,
  "data": [ <WishlistProductResponse>... ]
}
```

| Field | Type | JSON Key | Notes |
|-------|------|----------|-------|
| status | `String?` | `status` | "success" |
| count | `int?` | `count` | Number of items |
| data | `List<WishlistProductResponse>?` | `data` | Full product objects |

### WishlistProductResponse

Maps each product object in the GET response `data` array. Annotated with `@JsonSerializable(createToJson: false)`.

| Field | Type | JSON Key | Notes |
|-------|------|----------|-------|
| id | `String?` | `_id` | Use `@JsonKey(name: '_id')` |
| title | `String?` | `title` | |
| slug | `String?` | `slug` | |
| description | `String?` | `description` | |
| price | `num?` | `price` | |
| imageCover | `String?` | `imageCover` | Full URL |
| images | `List<String>?` | `images` | Filename strings |
| quantity | `int?` | `quantity` | |
| sold | `int?` | `sold` | |
| ratingsAverage | `num?` | `ratingsAverage` | |
| ratingsQuantity | `int?` | `ratingsQuantity` | |
| category | `CategoryInfoResponse?` | `category` | Nested object |
| subcategory | `List<SubcategoryInfoResponse>?` | `subcategory` | Nested array |
| brand | `BrandInfoResponse?` | `brand` | Nested object |

Includes `toEntity()` method converting to `WishlistProduct` domain entity.

### WishlistActionResponse

Maps the POST and DELETE response.

```
{
  "status": "success",
  "message": "Product added/removed successfully...",
  "data": [ "<productId>", ... ]
}
```

| Field | Type | JSON Key | Notes |
|-------|------|----------|-------|
| status | `String?` | `status` | "success" |
| message | `String?` | `message` | Human-readable confirmation |
| data | `List<String>?` | `data` | Remaining wishlisted product IDs |

## Relationships

```
WishlistResponse (1) ──has many──> WishlistProductResponse (*)
WishlistProductResponse (1) ──has one──> CategoryInfoResponse (1)
WishlistProductResponse (1) ──has many──> SubcategoryInfoResponse (*)
WishlistProductResponse (1) ──has one──> BrandInfoResponse (1)
```

## Validation Rules

- `productId` for POST/DELETE must be a non-empty string (valid MongoDB ObjectId from the API).
- All nullable fields in response models use `?` types — the `toEntity()` method provides defaults (empty strings, 0) for null values.
- The auth token must be present for all API calls; missing/invalid token results in 401.

## State Transitions

```
WishlistInitial
  ──[GetWishlistEvent]──> WishlistLoading
    ──[success]──> WishlistLoaded(products, productIds)
    ──[failure]──> WishlistError(message)

WishlistLoaded
  ──[AddToWishlistEvent(productId)]──> WishlistLoaded(optimistic: add productId to set)
    ──[success]──> WishlistLoaded(confirmed: updated productIds from server)
    ──[failure]──> WishlistLoaded(reverted: remove productId from set) + error notification

WishlistLoaded
  ──[RemoveFromWishlistEvent(productId)]──> WishlistLoaded(optimistic: remove productId from set)
    ──[success]──> WishlistLoaded(confirmed: updated productIds + re-fetch products)
    ──[failure]──> WishlistLoaded(reverted: re-add productId to set) + error notification
```
