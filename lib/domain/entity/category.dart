import 'package:eaqarat/data/model/category_model.dart';

class Category extends CategoryModel {
  Category({required int id, required String name}) : super(id: id, name: name);

  factory Category.fromModel(CategoryModel categoryModel) =>
      Category(id: categoryModel.id, name: categoryModel.name);
}
