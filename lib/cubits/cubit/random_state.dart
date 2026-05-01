import '../../models/meal_details_model.dart';
import '../../models/model.dart';

sealed class RandomState {}

class RandomInitial extends RandomState {}

class RandomLoading extends RandomState {}

class RandomSuccess extends RandomState {
  final List<MealDetailsModel> randomMeals;
  RandomSuccess(this.randomMeals);
}

class RandomError extends RandomState {
  final String message;
  RandomError(this.message);
}
