import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reports/product_order/product_controller.dart';
import 'package:reports/product_order/product_model.dart';
import 'package:reports/services/services.dart';

class ProductView extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9), // Light background color from screenshot
      resizeToAvoidBottomInset: true,
      extendBody: true, // Allows list to scroll behind floating bottom nav
      appBar: AppBar(
        backgroundColor: mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20.r),
            bottomRight: Radius.circular(20.r),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Product Order",
              style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 3.h),
            Text(
              "Input product order quantity",
              style: TextStyle(color: Colors.white70, fontSize: 11.sp),
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54, width: 1.5),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: IconButton(
              icon: Icon(Icons.assignment_outlined, size: 20.r, color: Colors.white),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: controller.openModalBottomSheet,
            ),
          )
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopControls(),
            _buildListHeader(),
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  padding: EdgeInsets.only(top: 5.h, bottom: 105.h), // Padding for floating bottom bar
                  itemCount: controller.displayProducts.length,
                  itemBuilder: (context, index) {
                    return _buildProductItem(controller.displayProducts[index], index + 1);
                  },
                );
              }),
            ),
            _buildSummarySection(context),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildTopControls() {
    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 6.h),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: TextFormField(
              controller: controller.searchController,
              onChanged: controller.filterByName,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: mainColor, size: 22.r),
                suffixIcon: Obx(() {
                  return controller.isSearchEmpty.value
                      ? const SizedBox.shrink()
                      : IconButton(
                    icon: Icon(Icons.clear, color: Colors.redAccent, size: 20.r),
                    onPressed: controller.clearSearch,
                  );
                }),
                hintText: 'Search for Product...',
              ),
            ),
          ),
          SizedBox(width: 12.w),

          // Add (+) Button
          GestureDetector(
            onTap: () => controller.toggleShowSelectedOnly(true),
            child: Container(
              height: 50.h,
              width: 50.h,
              decoration: BoxDecoration(
                color: mainColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: mainColor.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: Icon(Icons.add, color: Colors.white, size: 24.r),
            ),
          ),
          SizedBox(width: 5.w),

          // Remove (-) Button
          GestureDetector(
            onTap: () => controller.toggleShowSelectedOnly(false),
            child: Container(
              height: 50.h,
              width: 50.h,
              decoration: BoxDecoration(
                color: mainColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: mainColor.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: Icon(Icons.remove, color: Colors.white, size: 24.r),
            ),
          ),
          SizedBox(width: 15.w),
        ],
      ),
    );
  }

  Widget _buildListHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      decoration: BoxDecoration(
        color: mainColor.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 37.w, child: Text('SN', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: Colors.white, letterSpacing: -0.3))),
          Expanded(flex: 3, child: Text('Product Name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: Colors.white, letterSpacing: -0.3))),
          Expanded(flex: 1, child: Text('Pack', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: Colors.white, letterSpacing: -0.3), textAlign: TextAlign.center)),
          SizedBox(width: 75.w, child: Text('Quantity', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: Colors.white, letterSpacing: -0.3), textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _buildProductItem(ProductModel product, int index) {
    Color itemColor = product.groupColor;

    return Container(
      margin: EdgeInsets.only(bottom: 5.h, left: 5.w, right: 5.w),
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 5, offset: const Offset(0, 2))],
        border: Border(left: BorderSide(color: itemColor, width: 3.5.w)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // SN Box
          Container(
            width: 25.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: itemColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: itemColor.withValues(alpha: 0.3), width: 0.5),
            ),
            child: Text(
              index.toString(),
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: itemColor),
            ),
          ),
          SizedBox(width: 12.w),

          // Product Details
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(fontWeight: FontWeight.bold, color: mainColor, fontSize: 12.sp, letterSpacing: -0.4),
                ),
                SizedBox(height: 3.h),
                Text(
                  '(TP+VAT) : ${product.tpVat}',
                  style: TextStyle(color: Colors.indigo.shade600, fontSize: 11.sp, letterSpacing: -0.4),
                ),
                SizedBox(height: 2.h),
                Text(
                  product.bonus,
                  style: TextStyle(color: Colors.purple.shade600, fontSize: 10.sp, letterSpacing: -0.2),
                ),
                SizedBox(height: 2.h),
                Text(
                  product.group,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 10.sp, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),

          // Pack Size
          Expanded(
            flex: 1,
            child: Text(
              product.packSize,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),
          SizedBox(width: 5.w),

          // Quantity Input Field
          SizedBox(
            width: 70.w,
            child: Obx(() {
              bool hasValue = product.quantity.value > 0;

              return TextFormField(
                controller: product.textController,
                focusNode: product.focusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 13.sp,
                ),
                decoration: InputDecoration(
                  hintText: product.focusNode.hasFocus ? 'Quant' : '',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 11.sp),
                  filled: true,
                  fillColor: hasValue ? Colors.orange.shade300 : Colors.white,
                  contentPadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h),
                  isDense: true,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(color: Colors.teal, width: 2.w),
                  ),
                ),
                onChanged: (val) => controller.updateQuantity(product, val),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    return Obx(() {
      if (!controller.showSummary.value) return const SizedBox.shrink();

      return Container(
        margin: EdgeInsets.only(bottom: bottomPadding > 0 ? bottomPadding : 16.h),
        color: mainColor.withValues(alpha: 0.25),
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: controller.teamTotals.keys.map((key) {
                return _buildTeamTotalBox(key, controller.teamTotals[key]!);
              }).toList(),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 5.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(color: Colors.grey.shade400, width: 0.5.w),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Sale Price (TP+VAT):', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5.sp, color: Colors.indigo.shade800,letterSpacing: -0.2)),
                  Text(controller.grandTotal.value.toStringAsFixed(2), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: Colors.pink,letterSpacing: -0.2)),
                ],
              ),
            ),
            SizedBox(height: 80.h), // Extra padding to avoid overlapping with floating bottom nav
          ],
        ),
      );
    });
  }

  Widget _buildTeamTotalBox(String title, double total) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 2.w),
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade400, width: 0.5.w),
            borderRadius: BorderRadius.circular(6.r)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold,letterSpacing: -0.2)),
            SizedBox(height: 2.h),
            Text(total.toStringAsFixed(2), style: TextStyle(fontSize: 10.sp, color: total > 0 ? Colors.red : mainColor, fontWeight: FontWeight.bold,letterSpacing: -0.2)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.only(
          bottom: bottomPadding > 0 ? bottomPadding : 16.h
      ),
      child: Container(
        height: 65.h,
        padding: EdgeInsets.symmetric(horizontal: 30.w,vertical: 5.w),
        decoration: BoxDecoration(
          color: Color(0XFF8EB6B8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Auto Calculate Side
            CircleAvatar(
              backgroundColor: Colors.teal.shade800,
              radius: 24.r,
              child: IconButton(
                icon: Icon(Icons.calculate, color: Colors.white, size: 25.r),
                onPressed: controller.calculateTotals,
              ),
            ),

            // Next / Review Order Pill Button
            GestureDetector(
              onTap: controller.printOrder,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: mainColor,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 16.r,
                      child: Icon(Icons.send, color: mainColor, size: 20.r),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        Text(
                          "Send Order",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}