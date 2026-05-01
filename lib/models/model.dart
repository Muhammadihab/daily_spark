class MealsModel {
  final String id;
  final String name;
  final String image;


  MealsModel({required this.id, required this.name, required this.image});

  factory MealsModel.fromJson(Map<String, dynamic> json) {
    return MealsModel(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'],

    );
  }
}

class MealsMainModel {
  final List<MealsModel> meals;

  MealsMainModel({required this.meals});
  factory MealsMainModel.fromJson(Map<String, dynamic> json) {
    return MealsMainModel(
      meals: (json['meals'] as List)
          .map((mealJson) => MealsModel.fromJson(mealJson))
          .toList(),
    );
  }
}
