part of 'wishlist_bloc.dart';

sealed class WishlistEvent extends Equatable {
  const WishlistEvent();
}

class GetWishlistEvent extends WishlistEvent {
  @override
  List<Object?> get props => [];
}

class AddToWishlistEvent extends WishlistEvent {
  final String productId;

  const AddToWishlistEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

class RemoveFromWishlistEvent extends WishlistEvent {
  final String productId;

  const RemoveFromWishlistEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}
