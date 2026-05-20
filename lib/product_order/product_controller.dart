import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reports/product_order/product_model.dart';

class ProductController extends GetxController {
  var allProducts = <ProductModel>[].obs;
  var displayProducts = <ProductModel>[].obs;

  final searchController = TextEditingController();
  var isShowingSelectedOnly = false.obs;
  var showSummary = false.obs;
  var isSearchEmpty = true.obs;

  // Real-time totals state
  var teamTotals = <String, double>{
    'Team A': 0.0,
    'Team B': 0.0,
    'Special C': 0.0,
    'Special D': 0.0,
    'Special E': 0.0,
  }.obs;
  var grandTotal = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _generateDummyData();
  }

  @override
  void onClose() {
    searchController.dispose();
    for (var p in allProducts) {
      p.dispose();
    }
    super.onClose();
  }

  // 1. Generate 500 demo items
  void _generateDummyData() {
    final groups = ['Team A', 'Team B', 'Special C', 'Special D', 'Special E'];
    final groupColors = {
      'Team A': Colors.blue.shade500,
      'Team B': Colors.pink.shade500,
      'Special C': Colors.green.shade500,
      'Special D': Colors.purple.shade500,
      'Special E': Colors.orange.shade500,
    };
    final random = Random();

    List<ProductModel> temp = [];
    for (int i = 1; i <= 5000; i++) {
      String group = groups[random.nextInt(groups.length)];
      temp.add(ProductModel(
        id: i,
        name: 'Demo Product $i Vet ${random.nextInt(500) + 10}ml',
        tpVat: double.parse(((random.nextDouble() * 1500) + 20).toStringAsFixed(2)),
        packSize: '1X${random.nextInt(10) + 1}',
        bonus: 'Bonus 1 Out of 10 and discount 0',
        group: group,
        groupColor: groupColors[group]!,
      ));
    }
    allProducts.value = temp;
    displayProducts.value = temp;
  }

  // 2. Search & Filter Logic
  void filterByName(String query) {
    isSearchEmpty.value = query.isEmpty; // Update the state based on text
    _applyFilters();
  }

  void clearSearch() {
    searchController.clear();
    isSearchEmpty.value = true; // Reset the state when cleared
    _applyFilters();
  }
  void toggleShowSelectedOnly(bool showSelected) {
    isShowingSelectedOnly.value = showSelected;
    _applyFilters();
  }

  void _applyFilters() {
    String query = searchController.text.toLowerCase();
    var filtered = allProducts.where((p) {
      bool matchesQuery = p.name.toLowerCase().contains(query);
      bool matchesSelection = isShowingSelectedOnly.value ? p.quantity.value > 0 : true;
      return matchesQuery && matchesSelection;
    }).toList();

    displayProducts.value = filtered;
  }

  // 3. Update Quantities
  void updateQuantity(ProductModel product, String val) {
    product.quantity.value = int.tryParse(val) ?? 0;
    if (showSummary.value) {
      calculateTotals(); // Dynamically update summary if it's currently open
    }
  }

  // 4. Calculator Function
  void calculateTotals() {
    double gTotal = 0.0;
    Map<String, double> tTotals = {
      'Team A': 0.0,
      'Team B': 0.0,
      'Special C': 0.0,
      'Special D': 0.0,
      'Special E': 0.0,
    };

    for (var p in allProducts) {
      if (p.quantity.value > 0) {
        double lineTotal = p.quantity.value * p.tpVat;
        tTotals[p.group] = (tTotals[p.group] ?? 0.0) + lineTotal;
        gTotal += lineTotal;
      }
    }
    teamTotals.value = tTotals;
    grandTotal.value = gTotal;
    showSummary.value = true;
  }

  // 5. Submit & Print Logic
  void printOrder() {
    var selected = allProducts.where((p) => p.quantity.value > 0).toList();
    print('====== ORDER SUMMARY ======');
    double gTotal = 0.0;
    for (var p in selected) {
      double lineTotal = p.quantity.value * p.tpVat;
      print('${p.name} | Qty: ${p.quantity.value} | Total: $lineTotal');


      gTotal += lineTotal;
    }
    grandTotal.value = gTotal;
    print('Grand Total: ${grandTotal.value.toStringAsFixed(2)}');
    print('===========================');

    Get.snackbar(
      'Order Processed',
      'Sent ${selected.length} items. Check terminal console.',
      backgroundColor: Colors.teal.shade700,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }

  // 6. Modal Bottom Sheet
  void openModalBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        padding: EdgeInsets.all(16.r),
        height: 350.h,
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.cancel, color: Colors.red, size: 28.r),
                  onPressed: () => Get.back(),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Offers & Details',
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                // Keeping this matching the width footprint of the IconButton (48px standard) dynamically
                SizedBox(width: 48.w),
              ],
            ),
            Divider(thickness: 1.h),
            Expanded(
              child: ListView.builder(
                itemCount: 15,
                itemBuilder: (ctx, idx) => ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  leading: Icon(Icons.card_giftcard, color: Colors.amber, size: 24.r),
                  title: Text(
                    'Offer / Policy Details ${idx + 1}',
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    'Get extra 7% of sale value >= 3500',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}