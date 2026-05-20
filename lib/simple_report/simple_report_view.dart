import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reports/services/services.dart';
import 'package:reports/simple_report/simple_report_controller.dart';
import 'package:reports/simple_report/simple_report_model.dart';

class SimpleReportView extends StatelessWidget {
  SimpleReportView({super.key});

  final SimpleReportController controller = Get.put(SimpleReportController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Simple Report",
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
                    offset: const Offset(0, 4),
                  )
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // HEADER ROW
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 5.w),
                    decoration: BoxDecoration(
                      color: mainColor.withValues(alpha: 0.7),
                      border: Border.all(color: Colors.grey.shade400, width: 1.h),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _cell("ID", flex: 4, isHeader: true),
                          _cell("Name", flex: 10, isHeader: true),
                          _cell("Address", flex: 15, isHeader: true),
                          _cell("Phone", flex: 13, isHeader: true),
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
                          return SimpleReportDataRow(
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
          ],
        ),
      ),
    );
  }
}

/// Dynamic Recycled Data Row Component
class SimpleReportDataRow extends StatelessWidget {
  final SimpleReportModel item;
  final int index;

  const SimpleReportDataRow({
    super.key,
    required this.item,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showInToast(
        title: item.name.toString(),
        message: item.address.toString(),
        right: true,
      ),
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
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _cell(item.id, flex: 4,alignment: Alignment.center),
              _cell(item.name, flex: 10),
              _cell(item.address, flex: 15),
              _cell(item.phone, flex: 13),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shared Cell Builder Function using Expanded to fill screen width
Widget _cell(
    String text, {
      required int flex,
      bool isHeader = false,
      Color? color,
      AlignmentGeometry? alignment
    }) {
  return Expanded(
    flex: flex,
    child: Container(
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
    ),
  );
}