import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_data.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/use_cases/get_categories_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryInitial()) {
    on<GetCategoriesEvent>(_onGetCategoriesEvent);
  }

  FutureOr<void> _onGetCategoriesEvent(
    GetCategoriesEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());

    final result = await GetIt.I<GetCategoriesUseCase>().execute();

    switch (result) {
      case SuccessRequest(data: final categoriesList):
        emit(CategoryLoaded(categoriesList));
      case FailureRequest(exception: final exception):
        emit(CategoryError(exception.message ?? "Something went wrong"));
    }
  }
}
