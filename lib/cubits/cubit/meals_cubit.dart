import 'package:bloc/bloc.dart';
import 'package:daily_spark/database/categorieshelper.dart';
import 'package:daily_spark/models/categoryModel.dart';
import 'package:dio/dio.dart';
import '../../database/mealshelper.dart';
import '../../models/model.dart';
import 'category_state.dart';
import 'meals_state.dart';

class MealsCubit extends Cubit<MealsState> {
  String? categoryName;
  MealsCubit() : super(MealsInitial());

  MealsMainModel? mealsMainModel;
  Future<void> getMeals() async {
    emit(MealsLoading());
    try {
      Map<String, dynamic> targetQuery = categoryName != null ? {"c": categoryName} : {"a": "Egyptian"};
      Response response = await MealsHelper.getAllData(
        endPoint: "filter.php",
        query: targetQuery,
      );

      mealsMainModel = MealsMainModel.fromJson(response.data);

      emit(MealsSuccess(mealsMainModel!.meals));
    } catch (e) {
      print("Error in Category Cubit: $e");
      emit(MealsError("خطأ"));
    }
  }
}
