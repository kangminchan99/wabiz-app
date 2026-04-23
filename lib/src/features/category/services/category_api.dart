import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:wabiz/src/features/category/model/category_model.dart';

part 'category_api.g.dart';

@RestApi(baseUrl: 'https://localhost:3000/api/v1')
abstract class CategoryApiClient {
  factory CategoryApiClient(Dio dio, {String baseUrl}) = _CategoryApiClient;

  @GET('/category/{categoryId}/{projectTypeId}')
  Future<CategoryModel> getProjectsByProjectType(
    @Path() String? categoryId,
    @Path() String? projectTypeId,
  );

  @GET('/category/{categoryId}')
  Future<CategoryModel> getProjectsByCategoryId(@Path() String? categoryId);
}
