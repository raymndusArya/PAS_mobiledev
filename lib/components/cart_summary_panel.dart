import 'package:flutter/material.dart';
import 'package:pas_mobiledev/components/custom_button.dart';
import 'package:pas_mobiledev/components/summary_row.dart';
import 'package:pas_mobiledev/utils/currency.dart';

class CartSummaryPanel extends StatelessWidget {
  final int subtotal;
  final int diskon;
  final String? kodeDiskon;
  final double ppn;
  final double total;
  final VoidCallback onCheckout;

  const CartSummaryPanel({
    super.key,
    required this.subtotal,
    this.diskon = 0,
    this.kodeDiskon,
    required this.ppn,
    required this.total,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF232323),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SummaryRow(label: 'Subtotal', value: formatRupiah(subtotal)),
            if (diskon > 0) ...[
              const SizedBox(height: 8),
              SummaryRow(
                label: kodeDiskon == null ? 'Diskon' : 'Diskon ($kodeDiskon)',
                value: '-${formatRupiah(diskon)}',
                valueColor: Colors.greenAccent,
              ),
            ],
            const SizedBox(height: 8),
            SummaryRow(label: 'PPN (5%)', value: formatRupiah(ppn)),
            const Divider(color: Colors.white24, height: 24),
            SummaryRow(
              label: 'Total',
              value: formatRupiah(total),
              isTotal: true,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: CustomButton(myText: 'Checkout', onPressed: onCheckout),
            ),
          ],
        ),
      ),
    );
  }
}
