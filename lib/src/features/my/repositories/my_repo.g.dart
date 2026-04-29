// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(myRepo)
final myRepoProvider = MyRepoProvider._();

final class MyRepoProvider
    extends $FunctionalProvider<MyRepoImpl, MyRepoImpl, MyRepoImpl>
    with $Provider<MyRepoImpl> {
  MyRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myRepoHash();

  @$internal
  @override
  $ProviderElement<MyRepoImpl> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MyRepoImpl create(Ref ref) {
    return myRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MyRepoImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MyRepoImpl>(value),
    );
  }
}

String _$myRepoHash() => r'c64fc423f8bc2a64198cd2a891991dc38b112066';
