class Categorymodel {
  final String id;
  final String name;
  final String image;
  final String categoryDiscription;

  Categorymodel({
    required this.id,
    required this.name,
    required this.image,
    required this.categoryDiscription,
  });

  factory Categorymodel.fromJson(Map<String, dynamic> json) {
    return Categorymodel(
      id: json['idCategory'],
      name: json['strCategory'],
      image: json['strCategoryThumb'],
      categoryDiscription: json['strCategoryDescription'],
    );
  }
}

class CategoryMainModel {
  final List<Categorymodel> categories;

  CategoryMainModel({required this.categories});
  factory CategoryMainModel.fromJson(Map<String, dynamic> json) {
    return CategoryMainModel(
      categories: (json['categories'] as List)
          .map((categoryJson) => Categorymodel.fromJson(categoryJson))
          .toList(),
    );
  }
}
