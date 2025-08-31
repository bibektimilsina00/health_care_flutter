import '../../model/user/user_model.dart';
import '../base_state.dart';

/// AuthState extending BaseState for healthcare app
class AuthState extends BaseState {
  final bool isLoggedIn;
  final String? accessToken;
  final UserModel? user;
  final UserProfileModel? userProfile;

  const AuthState({
    super.status,
    super.error,
    this.isLoggedIn = false,
    this.accessToken,
    this.user,
    this.userProfile,
  });

  /// Factory constructor for initial state
  factory AuthState.initial() => const AuthState();

  /// Factory constructor for authenticated state
  factory AuthState.authenticated({
    required String accessToken,
    required UserModel user,
    UserProfileModel? userProfile,
  }) => AuthState(
    status: Status.success,
    isLoggedIn: true,
    accessToken: accessToken,
    user: user,
    userProfile: userProfile,
  );

  /// Factory constructor for unauthenticated state
  factory AuthState.unauthenticated() =>
      const AuthState(status: Status.success, isLoggedIn: false);

  /// Factory constructor for loading state
  factory AuthState.loading() => const AuthState(status: Status.loading);

  /// Factory constructor for error state
  factory AuthState.error(String error) =>
      AuthState(status: Status.failure, error: error);

  @override
  AuthState copyWith({
    Status? status,
    String? error,
    bool? isLoggedIn,
    String? accessToken,
    UserModel? user,
    UserProfileModel? userProfile,
  }) {
    return AuthState(
      status: status ?? this.status,
      error: error ?? this.error,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      accessToken: accessToken ?? this.accessToken,
      user: user ?? this.user,
      userProfile: userProfile ?? this.userProfile,
    );
  }

  @override
  List<Object?> get props => [
    ...super.props,
    isLoggedIn,
    accessToken,
    user,
    userProfile,
  ];
}
