import 'package:base_project/features/user/domain/user.dart';
import 'package:core_package/core_package.dart';

import '../../../core/domain/entity/user_stream_signal.dart';
import 'auth_state.dart';

class AuthState {
  AuthStateType authState;

  AuthState({
    this.authState = AuthStateType.initial,
    this.userData,
    this.withPush = false,
  });

  User? userData;

  bool withPush;

  User get user {
    if (userData == null) {
      throw Exception("UNAUTH");
    }
    return userData!;
  }

  bool get authenticated => userData != null;
}

@lazySingleton
class AuthCubit extends HydratedCubit<AuthState> {
  // AuthRepository authRepository;

  AuthCubit() : super(AuthState()) {
    // authRepository.authStream.listen((e) {
    //   emitAuthState(e);
    // });
  }

  void emitAuthState(UserStreamSignal e) {

  }

  void setUser(User? user, {bool? isPush}) {

  }

  void init() {

  }

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    final state = AuthState(
      authState: AuthStateType.fromString(json['state']),
    );
    return state;
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    return {
      "state": state.authState.getString(),
    };
  }
}
