import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/payment_state.dart';
import '../providers/payment_providers.dart';

class PaymentView extends ConsumerStatefulWidget {
  const PaymentView({super.key});

  @override
  ConsumerState<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends ConsumerState<PaymentView> {
  final _transactionIdController = TextEditingController(text: 'TX-001');
  final _amountController = TextEditingController(text: '10.00');

  @override
  void dispose() {
    _transactionIdController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(paymentViewModelProvider);
    final isProcessing = state is PaymentStateProcessing;

    ref.listen(paymentViewModelProvider, (previous, next) {
      next.whenOrNull(
        success: (message, _, __) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: const Color(0xFF00897B),
            ),
          );
        },
        failure: (message, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: const Color(0xFFD9534F),
            ),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Payments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _transactionIdController,
              enabled: !isProcessing,
              decoration: const InputDecoration(labelText: 'Transaction ID'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amountController,
              enabled: !isProcessing,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 46,
              child: ElevatedButton(
                onPressed: isProcessing
                    ? null
                    : () {
                        final amount =
                            double.tryParse(_amountController.text.trim()) ?? 0;
                        ref.read(paymentViewModelProvider.notifier).performSale(
                              transactionId:
                                  _transactionIdController.text.trim(),
                              amount: amount,
                            );
                      },
                child: isProcessing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Perform Sale'),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isProcessing
                        ? null
                        : () {
                            ref
                                .read(paymentViewModelProvider.notifier)
                                .performSettlement();
                          },
                    child: const Text('Settlement'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: isProcessing
                        ? null
                        : () {
                            ref
                                .read(paymentViewModelProvider.notifier)
                                .reprintLastReceipt();
                          },
                    child: const Text('Reprint Last'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  ref.read(paymentViewModelProvider.notifier).reset();
                },
                child: const Text('Reset State'),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    state.map(
                      idle: (_) => 'Idle',
                      processing: (s) => 'Processing ${s.action}...',
                      success: (s) =>
                          'Success\nMessage: ${s.message}\nTranNr: ${s.tranNr ?? '-'}\nRaw: ${s.raw}',
                      failure: (s) =>
                          'Failure\nMessage: ${s.message}\nRaw: ${s.raw ?? {}}',
                    ),
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
