import 'dart:convert';

class MealDetailsModel {
  final String name;
  final String youtube;
  final String id;
  final String image;
  final String category;


  final String instructions;

  MealDetailsModel({required this.name, required this.youtube, required this.id, required this.image,  required this.category, required this.instructions});



  factory MealDetailsModel.fromJson(Map<String, dynamic> json) {


    return MealDetailsModel(
      name: json['strMeal'] as String,
      youtube: json['strYoutube'] as String,
      id: json['idMeal'] as String,
      image: json['strMealThumb'] as String,

      category: json ['strCategory']as String,
      instructions: json['strInstructions']as String,
    );
  }

}



class MealDetailsMainModel {
  final List<MealDetailsModel> mealDetails;
  MealDetailsMainModel({required this.mealDetails});

  factory MealDetailsMainModel.fromJson(Map<String, dynamic> json) {
    return MealDetailsMainModel(
      mealDetails: (json['meals'] as List)
          .map((mealDetailsJson) => MealDetailsModel.fromJson(mealDetailsJson))
          .toList(),
    );
  }

}