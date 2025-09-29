import 'package:dio/dio.dart';

import '../../common/app_constant.dart';
import '../../model/category.dart';
import '../../model/category_product.dart' hide Category;

class AppRepository {
   Dio _dio = Dio(BaseOptions(baseUrl: AppConstant.baseUrl));
   AppRepository(this._dio);
  /*Future<List<Category>> fetchCategories() async {
    try {
      final response = await _dio.get("api/categories/all");

      final List<dynamic> data = response.data;
      return data.map((json) => Category.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception("Network Error: ${e.message}");
    } catch (e) {
      throw Exception("Unknown Error: $e");
    }
  }*/

  Future<List<Category>> fetchCategories() async {
    try {
      final response = await _dio.get("/api/categories/all");
      final categoryResponse = CategoryResponse.fromJson(response.data);
      return categoryResponse.data;
    } catch (e, st) {
      print("API error: $e\n$st");
      rethrow;
    }
  }

  /// Stream version (poll every 5 seconds for demo)
  Stream<List<Category>> watchCategories() async* {
    while (true) {
      yield await fetchCategories();
      await Future.delayed(const Duration(seconds: 5));
    }
  }

   Future<CategoryProductData> fetchCategoryProducts(String slug) async {
     try {
       final response = await _dio.get("/api/categories/$slug");
       final categoryResponse = CategoryProductResponse.fromJson(response.data);
       return categoryResponse.data;
     } catch (e, st) {
       print("API error: $e\n$st");
       rethrow;
     }
   }

}