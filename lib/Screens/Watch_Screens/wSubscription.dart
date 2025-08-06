import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../Utils/Constants/MyColors.dart';

class WSubScriptionScreen extends StatefulWidget {
  @override
  _WSubScriptionScreenState createState() => _WSubScriptionScreenState();
}

class _WSubScriptionScreenState extends State<WSubScriptionScreen> {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  bool _available = true;
  List<ProductDetails> _products = [];
  List<PurchaseDetails> _purchases = [];

  @override
  void initState() {
    super.initState();
    _initializePurchase();
  }

  Future<void> _initializePurchase() async {
    final bool available = await _inAppPurchase.isAvailable();
    if (!available) {
      setState(() {
        _available = false;
      });
      return;
    }


    // final ProductDetailsResponse response = ProductDetailsResponse(
    //   productDetails: [
    //     ProductDetails(
    //       id: 'producd1',
    //       title: 'Monthly Premium Feature',
    //       description: 'Unlock premium feature',
    //       price: '\$29.99',
    //       rawPrice: 4.99,
    //       currencyCode: 'USD',
    //     ),
    //     ProductDetails(
    //       id: 'product2',
    //       title: 'Yearly Premium Feature',
    //       description: 'Get extra content',
    //       price: '\$100.99',
    //       rawPrice: 2.99,
    //       currencyCode: 'USD',
    //     ),
    //   ],
    //   notFoundIDs: [],
    //   error: null,
    // );
    //
    const Set<String> _kIds = {'com.monthly.premium_access'};
    // // for fetching product from PlayStrore or App Store
    final ProductDetailsResponse response =
    await _inAppPurchase.queryProductDetails(_kIds);


    if (response.error != null) {
      print('Error querying product details: ${response.error}');
      return;
    }

    if (response.notFoundIDs.isNotEmpty) {
      print('Products not found: ${response.notFoundIDs}');
    }

    setState(() {
      _products = response.productDetails;
    });

    print('Fetched products: ${_products.map((product) => product.id).toList()}');
  }

  void _buyProduct(ProductDetails productDetails) {
    final PurchaseParam purchaseParam = PurchaseParam(productDetails: productDetails);
    _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam).catchError((e) {
      print('Error during purchase: $e');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      // appBar: AppBar(
      //   backgroundColor: Colors.black,
      //   foregroundColor: Colors.white,
      //   elevation: 0,
      //   title: Text('Subscription'),
      // ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(gradient: Mycolors.backgroundGradient),
        child: _available
            ? _buildProductList()
            : Center(child: Text('Purchase Not available',style: TextStyle(color: Colors.white),)),
      ),
    );
  }

  Widget _buildProductList() {
    return _products.isNotEmpty
        ? ListView.builder(
      shrinkWrap: true,
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final product = _products[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 4),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
            width: MediaQuery.of(context).size.width,
            height: 60,
            decoration: BoxDecoration(
                border: Border.all(width: 1,color: Colors.white38),
                borderRadius: BorderRadius.circular(6)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title,style: TextStyle(color: Colors.white),),
                    Text(product.description,style: TextStyle(color: Colors.white70),)
                  ],
                ),
                ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.white70)
                    ),
                    onPressed: () => _buyProduct(product), child: Text(product.price,style: TextStyle(color: Colors.black),))
              ],
            ),
          ),
        );
      },
    )
        : Center(child: Text('No products available'));
  }
}
