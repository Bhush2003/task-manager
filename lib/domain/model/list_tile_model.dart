import 'category_model.dart';

class ListTileModel {
  final String title;
  final String description;
  final CategoryModel category;
  final bool isCompleted;
  final String date;

  const ListTileModel({
    required this.isCompleted,
    required this.description,
    required this.category,
    required this.date,
    required this.title,
  });

  ListTileModel copyWith(
    String? title,
    String? description,
    CategoryModel? category,
    bool? isCompleted,
    String? date,
  ) {
    return ListTileModel(
      isCompleted: isCompleted ?? this.isCompleted,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      title: title ?? this.title,
    );
  }
}
