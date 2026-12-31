import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/services/order_repository.dart';
import 'package:forme/views/checkout/success_view.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  static const labels = {'name': 'Full name', 'phone': 'Phone number', 'city': 'City', 'street': 'Street address'};

  final repository = OrderRepository();
  final formKey = GlobalKey<FormState>();
  late final address = {for (final key in labels.keys) key: '${repository.address[key] ?? ''}'};
  bool loading = false;

  Future<void> confirm() async {
    if (!formKey.currentState!.validate()) return;
    final shop = context.read<ShopCubit>();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => loading = true);
    try {
      await repository.placeOrder(address);
      shop.load();
      navigator.pushReplacement(MaterialPageRoute(builder: (_) => const SuccessView()));
    } catch (error) {
      debugPrint('$error');
      messenger.showSnackBar(const SnackBar(content: Text('Could not place your order. Please try again.')));
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Delivery address', style: shopText(20)),
                    for (final (i, entry) in labels.entries.indexed)
                      FadeIn(
                        index: i,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: TextFormField(
                            initialValue: address[entry.key],
                            decoration: InputDecoration(hintText: entry.value),
                            keyboardType: entry.key == 'phone' ? TextInputType.phone : null,
                            onChanged: (value) => address[entry.key] = value.trim(),
                            validator: (value) => (value ?? '').trim().isEmpty ? 'Required' : null,
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                    Text('Payment', style: shopText(20)),
                    const ListTile(leading: Icon(Icons.payments_outlined), title: Text('Cash on delivery'), trailing: Icon(Icons.check_circle)),
                    const ListTile(enabled: false, leading: Icon(Icons.credit_card), title: Text('Card'), subtitle: Text('Coming soon')),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: loading ? null : confirm,
                      child: loading
                          ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text('Confirm order · \$${context.read<ShopCubit>().state.total}'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
