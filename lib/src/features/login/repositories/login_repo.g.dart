// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loginRepo)
final loginRepoProvider = LoginRepoProvider._();

final class LoginRepoProvider
    extends $FunctionalProvider<LoginRepo, LoginRepo, LoginRepo>
    with $Provider<LoginRepo> {
  LoginRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginRepoHash();

  @$internal
  @override
  $ProviderElement<LoginRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoginRepo create(Ref ref) {
    return loginRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginRepo>(value),
    );
  }
}

String _$loginRepoHash() => r'a6403627380f7262d296cbd717f9579a89ff84c5';
