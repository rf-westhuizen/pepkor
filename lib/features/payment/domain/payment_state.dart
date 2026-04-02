import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_state.freezed.dart';

@freezed
abstract class PaymentState with _$PaymentState {
  const factory PaymentState.idle() = PaymentStateIdle;

  const factory PaymentState.processing({
    required String action,
  }) = PaymentStateProcessing;

  const factory PaymentState.success({
    required String message,
    String? tranNr,
    Map<String, dynamic>? raw,
  }) = PaymentStateSuccess;

  const factory PaymentState.failure({
    required String message,
    Map<String, dynamic>? raw,
  }) = PaymentStateFailure;
}
