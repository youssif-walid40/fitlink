import 'package:flutter/material.dart';
import 'common.dart';

/// Opens the simulated card checkout sheet. Returns `true` if paid, `false` if dismissed.
Future<bool> showPaymentCheckout(
  BuildContext context, {
  required String title,
  required int price,
}) async {
  final paid = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _PaymentCheckoutSheet(title: title, price: price),
  );
  return paid == true;
}

class _PaymentCheckoutSheet extends StatefulWidget {
  const _PaymentCheckoutSheet({required this.title, required this.price});
  final String title;
  final int price;

  @override
  State<_PaymentCheckoutSheet> createState() => _PaymentCheckoutSheetState();
}

class _PaymentCheckoutSheetState extends State<_PaymentCheckoutSheet> {
  final _form = GlobalKey<FormState>();
  bool _processing = false;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Pay ${egp(widget.price)}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              Text('${widget.title} · simulated checkout'),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: '4242 4242 4242 4242',
                decoration: const InputDecoration(labelText: 'Card number (test)'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    (v ?? '').replaceAll(' ', '').length == 16 ? null : 'Enter 16 digits',
              ),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(
                  child: TextFormField(
                    initialValue: '12/30',
                    decoration: const InputDecoration(labelText: 'MM/YY'),
                    validator: (v) =>
                        RegExp(r'^\d{2}/\d{2}$').hasMatch(v ?? '') ? null : 'MM/YY',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    initialValue: '123',
                    decoration: const InputDecoration(labelText: 'CVC'),
                    validator: (v) =>
                        RegExp(r'^\d{3}$').hasMatch(v ?? '') ? null : '3 digits',
                  ),
                ),
              ]),
              const SizedBox(height: 16),
              BusyButton(
                label: 'Pay now',
                busy: _processing,
                onPressed: () async {
                  if (!_form.currentState!.validate()) return;
                  setState(() => _processing = true);
                  await Future.delayed(const Duration(milliseconds: 1200));
                  if (context.mounted) Navigator.pop(context, true);
                },
              ),
            ],
          ),
        ),
      );
}