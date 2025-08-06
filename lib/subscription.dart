import 'dart:developer';

import 'package:flutter/material.dart';

import '../utils/subscription_utils.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  _SubscriptionScreenState createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final SubscriptionUtils _subscriptionUtils = SubscriptionUtils();
  String? _selectedProductId;
  bool _freeTrialEnabled = true;

  @override
  void initState() {
    super.initState();
    _subscriptionUtils.initializePurchase(() => setState(() {}));
    _subscriptionUtils.listenToPurchaseUpdates(() => setState(() {}));
    _selectedProductId = "com.monthly.premium_access";
  }

  @override
  void dispose() {
    _subscriptionUtils.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("Coming here");
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Subscription'),
        actions: [
          TextButton(
            onPressed: _subscriptionUtils.restorePurchases,
            child: const Text('Restore', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [
              Colors.blue.shade900,
              Colors.black,
            ],
            stops: const [0.1, 1.0],
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        child: _subscriptionUtils.isLoadingProducts
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white))
            : _subscriptionUtils.available
                ? Column(
                    children: [
                      Expanded(child: _buildProductList()),
                      const SizedBox(height: 8),
                      _buildFreeTrialToggle(),
                      const SizedBox(height: 18),
                      _buildGetStartedButton(),
                      const SizedBox(height: 18),
                      _buildTermsText(),
                    ],
                  )
                : const Center(
                    child: Text('Purchases not available',
                        style: TextStyle(color: Colors.white))),
      ),
    );
  }

  Widget _buildProductList() {
    // Order manually: Monthly first, Annual second
    final monthlyProduct = _subscriptionUtils.products.firstWhere(
      (p) => p.id.toLowerCase().contains('month'),
    );
    final annualProduct = _subscriptionUtils.products.firstWhere(
      (p) => p.id.toLowerCase().contains('year'),
    );

    final productsOrdered = [
      if (monthlyProduct != null) monthlyProduct,
      if (annualProduct != null) annualProduct,
    ];

    if (productsOrdered.isEmpty) {
      return const Center(
        child: Text('No subscriptions available',
            style: TextStyle(color: Colors.white)),
      );
    }

    return ListView.builder(
      itemCount: productsOrdered.length,
      itemBuilder: (context, index) {
        final product = productsOrdered[index];

        // Log product details
        debugPrint('--- Subscription Product Details ---');
        debugPrint('ID: ${product.id}');
        debugPrint('Title: ${product.title}');
        debugPrint('Description: ${product.description}');
        debugPrint('Price: ${product.price}');
        debugPrint('Currency Code: ${product.currencyCode}');
        debugPrint('-------------------------------------');

        final isSelected = _selectedProductId == product.id;
        final isPurchasing =
            _subscriptionUtils.isPurchasing[product.id] ?? false;

        // Extract numeric price value (replace currency symbol, commas)
        final priceValue =
            double.tryParse(product.price.replaceAll(RegExp(r'[^\d.]'), '')) ??
                0.0;

        final isAnnual = product.id.toLowerCase().contains('year');
        final planType = isAnnual ? 'Annual Plan' : 'Monthly Plan';

        final weeks = isAnnual ? 52 : 4;
        final weeklyRate = priceValue / weeks;

        final billedText = isAnnual
            ? 'Billed annually at ${product.price}'
            : 'Billed monthly at ${product.price}';
        final currencySymbol = product.price
            .replaceAll(RegExp(r'[\d.,\s]'), ''); // crude way to get symbol

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedProductId = product.id;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 0.9,
                colors: [
                  Colors.blue.shade900,
                  Colors.black,
                ],
                stops: const [0.1, 1.0],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.teal : Colors.white24,
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: isSelected,
                  onChanged: (_) {
                    setState(() {
                      _selectedProductId = product.id;
                    });
                  },
                  checkColor: Colors.white,
                  activeColor: Colors.teal,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(planType,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                          '${currencySymbol}${weeklyRate.toStringAsFixed(2)} / week',
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontStyle: FontStyle.italic)),
                      const SizedBox(height: 2),
                      Text(billedText,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  //☑ ◯
                  isSelected ? '(Selected)' : '(Not selected)',
                  style: const TextStyle(
                    color: Colors.tealAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFreeTrialToggle() {
    return Row(
      children: [
        Switch(
          value: _freeTrialEnabled,
          onChanged: (val) {
            setState(() {
              _freeTrialEnabled = val;
            });
          },
          activeColor: Colors.purple,
        ),
        const SizedBox(width: 8),
        const Text(
          'Enable 3-day free trial',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildGetStartedButton() {
    final bool canProceed = _selectedProductId != null;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: canProceed
            ? () {
                // Trigger purchase with selected product and free trial setting
                final product = _subscriptionUtils.products.firstWhere(
                  (p) => p.id == _selectedProductId,
                );
                if (product != null) {
                  _subscriptionUtils.buySubscription(
                      product, context, () => setState(() {}));
                  // You can pass _freeTrialEnabled to your purchase logic if supported
                }
              }
            : null,
        child: const Text(
          'Get started',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildTermsText() {
    return const Text(
      'Terms of Use & Privacy Policy',
      style: TextStyle(
        color: Colors.white54,
        fontSize: 14,
        fontStyle: FontStyle.italic,
      ),
      textAlign: TextAlign.center,
    );
  }
}
