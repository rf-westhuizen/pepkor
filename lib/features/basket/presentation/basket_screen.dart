import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_providers.dart';
import '../domain/basket_state.dart';
import '../providers/basket_providers.dart';

/// Main basket screen — shown after login.
class BasketScreen extends ConsumerWidget {
  const BasketScreen({
    super.key,
    required this.cashierId,
    required this.cashierName,
  });

  final String cashierId;
  final String cashierName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final basketState = ref.watch(basketViewModelProvider);

    // Show a snackbar on transient errors.
    ref.listen(basketViewModelProvider, (prev, next) {
      if (next is BasketStateError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.message),
            backgroundColor: const Color(0xFFD9534F),
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Basket — $cashierName : $cashierId'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded),
            tooltip: 'Clear basket',
            onPressed: () {
              ref.read(basketViewModelProvider.notifier).clearBasket();
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () {
              ref.read(basketViewModelProvider.notifier).clearBasket();
              ref.read(authViewModelProvider.notifier).logout();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddItemDialog(context),
        backgroundColor: const Color(0xFF00897B),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: basketState.when(
        empty: () => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.checkroom_rounded,
                  size: 64, color: Color(0xFFCCD0D9)),
              SizedBox(height: 12),
              Text('Basket is empty',
                  style: TextStyle(color: Color(0xFF9A9BAF), fontSize: 16)),
              SizedBox(height: 4),
              Text('Tap + to scan a garment',
                  style: TextStyle(color: Color(0xFFB0B3C5), fontSize: 13)),
            ],
          ),
        ),
        active: (lines, subtotal, totalVat, grandTotal, itemCount) {
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  itemCount: lines.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return _BasketLineCard(
                      line: lines[index],
                      onDelete: () {
                        ref
                            .read(basketViewModelProvider.notifier)
                            .removeLine(index);
                      },
                    );
                  },
                ),
              ),
              _TotalsBar(
                subtotal: subtotal,
                totalVat: totalVat,
                grandTotal: grandTotal,
                itemCount: itemCount,
                onCheckout: () {
                  ref
                      .read(basketViewModelProvider.notifier)
                      .checkout(cashierId: cashierId);
                },
              ),
            ],
          );
        },
        checkedOut: (grandTotal, itemCount) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle_outline_rounded,
                    size: 72, color: Color(0xFF00897B)),
                const SizedBox(height: 16),
                Text('Transaction Complete',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1B3A4B),
                        )),
                const SizedBox(height: 8),
                Text(
                  '$itemCount item${itemCount > 1 ? 's' : ''} — '
                  'R ${grandTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                      color: Color(0xFF9A9BAF), fontSize: 15),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    ref
                        .read(basketViewModelProvider.notifier)
                        .newTransaction();
                  },
                  icon: const Icon(Icons.receipt_long_rounded, size: 18),
                  label: const Text('New Transaction'),
                ),
              ],
            ),
          );
        },
        error: (message, lines) {
          if (lines.isEmpty) {
            return const Center(
              child: Text('Basket is empty',
                  style: TextStyle(color: Color(0xFF9A9BAF))),
            );
          }

          double subtotal = 0;
          double totalVat = 0;
          int itemCount = 0;
          for (final l in lines) {
            final lt = l.unitPrice * l.quantity;
            subtotal += lt;
            totalVat += lt * l.vatRate;
            itemCount += l.quantity;
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  itemCount: lines.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return _BasketLineCard(
                      line: lines[index],
                      onDelete: () {
                        ref
                            .read(basketViewModelProvider.notifier)
                            .removeLine(index);
                      },
                    );
                  },
                ),
              ),
              _TotalsBar(
                subtotal: subtotal,
                totalVat: totalVat,
                grandTotal: subtotal + totalVat,
                itemCount: itemCount,
                onCheckout: () {
                  ref
                      .read(basketViewModelProvider.notifier)
                      .checkout(cashierId: cashierId);
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddItemDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const _AddItemDialog(),
    );
  }
}

// ── Basket Line Card (clothing) ───────────────────────────────────

class _BasketLineCard extends StatelessWidget {
  const _BasketLineCard({required this.line, required this.onDelete});

  final BasketLine line;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final lineInclVat = line.lineTotalInclVat;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── SKU badge ───────────────────────────────
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2F1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              line.sku,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF00897B),
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // ── Details ─────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(line.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xFF1B3A4B))),
                const SizedBox(height: 3),
                Text(
                  '${line.colour} · Size ${line.size}',
                  style: const TextStyle(
                      color: Color(0xFF9A9BAF), fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  'R ${line.unitPrice.toStringAsFixed(2)} × ${line.quantity}',
                  style: const TextStyle(
                      color: Color(0xFFB0B3C5), fontSize: 11),
                ),
              ],
            ),
          ),

          // ── Line total ──────────────────────────────
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'R ${lineInclVat.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Color(0xFF1B3A4B)),
              ),
              const SizedBox(height: 2),
              Text(
                'incl. VAT',
                style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
              ),
            ],
          ),
          const SizedBox(width: 8),

          // ── Delete button ───────────────────────────
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 18),
            color: const Color(0xFFD9534F),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
        ],
      ),
    );
  }
}

// ── Totals Bar ────────────────────────────────────────────────────

class _TotalsBar extends StatelessWidget {
  const _TotalsBar({
    required this.subtotal,
    required this.totalVat,
    required this.grandTotal,
    required this.itemCount,
    required this.onCheckout,
  });

  final double subtotal;
  final double totalVat;
  final double grandTotal;
  final int itemCount;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal',
                  style: TextStyle(color: Color(0xFF9A9BAF), fontSize: 13)),
              Text('R ${subtotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('VAT',
                  style: TextStyle(color: Color(0xFF9A9BAF), fontSize: 13)),
              Text('R ${totalVat.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 13)),
            ],
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total ($itemCount item${itemCount > 1 ? 's' : ''})',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xFF1B3A4B))),
              Text('R ${grandTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xFF1B3A4B))),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: onCheckout,
              icon: const Icon(Icons.payment_rounded, size: 20),
              label: const Text('Checkout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00897B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Add Item Dialog ───────────────────────────────────────────────

class _AddItemDialog extends ConsumerStatefulWidget {
  const _AddItemDialog();

  @override
  ConsumerState<_AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends ConsumerState<_AddItemDialog> {
  final _skuController = TextEditingController();

  @override
  void dispose() {
    _skuController.dispose();
    super.dispose();
  }

  void _onAdd() {
    final sku = _skuController.text.trim();
    if (sku.isEmpty) return;

    ref.read(basketViewModelProvider.notifier).addItem(sku);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Scan Item'),
      content: TextField(
        controller: _skuController,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'SKU / Barcode',
          hintText: 'e.g. 01, 02, 03...',
        ),
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _onAdd(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _onAdd,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00897B),
          ),
          child: const Text('Add'),
        ),
      ],
    );
  }
}
