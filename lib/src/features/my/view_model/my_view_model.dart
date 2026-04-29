import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wabiz/src/features/my/repositories/my_repo.dart';

part 'my_view_model.freezed.dart';
part 'my_view_model.g.dart';

@freezed
abstract class MyPageState with _$MyPageState {
  const factory MyPageState({bool? loginState}) = _MyPageState;
}

@riverpod
class MyPageViewModel extends _$MyPageViewModel {
  @override
  MyPageState build() {
    return MyPageState(loginState: false);
  }

  fetchUserProjects() async {}

  updateProject(String id) async {
    await ref.watch(myRepoProvider).updateProjectOpenState(id);
  }

  deleteProject(String id) async {
    await ref.watch(myRepoProvider).deleteProject(id);
  }
}
