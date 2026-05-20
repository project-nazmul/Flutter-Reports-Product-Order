import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reports/fixed_width_large_report/fixed_width_large_report_controller.dart';
import 'package:reports/fixed_width_large_report/fixed_width_large_report_model.dart';
import 'package:reports/services/services.dart';

class FixedWidthLargeReportView extends StatelessWidget {
  FixedWidthLargeReportView({super.key});

  final FixedWidthLargeReportController controller = Get.put(FixedWidthLargeReportController());

  // Sum of columns (1140.w) + 10.w for left & right margins = 1150.w total width
  final double _totalTableWidth = 1152.w;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Fixed Width Large Report",
          style: TextStyle(color: Colors.white, fontSize: 18.sp),
        ),
        backgroundColor: mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20.r),
            bottomRight: Radius.circular(20.r),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Search Bar Section ---
            Container(
              height: 50.h,
              margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4))
                ],
              ),
              child: TextFormField(
                controller: controller.searchController,
                onChanged: controller.runFilter,
                decoration: InputDecoration(
                  hintText: "Search name or address...",
                  prefixIcon: Icon(Icons.search, color: mainColor, size: 22.r),
                  suffixIcon: Obx(() => controller.searchText.value.isNotEmpty
                      ? IconButton(
                    icon: Icon(Icons.clear, color: Colors.grey, size: 20.r),
                    onPressed: controller.clearSearch,
                  )
                      : const SizedBox.shrink()),
                  border: InputBorder.none,
                ),
              ),
            ),

            // --- Table Area ---
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: SizedBox(
                  width: _totalTableWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // HEADER ROW
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                            color: mainColor.withValues(alpha: 0.7),
                            border: Border.all(color: Colors.grey.shade400, width: 1.h)),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _cell("ID", width: 40.w, isHeader: true),
                              _cell("Name", width: 100.w, isHeader: true),
                              _cell("Address", width: 150.w, isHeader: true),
                              _cell("Phone", width: 130.w, isHeader: true),
                              _cell("Email", width: 180.w, isHeader: true),
                              _cell("Status", width: 100.w, isHeader: true),
                              _cell("Date", width: 120.w, isHeader: true),
                              _cell("Dept", width: 120.w, isHeader: true),
                              _cell("Role", width: 100.w, isHeader: true),
                              _cell("Salary", width: 100.w, isHeader: true),
                            ],
                          ),
                        ),
                      ),

                      // LIST DATA
                      Expanded(
                        child: Obx(() {
                          final listData = controller.filteredData;
                          if (listData.isEmpty) {
                            return Center(
                              child: Text(
                                "No records found.",
                                style: TextStyle(fontSize: 15.sp, color: Colors.grey),
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            physics: const BouncingScrollPhysics(),
                            itemCount: listData.length,
                            itemBuilder: (context, index) {
                              return StickyColumnReportDataRow(
                                key: ValueKey(listData[index].id),
                                item: listData[index],
                                index: index,
                              );
                            },
                          );
                        }),
                      ),
                    ],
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

/// Dynamic Recycled Data Row Component
class StickyColumnReportDataRow extends StatelessWidget {
  final FixedWidthLargeReportModel item;
  final int index;

  const StickyColumnReportDataRow({
    super.key,
    required this.item,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showInToast(
          title: item.name.toString(), message: item.address.toString(), right: true),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w),
        decoration: BoxDecoration(
            color: index.isEven
                ? Colors.grey.withValues(alpha: 0.1)
                : mainColor.withValues(alpha: 0.1),
            border: Border(
              left: BorderSide(color: Colors.grey.shade400, width: 1.h),
              right: BorderSide(color: Colors.grey.shade400, width: 1.h),
              bottom: BorderSide(color: Colors.grey.shade400, width: 1.h),
            )),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _cell(item.id, width: 40.w),
              _cell(item.name, width: 100.w),
              _cell(item.address, width: 150.w),
              _cell(item.phone, width: 130.w),
              _cell(item.email, width: 180.w),
              _cell(
                item.status,
                width: 100.w,
                color: item.status == "Active" ? Colors.green : Colors.orange,
              ),
              _cell(item.date, width: 120.w),
              _cell(item.dept, width: 120.w),
              _cell(item.role, width: 100.w),
              _cell("\$${item.salary.toStringAsFixed(0)}", width: 100.w,alignment: Alignment.centerRight),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shared Cell Builder Function
Widget _cell(
    String text, {
      required double width,
      bool isHeader = false,
      Color? color,
      AlignmentGeometry? alignment
    }) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
    alignment: alignment,
    decoration: BoxDecoration(
      border: Border(right: BorderSide(color: Colors.grey.shade400, width: 0.5.w)),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 12.sp,
        fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        color: color ?? (isHeader ? Colors.white : Colors.black87),
      ),
    ),
  );
}