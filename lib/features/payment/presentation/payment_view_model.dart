import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/listener_api_client.dart';
import '../domain/payment_state.dart';
import '../providers/payment_providers.dart';

class PaymentViewModel extends Notifier<PaymentState> {
  @override
  PaymentState build() => const PaymentState.idle();

  Future<void> performSale({
    required String transactionId,
    required double amount,
  }) async {
    state = const PaymentState.processing(action: 'sale');

    try {
      final result = await ref.read(listenerServiceProvider).performSale(
            transactionId: transactionId,
            amount: amount,
          );

      final approved = (result['rspCode']?.toString() ?? '') == '000';

      if (approved) {
        state = PaymentState.success(
          message: result['rspDescription']?.toString() ?? 'Approved',
          tranNr: result['tranNr']?.toString(),
          raw: result,
        );
      } else {
        state = PaymentState.failure(
          message: result['rspDescription']?.toString() ?? 'Declined',
          raw: result,
        );
      }
    } on ListenerApiException catch (e) {
      state = PaymentState.failure(
        message: e.message,
        raw: e.data is Map<String, dynamic> ? e.data as Map<String, dynamic> : null,
      );
    } catch (e) {
      state = PaymentState.failure(message: 'Sale failed: $e');
    }
  }

  Future<void> performSettlement() async {
    state = const PaymentState.processing(action: 'settlement');

    try {
      final result = await ref.read(listenerServiceProvider).performSettlement();
      state = PaymentState.success(
        message: result['rspDescription']?.toString() ?? 'Settlement complete',
        tranNr: result['tranNr']?.toString(),
        raw: result,
      );
    } on ListenerApiException catch (e) {
      state = PaymentState.failure(
        message: e.message,
        raw: e.data is Map<String, dynamic> ? e.data as Map<String, dynamic> : null,
      );
    } catch (e) {
      state = PaymentState.failure(message: 'Settlement failed: $e');
    }
  }

  Future<void> reprintLastReceipt() async {
    state = const PaymentState.processing(action: 'reprint');

    try {
      final result = await ref.read(listenerServiceProvider).reprintLastReceipt();
      state = PaymentState.success(
        message: result['rspDescription']?.toString() ?? 'Receipt printed',
        tranNr: result['tranNr']?.toString(),
        raw: result,
      );
    } on ListenerApiException catch (e) {
      state = PaymentState.failure(
        message: e.message,
        raw: e.data is Map<String, dynamic> ? e.data as Map<String, dynamic> : null,
      );
    } catch (e) {
      state = PaymentState.failure(message: 'Reprint failed: $e');
    }
  }

  void reset() => state = const PaymentState.idle();
}
