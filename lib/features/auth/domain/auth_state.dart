import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthStateInitial;
  const factory AuthState.loading() = AuthStateLoading;
  const factory AuthState.authenticated({
    required String cashierId,
    required String cashierName,
  }) = AuthStateAuthenticated;
  const factory AuthState.unauthenticated({String? reason}) =
      AuthStateUnauthenticated;
  const factory AuthState.error(String message) = AuthStateError;
}
