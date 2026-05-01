import 'package:bloc/bloc.dart';
import 'package:daily_spark/database/categorieshelper.dart';
import 'package:daily_spark/models/categoryModel.dart';
import 'package:dio/dio.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());

  CategoryMainModel? categoryMainModel;
  Future<void> getCategories() async {
    emit(CategoryLoading());
    try {
      Response response = await ApiHelper.getAllData(
        endPoint: "categories.php",
      );

      categoryMainModel = CategoryMainModel.fromJson(response.data);

      emit(CategorySuccess(categoryMainModel!.categories));
    } catch (e) {
      print("Error in Category Cubit: $e");
      emit(CategoryError("خطأ"));
    }
  }
}
