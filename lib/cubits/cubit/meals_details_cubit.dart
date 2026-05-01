import 'package:bloc/bloc.dart';
import 'package:daily_spark/database/categorieshelper.dart';
import 'package:daily_spark/models/categoryModel.dart';
import 'package:dio/dio.dart';
import '../../database/mealsDetailsHelper.dart';
import '../../models/meal_details_model.dart';
import 'category_state.dart';
import 'meals_details_state.dart';

class MealDetailsCubit extends Cubit<MealsDetailsState> {
  final String mealId;
  MealDetailsCubit({required this.mealId}) : super(MealsDetailsInitial());

  MealDetailsMainModel? mealDetailsMainModel;
  Future<void> getMealsDetails() async {
    emit(MealsDetailsLoading());
    try {
      Response response = await MealsDetailsHelper.getAllData(
        endPoint: "lookup.php",
        query: {"i": mealId},

      );

      mealDetailsMainModel = MealDetailsMainModel.fromJson(response.data);

      emit(MealsDetailsSuccess( mealDetails: mealDetailsMainModel!.mealDetails));
    }
      on DioException catch (e) {
      String errorMessage = e.message.toString();
      emit(MealDetailsError(errorMessage));
    }
  }
}
