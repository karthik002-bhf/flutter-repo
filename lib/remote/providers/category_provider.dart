import 'package:bhf_customers/remote/repositories/AppRepository.dart';
import 'package:riverpod/riverpod.dart';

import '../../model/category.dart';



import 'package:dio/dio.dart';

final dioProvider = Provider((ref) => Dio());

final categoryRepositoryProvider = Provider(
      (ref) => AppRepository(ref.watch(dioProvider)),
);

/// Future-based provider
final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.watch(categoryRepositoryProvider).fetchCategories();
});

/// Stream-based provider
final categoriesStreamProvider = StreamProvider<List<Category>>((ref) {
  return ref.watch(categoryRepositoryProvider).watchCategories();
});