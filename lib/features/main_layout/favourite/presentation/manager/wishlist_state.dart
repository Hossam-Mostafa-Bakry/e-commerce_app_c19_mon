part of 'wishlist_bloc.dart';

sealed class WishlistState extends Equatable {
  const WishlistState();
}

final class WishlistInitial extends WishlistState {
  @override
  List<Object> get props => [];
}

final class WishlistLoading extends WishlistState {
  @override
  List<Object?> get props => [];
}

final class WishlistLoaded extends WishlistState {
  final List<WishlistProduct> products;
  final Set<String> productIds;
  final String? errorMessage;

  const WishlistLoaded({
    required this.products,
    required this.productIds,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [products, productIds, errorMessage];
}

final class WishlistError extends WishlistState {
  final String message;

  const WishlistError(this.message);

  @override
  List<Object?> get props => [message];
}
