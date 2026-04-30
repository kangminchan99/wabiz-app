// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_api_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loginApiClient)
final loginApiClientProvider = LoginApiClientProvider._();

final class LoginApiClientProvider
    extends $FunctionalProvider<LoginApiClient, LoginApiClient, LoginApiClient>
    with $Provider<LoginApiClient> {
  LoginApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginApiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginApiClientHash();

  @$internal
  @override
  $ProviderElement<LoginApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoginApiClient create(Ref ref) {
    return loginApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginApiClient>(value),
    );
  }
}

String _$loginApiClientHash() => r'9bd90f7515b1b09defb728115f47b8fb8f4f3c9b';
