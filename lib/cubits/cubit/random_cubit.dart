import 'package:bloc/bloc.dart';
import 'package:daily_spark/cubits/cubit/random_state.dart';
import 'package:daily_spark/database/categorieshelper.dart';
import 'package:daily_spark/models/categoryModel.dart';
import 'package:dio/dio.dart';
import '../../database/mealshelper.dart';
import '../../database/randomHelper.dart';
import '../../models/meal_details_model.dart';
import '../../models/model.dart';
import 'category_state.dart';
import 'meals_state.dart';

class RandomCubit extends Cubit<RandomState> {
  RandomCubit() : super(RandomInitial());

  MealDetailsMainModel? mealsMainModel;
  Future<void> getMeals() async {
    emit(RandomLoading());
    try {
      Response response = await RandomHelper.getAllData(
        endPoint: "random.php",

      );

      mealsMainModel =MealDetailsMainModel.fromJson(response.data);

      emit(RandomSuccess(mealsMainModel!.mealDetails));
    } catch (e) {
      print("Error in Category Cubit: $e");
      emit(RandomError("خطأ"));
    }
  }
}
