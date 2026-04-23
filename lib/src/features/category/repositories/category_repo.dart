import 'package:wabiz/src/features/category/model/category_model.dart';
import 'package:wabiz/src/features/category/services/category_api.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wabiz/src/features/category/services/category_api_service.dart';

part 'category_repo.g.dart';

@riverpod
CategoryRepo categoryRepo(ref) {
  final categoryApiClient = ref.watch(categoryApiServiceProvider);
  return CategoryRepo(categoryApiClient: categoryApiClient);
}

class CategoryRepo {
  CategoryApiClient categoryApiClient;

  CategoryRepo({required this.categoryApiClient});

  Future<CategoryModel> getCategoryProjects(
    String categoryId,
    String projectTypeId,
  ) async {
    final result = await categoryApiClient.getProjectsByProjectType(
      categoryId,
      projectTypeId,
    );
    return result;
  }

  Future<CategoryModel> getProjectsByCategoryId(String categoryId) async {
    final result = await categoryApiClient.getProjectsByCategoryId(categoryId);
    return result;
  }
}
