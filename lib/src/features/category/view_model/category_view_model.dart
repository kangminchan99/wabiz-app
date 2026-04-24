import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wabiz/src/features/category/model/category_model.dart';
import 'package:wabiz/src/features/category/repositories/category_repo.dart';
import 'package:wabiz/src/shared/model/project_type.dart';

part 'category_view_model.freezed.dart';
part 'category_view_model.g.dart';

enum EnumCategoryProjectType {
  recommend("추천순"),
  lowFunded("낮은 펀딩금액순"),
  highFunded("높은 펀딩금액순");

  final String value;

  const EnumCategoryProjectType(this.value);
}

@freezed
abstract class CategoryScreenState with _$CategoryScreenState {
  const factory CategoryScreenState({
    ProjectType? selectedType,
    @Default(EnumCategoryProjectType.recommend)
    EnumCategoryProjectType? projectFilter,
    @Default([]) List<CategoryItemModel> projects,
    @Default(AsyncValue.loading())
    AsyncValue<List<CategoryItemModel>> projectState,
  }) = _CategoryScreenState;
}

@riverpod
class CategoryScreenViewModel extends _$CategoryScreenViewModel {
  @override
  CategoryScreenState build() {
    return const CategoryScreenState(
      selectedType: ProjectType(id: 0, type: "전체"),
      projectFilter: EnumCategoryProjectType.recommend,
      projects: [],
    );
  }

  updateType(ProjectType type) {
    state = state.copyWith(
      selectedType: type,
      projectFilter: EnumCategoryProjectType.recommend,
    );
  }

  updateProjectFilter(EnumCategoryProjectType filter) {
    state = state.copyWith(
      projectFilter: filter,
      projectState: const AsyncValue.loading(),
    );

    final _projects = [...state.projects];

    if (filter == EnumCategoryProjectType.lowFunded) {
      _projects.sort((a, b) {
        if ((a.totalFunded ?? 0) > (b.totalFunded ?? 0)) {
          return 1;
        } else {
          return -1;
        }
      });
    } else if (filter == EnumCategoryProjectType.highFunded) {
      _projects.sort((a, b) {
        if ((a.totalFunded ?? 0) < (b.totalFunded ?? 0)) {
          return 1;
        } else {
          return -1;
        }
      });
    }

    state = state.copyWith(
      projectFilter: filter,
      projectState: AsyncValue.data(_projects),
    );
  }

  fetchProjects(String categoryId) async {
    state = state.copyWith(projectState: const AsyncValue.loading());

    String typeId = '${state.selectedType?.id}';
    if (state.selectedType?.id == 0) {
      if (state.selectedType?.type == "전체") {
        typeId = 'all';
      } else {
        typeId = 'best';
      }
    }
    final AsyncValue<List<CategoryItemModel>> _state = await AsyncValue.guard(
      () async {
        final response = await ref
            .watch(categoryRepoProvider)
            .getCategoryProjects(categoryId, typeId);
        return response.projects;
      },
    );

    state = state.copyWith(projectState: _state, projects: _state.value ?? []);
  }
}

@riverpod
Future<List<ProjectType>> fetchTypeTabs(ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return [
    ProjectType(id: 0, type: "전체", imagePath: 'assets/icons/type/all.svg'),
    ProjectType(
      id: 0,
      type: "BEST 펀딩",
      imagePath: 'assets/icons/type/best.svg',
    ),
    ProjectType(id: 1, type: "테크가전", imagePath: 'assets/icons/type/1.svg'),
    ProjectType(id: 2, type: "패션", imagePath: 'assets/icons/type/2.svg'),
    ProjectType(id: 3, type: "뷰티", imagePath: 'assets/icons/type/3.svg'),
    ProjectType(id: 4, type: "홈리빙", imagePath: 'assets/icons/type/4.svg'),
    ProjectType(id: 5, type: "스포츠아웃도어", imagePath: 'assets/icons/type/5.svg'),
    ProjectType(id: 6, type: "푸드", imagePath: 'assets/icons/type/6.svg'),
    ProjectType(id: 7, type: "도서전자책", imagePath: 'assets/icons/type/7.svg'),
    ProjectType(id: 8, type: "클래스", imagePath: 'assets/icons/type/8.svg'),
  ];
}

@riverpod
Future<CategoryModel> fetchCategoryProjects(ref, String categoryId) async {
  final response = await ref
      .watch(categoryRepoProvider)
      .getProjectsByCategory(categoryId);
  return response;
}

@riverpod
Future<CategoryModel> fetchCategoryProjectsByType(
  ref,
  String categoryId,
) async {
  final vm = ref.watch(categoryScreenViewModelProvider);

  String typeId = '${vm.selectedType?.id}';
  if (vm.selectedType?.id == 0) {
    if (vm.selectedType?.type == "전체") {
      typeId = 'all';
    } else {
      typeId = 'best';
    }
  }

  final response = await ref
      .watch(categoryRepoProvider)
      .getCategoryProjects(categoryId, typeId);
  return response;
}
