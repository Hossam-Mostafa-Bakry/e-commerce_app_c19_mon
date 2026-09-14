import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/entities/wishlist_entity.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/add_to_wishlist_use_case.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/get_wishlist_use_case.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/remove_from_wishlist_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final Set<String> _inFlightRequests = {};

  WishlistBloc() : super(WishlistInitial()) {
    on<GetWishlistEvent>(_onGetWishlist);
    on<AddToWishlistEvent>(_onAddToWishlist);
    on<RemoveFromWishlistEvent>(_onRemoveFromWishlist);
  }

  FutureOr<void> _onGetWishlist(
    GetWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    emit(WishlistLoading());

    final result = await GetIt.I<GetWishlistUseCase>().execute();

    switch (result) {
      case SuccessRequest(data: final response):
        final products =
            response.data?.map((item) => item.toEntity()).toList() ?? [];
        final productIds = products.map((p) => p.id).toSet();
        emit(WishlistLoaded(products: products, productIds: productIds));
      case FailureRequest(exception: final exception):
        emit(WishlistError(exception.message ?? 'Something went wrong'));
    }
  }

  FutureOr<void> _onAddToWishlist(
    AddToWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    if (_inFlightRequests.contains(event.productId)) return;
    _inFlightRequests.add(event.productId);

    final currentState = state;
    if (currentState is WishlistLoaded) {
      // Optimistic update
      final updatedIds = {...currentState.productIds, event.productId};
      emit(WishlistLoaded(
        products: currentState.products,
        productIds: updatedIds,
      ));

      final result =
          await GetIt.I<AddToWishlistUseCase>().execute(event.productId);

      switch (result) {
        case SuccessRequest(data: final response):
          final confirmedIds = response.data?.toSet() ?? updatedIds;
          emit(WishlistLoaded(
            products: currentState.products,
            productIds: confirmedIds,
          ));
        case FailureRequest(exception: final exception):
          // Revert
          emit(WishlistLoaded(
            products: currentState.products,
            productIds: currentState.productIds,
            errorMessage: exception.message ?? 'Failed to add to wishlist',
          ));
      }
    }

    _inFlightRequests.remove(event.productId);
  }

  FutureOr<void> _onRemoveFromWishlist(
    RemoveFromWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    if (_inFlightRequests.contains(event.productId)) return;
    _inFlightRequests.add(event.productId);

    final currentState = state;
    if (currentState is WishlistLoaded) {
      // Optimistic update
      final updatedIds = {...currentState.productIds}..remove(event.productId);
      final updatedProducts = currentState.products
          .where((p) => p.id != event.productId)
          .toList();
      emit(WishlistLoaded(
        products: updatedProducts,
        productIds: updatedIds,
      ));

      final result =
          await GetIt.I<RemoveFromWishlistUseCase>().execute(event.productId);

      switch (result) {
        case SuccessRequest(data: final response):
          final confirmedIds = response.data?.toSet() ?? updatedIds;
          emit(WishlistLoaded(
            products: updatedProducts,
            productIds: confirmedIds,
          ));
        case FailureRequest(exception: final exception):
          // Revert
          emit(WishlistLoaded(
            products: currentState.products,
            productIds: currentState.productIds,
            errorMessage:
                exception.message ?? 'Failed to remove from wishlist',
          ));
      }
    }

    _inFlightRequests.remove(event.productId);
  }
}
