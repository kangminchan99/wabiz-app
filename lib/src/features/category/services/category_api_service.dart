import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wabiz/src/core/network/dio_network_provider.dart';
import 'package:wabiz/src/features/category/services/category_api.dart';

part 'category_api_service.g.dart';

@riverpod
CategoryApiClient categoryApiService(ref) {
  final dio = ref.watch(dioProvider);

  var localhost = "localhost";

  if (defaultTargetPlatform == TargetPlatform.android) {
    localhost = "10.0.2.2";
  }

  return CategoryApiClient(dio, baseUrl: 'https://$localhost:3000/api/v1');
}
