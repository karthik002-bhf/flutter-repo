import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/AppRepository.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final AppRepository repository;

  CategoryCubit(this.repository) : super(const CategoryState.initial());

  Future<void> getCategories() async {
    emit(const CategoryState.loading());
    try {
      final categories = await repository.fetchCategories();
      emit(CategoryState.loaded(categories));
    } catch (e) {
      emit(CategoryState.error(e.toString()));
    }
  }
}
