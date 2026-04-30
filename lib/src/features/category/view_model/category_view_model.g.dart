// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CategoryScreenViewModel)
final categoryScreenViewModelProvider = CategoryScreenViewModelProvider._();

final class CategoryScreenViewModelProvider
    extends $NotifierProvider<CategoryScreenViewModel, CategoryScreenState> {
  CategoryScreenViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryScreenViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryScreenViewModelHash();

  @$internal
  @override
  CategoryScreenViewModel create() => CategoryScreenViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoryScreenState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoryScreenState>(value),
    );
  }
}

String _$categoryScreenViewModelHash() =>
    r'bc794ac33d0135652e90ad39b4a430e3e60f754e';

abstract class _$CategoryScreenViewModel
    extends $Notifier<CategoryScreenState> {
  CategoryScreenState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<CategoryScreenState, CategoryScreenState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CategoryScreenState, CategoryScreenState>,
              CategoryScreenState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(fetchTypeTabs)
final fetchTypeTabsProvider = FetchTypeTabsProvider._();

final class FetchTypeTabsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProjectType>>,
          List<ProjectType>,
          FutureOr<List<ProjectType>>
        >
    with
        $FutureModifier<List<ProjectType>>,
        $FutureProvider<List<ProjectType>> {
  FetchTypeTabsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchTypeTabsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchTypeTabsHash();

  @$internal
  @override
  $FutureProviderElement<List<ProjectType>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProjectType>> create(Ref ref) {
    return fetchTypeTabs(ref);
  }
}

String _$fetchTypeTabsHash() => r'b4c088b15ed06ca640926033a3412b229e977592';

@ProviderFor(fetchCategoryProjects)
final fetchCategoryProjectsProvider = FetchCategoryProjectsFamily._();

final class FetchCategoryProjectsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CategoryModel>,
          CategoryModel,
          FutureOr<CategoryModel>
        >
    with $FutureModifier<CategoryModel>, $FutureProvider<CategoryModel> {
  FetchCategoryProjectsProvider._({
    required FetchCategoryProjectsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'fetchCategoryProjectsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchCategoryProjectsHash();

  @override
  String toString() {
    return r'fetchCategoryProjectsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CategoryModel> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CategoryModel> create(Ref ref) {
    final argument = this.argument as String;
    return fetchCategoryProjects(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchCategoryProjectsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchCategoryProjectsHash() =>
    r'43d28e648ad1f92d47e3f799ddc4e8e6ba857394';

final class FetchCategoryProjectsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CategoryModel>, String> {
  FetchCategoryProjectsFamily._()
    : super(
        retry: null,
        name: r'fetchCategoryProjectsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FetchCategoryProjectsProvider call(String categoryId) =>
      FetchCategoryProjectsProvider._(argument: categoryId, from: this);

  @override
  String toString() => r'fetchCategoryProjectsProvider';
}

@ProviderFor(fetchCategoryProjectsByType)
final fetchCategoryProjectsByTypeProvider =
    FetchCategoryProjectsByTypeFamily._();

final class FetchCategoryProjectsByTypeProvider
    extends
        $FunctionalProvider<
          AsyncValue<CategoryModel>,
          CategoryModel,
          FutureOr<CategoryModel>
        >
    with $FutureModifier<CategoryModel>, $FutureProvider<CategoryModel> {
  FetchCategoryProjectsByTypeProvider._({
    required FetchCategoryProjectsByTypeFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'fetchCategoryProjectsByTypeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchCategoryProjectsByTypeHash();

  @override
  String toString() {
    return r'fetchCategoryProjectsByTypeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CategoryModel> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CategoryModel> create(Ref ref) {
    final argument = this.argument as String;
    return fetchCategoryProjectsByType(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchCategoryProjectsByTypeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchCategoryProjectsByTypeHash() =>
    r'd969841ba0642287de2c0ce724a76cca74697243';

final class FetchCategoryProjectsByTypeFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CategoryModel>, String> {
  FetchCategoryProjectsByTypeFamily._()
    : super(
        retry: null,
        name: r'fetchCategoryProjectsByTypeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FetchCategoryProjectsByTypeProvider call(String categoryId) =>
      FetchCategoryProjectsByTypeProvider._(argument: categoryId, from: this);

  @override
  String toString() => r'fetchCategoryProjectsByTypeProvider';
}
