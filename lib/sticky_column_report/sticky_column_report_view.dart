import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reports/services/services.dart';
import 'package:reports/sticky_column_report/scroll_sync_manager.dart';
import 'package:reports/sticky_column_report/sticky_column_report_controller.dart';
import 'package:reports/sticky_column_report/sticky_column_report_model.dart';

class StickyColumnReportView extends StatefulWidget {
  const StickyColumnReportView({super.key});

  @override
  State<StickyColumnReportView> createState() => _StickyColumnReportViewState();
}

class _StickyColumnReportViewState extends State<StickyColumnReportView> {
  final StickyColumnReportController controller = Get.put(StickyColumnReportController());

  final ScrollSyncManager _scrollSyncManager = ScrollSyncManager();
  late final ScrollController _headerScrollController;

  @override
  void initState() {
    super.initState();
    _headerScrollController = ScrollController(initialScrollOffset: _scrollSyncManager.initialOffset);
    _scrollSyncManager.register(_headerScrollController);
  }

  @override
  void dispose() {
    _scrollSyncManager.unregister(_headerScrollController);
    _headerScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Sticky Column Report",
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
                      offset: const Offset(0, 4)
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
                children: [
                  // HEADER ROW
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 5.w),
                    decoration: BoxDecoration(
                        color: mainColor.withValues(alpha: 0.7),
                        border: Border.all(color: Colors.grey.shade400, width: 1.h)
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Fixed Header Left
                          SizedBox(
                            width: 140.w,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _cell("ID", width: 40.w, isHeader: true),
                                _cell("Name", width: 100.w, isHeader: true),
                              ],
                            ),
                          ),
                          // Scrollable Header Right
                          Expanded(
                            child: SingleChildScrollView(
                              controller: _headerScrollController,
                              scrollDirection: Axis.horizontal,
                              physics: const ClampingScrollPhysics(),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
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
                            syncManager: _scrollSyncManager,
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

/// 3. Dynamic Recycled Data Row Component
class StickyColumnReportDataRow extends StatefulWidget {
  final StickyColumnReportModel item;
  final int index;
  final ScrollSyncManager syncManager;

  const StickyColumnReportDataRow({
    super.key,
    required this.item,
    required this.index,
    required this.syncManager,
  });

  @override
  State<StickyColumnReportDataRow> createState() => _SimpleReportDataRowState();
}

class _SimpleReportDataRowState extends State<StickyColumnReportDataRow> {
  late ScrollController _rowScrollController;

  @override
  void initState() {
    super.initState();
    _rowScrollController = ScrollController(initialScrollOffset: widget.syncManager.initialOffset);
    widget.syncManager.register(_rowScrollController);
  }

  @override
  void dispose() {
    widget.syncManager.unregister(_rowScrollController);
    _rowScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showInToast(title: widget.item.name.toString(), message: widget.item.address.toString(), right: true),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w),
        decoration: BoxDecoration(
            color: widget.index.isEven ? Colors.grey.withValues(alpha: 0.1) : mainColor.withValues(alpha: 0.1),
            border: Border(
              left: BorderSide(color: Colors.grey.shade400, width: 1.h),
              right: BorderSide(color: Colors.grey.shade400, width: 1.h),
              bottom: BorderSide(color: Colors.grey.shade400, width: 1.h),
            )
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Fixed Left Section
              SizedBox(
                width: 140.w,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _cell(widget.item.id, width: 40.w),
                    _cell(widget.item.name, width: 100.w),
                  ],
                ),
              ),

              // Scrollable Right Section (Synced horizontally)
              Expanded(
                child: SingleChildScrollView(
                  controller: _rowScrollController,
                  scrollDirection: Axis.horizontal,
                  physics: const ClampingScrollPhysics(),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _cell(widget.item.address, width: 150.w),
                      _cell(widget.item.phone, width: 130.w),
                      _cell(widget.item.email, width: 180.w),
                      _cell(
                        widget.item.status,
                        width: 100.w,
                        color: widget.item.status == "Active" ? Colors.green : Colors.orange,
                      ),
                      _cell(widget.item.date, width: 120.w),
                      _cell(widget.item.dept, width: 120.w),
                      _cell(widget.item.role, width: 100.w),
                      _cell("\$${widget.item.salary.toStringAsFixed(0)}", width: 100.w,alignment: Alignment.centerRight),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 4. Shared Cell Builder Function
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