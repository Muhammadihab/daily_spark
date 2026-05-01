import 'package:daily_spark/models/categoryModel.dart';

import '../../models/meal_details_model.dart';

sealed class MealsDetailsState {}

class MealsDetailsInitial extends MealsDetailsState {}

class MealsDetailsLoading extends MealsDetailsState {}

class MealsDetailsSuccess extends MealsDetailsState {
  final List<MealDetailsModel> mealDetails;

  MealsDetailsSuccess({required this.mealDetails});
}

class MealDetailsError extends MealsDetailsState {
  final String message;
  MealDetailsError(this.message);
}
