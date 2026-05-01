import '../../models/model.dart';

sealed class MealsState {}

class MealsInitial extends MealsState {}

class MealsLoading extends MealsState {}

class MealsSuccess extends MealsState {
  final List<MealsModel> meals;
  MealsSuccess(this.meals);
}

class MealsError extends MealsState {
  final String message;
  MealsError(this.message);
}
