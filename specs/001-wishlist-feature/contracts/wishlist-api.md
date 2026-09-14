# API Contract: Wishlist Endpoints

**Base URL**: `https://ecommerce.routemisr.com`
**Authentication**: All endpoints require `token` header with valid JWT.

---

## GET /api/v1/wishlist

Fetch the authenticated user's wishlist.

### Request

```
GET /api/v1/wishlist
Headers:
  token: <JWT>
```

### Response — 200 OK

```json
{
  "status": "success",
  "count": 2,
  "data": [
    {
      "_id": "6428ebc6dc1175abc65ca0b9",
      "title": "Woman Shawl",
      "slug": "woman-shawl",
      "description": "Material: Polyester Blend...",
      "price": 149,
      "imageCover": "https://ecommerce.routemisr.com/Route-Academy-products/1680403397402-cover.jpeg",
      "images": ["1680403397482-1.jpeg", "1680403397482-2.jpeg"],
      "quantity": 220,
      "sold": 2230,
      "ratingsAverage": 4,
      "ratingsQuantity": 41,
      "category": {
        "_id": "6439d58a0049ad0b52b9003f",
        "name": "Women's Fashion",
        "slug": "women's-fashion",
        "image": "https://ecommerce.routemisr.com/Route-Academy-categories/1681511818071.jpeg"
      },
      "subcategory": [
        {
          "_id": "6407f1bcb575d3b90bf95797",
          "name": "Women's Clothing",
          "slug": "women's-clothing",
          "category": "6439d58a0049ad0b52b9003f"
        }
      ],
      "brand": {
        "_id": "64089bbe24b25627a253158b",
        "name": "DeFacto",
        "slug": "defacto",
        "image": "https://ecommerce.routemisr.com/Route-Academy-brands/1678285758109.png"
      },
      "createdAt": "2023-04-02T02:43:18.400Z",
      "updatedAt": "2026-09-14T14:20:02.666Z",
      "id": "6428ebc6dc1175abc65ca0b9"
    }
  ]
}
```

### Response — 401 Unauthorized

```json
{
  "statusMsg": "fail",
  "message": "You are not logged in. Please login to get access"
}
```

---

## POST /api/v1/wishlist

Add a product to the authenticated user's wishlist.

### Request

```
POST /api/v1/wishlist
Headers:
  token: <JWT>
  Content-Type: application/json

Body:
{
  "productId": "6428ebc6dc1175abc65ca0b9"
}
```

### Response — 200 OK

```json
{
  "status": "success",
  "message": "Product added successfully to your wishlist",
  "data": [
    "6428ebc6dc1175abc65ca0b9",
    "6408da1c6406cd15828e8f09"
  ]
}
```

`data` contains the **full list of product IDs** currently in the wishlist (strings, not objects).

---

## DELETE /api/v1/wishlist/{productId}

Remove a product from the authenticated user's wishlist.

### Request

```
DELETE /api/v1/wishlist/6428ebc6dc1175abc65ca0b9
Headers:
  token: <JWT>
```

### Response — 200 OK

```json
{
  "status": "success",
  "message": "Product removed successfully to your wishlist",
  "data": []
}
```

`data` contains the **remaining product IDs** in the wishlist after removal.

---

## Error Responses (All Endpoints)

| Status | Body | Cause |
|--------|------|-------|
| 401 | `{ "statusMsg": "fail", "message": "You are not logged in..." }` | Missing token |
| 401 | `{ "statusMsg": "fail", "message": "Invalid Token..." }` | Expired/invalid token |

---

## Retrofit Service Contract (Dart)

```dart
@RestApi()
abstract class WishlistApiService {
  factory WishlistApiService(Dio dio) = _WishlistApiService;

  @GET(EndPoints.wishlist)
  Future<WishlistResponse> getWishlist();

  @POST(EndPoints.wishlist)
  Future<WishlistActionResponse> addToWishlist(@Body() Map<String, dynamic> body);

  @DELETE("${EndPoints.wishlist}/{productId}")
  Future<WishlistActionResponse> removeFromWishlist(@Path("productId") String productId);
}
```

**Endpoint constant**: `EndPoints.wishlist = "/api/v1/wishlist"`
