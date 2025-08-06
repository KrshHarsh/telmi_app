import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionUtils {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool available = false;
  bool isLoadingProducts = true;
  Map<String, bool> isPurchasing = {};
  List<ProductDetails> products = [];
  List<PurchaseDetails> purchases = [];
  late StreamSubscription<List<PurchaseDetails>> subscription;

  static const Set<String> _kSubscriptionIds = {
    'com.monthly.premium_access',
    'com.yearly.premium_access'
  };

  Future<void> initializePurchase(VoidCallback onUpdate) async {
    try {
      available = await _inAppPurchase.isAvailable();
      if (!available) {
        isLoadingProducts = false;
        onUpdate();
        return;
      }

      final response =
          await _inAppPurchase.queryProductDetails(_kSubscriptionIds);
      if (response.error != null) {
        products = [];
        isLoadingProducts = false;
        onUpdate();
        return;
      }

      products = response.productDetails;
      isLoadingProducts = false;
      onUpdate();
    } catch (e) {
      log('Error initializing purchase: $e');
      isLoadingProducts = false;
      onUpdate();
    }
  }

  void listenToPurchaseUpdates(VoidCallback onUpdate) {
    subscription = _inAppPurchase.purchaseStream.listen(
      (List<PurchaseDetails> purchaseDetailsList) {
        for (PurchaseDetails purchaseDetails in purchaseDetailsList) {
          switch (purchaseDetails.status) {
            case PurchaseStatus.pending:
              log('Purchase pending: ${purchaseDetails.productID}');
              break;
            case PurchaseStatus.error:
              log('Purchase error: ${purchaseDetails.error!.message}');
              isPurchasing[purchaseDetails.productID] = false;
              onUpdate();
              break;
            case PurchaseStatus.purchased:
            case PurchaseStatus.restored:
              verifyAndUnlockSubscription(purchaseDetails, onUpdate);
              break;
            case PurchaseStatus.canceled:
              isPurchasing[purchaseDetails.productID] = false;
              onUpdate();
              break;
          }
        }
      },
      onDone: () => subscription.cancel(),
      onError: (error) => log('Purchase stream error: $error'),
    );
  }

  Future<void> verifyAndUnlockSubscription(
      PurchaseDetails purchaseDetails, VoidCallback onUpdate) async {
    try {
      if (purchaseDetails.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchaseDetails);
      }

      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('Users').doc(user.uid).set(
          {'isPremium': true},
          SetOptions(merge: true),
        );
      }

      purchases.add(purchaseDetails);
      isPurchasing[purchaseDetails.productID] = false;
      onUpdate();

      unlockPremiumFeatures();
    } catch (e) {
      log('Error verifying subscription: $e');
      isPurchasing[purchaseDetails.productID] = false;
      onUpdate();
    }
  }

  Future<void> buySubscription(ProductDetails productDetails,
      BuildContext context, VoidCallback onUpdate) async {
    try {
      isPurchasing[productDetails.id] = true;
      onUpdate();

      final pendingPurchases = purchases.where(
          (p) => p.productID == productDetails.id && p.pendingCompletePurchase);
      if (pendingPurchases.isNotEmpty) {
        await _inAppPurchase.completePurchase(pendingPurchases.first);
      }

      final PurchaseParam purchaseParam =
          PurchaseParam(productDetails: productDetails);
      await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      final user = _auth.currentUser;
      if (user != null) {
        log("User ID: ${user.uid}");
        await _firestore.collection('Users').doc(user.uid).set(
          {'isPremium': true},
          SetOptions(merge: true),
        );
      }

      log('Error purchasing: $e');
      isPurchasing[productDetails.id] = false;
      onUpdate();

      if (e.toString().contains('storekit_duplicate_product_object')) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text('Please wait for the previous transaction to complete')),
        );
      }
    }
  }

  Future<void> restorePurchases() async {
    try {
      await _inAppPurchase.restorePurchases();
    } catch (e) {
      log('Error restoring purchases: $e');
    }
  }

  void unlockPremiumFeatures() {
    log('Premium features unlocked!');
  }

  void dispose() {
    subscription.cancel();
  }

  Future<bool> hasActiveSubscription() async {
    List<PurchaseDetails> activePurchases = [];
    final Completer<bool> completer = Completer();

    final StreamSubscription<List<PurchaseDetails>> tempSubscription =
        _inAppPurchase.purchaseStream.listen(
      (List<PurchaseDetails> purchaseDetailsList) {
        activePurchases = purchaseDetailsList.where((purchase) {
          return purchase.status == PurchaseStatus.purchased ||
              purchase.status == PurchaseStatus.restored;
        }).toList();

        if (!completer.isCompleted) {
          completer.complete(activePurchases.isNotEmpty);
        }
      },
      onError: (error) {
        if (!completer.isCompleted) {
          completer.complete(false);
        }
      },
    );

    // Trigger a restore to check for previous purchases
    await _inAppPurchase.restorePurchases();

    // Wait for results
    final result = await completer.future;
    await tempSubscription.cancel();
    return result;
  }

  bool _isSubscriptionActive(PurchaseDetails purchase) {
    return purchase.status == PurchaseStatus.purchased ||
        purchase.status == PurchaseStatus.restored;
  }
}
