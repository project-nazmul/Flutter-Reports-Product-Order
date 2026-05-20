import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reports/fixed_width_large_report/fixed_width_large_report_model.dart';

class FixedWidthLargeReportController extends GetxController {

  // Search logic
  final TextEditingController searchController = TextEditingController();
  final RxString searchText = "".obs;

  // Data lists
  final List<FixedWidthLargeReportModel> allData = [];
  final RxList<FixedWidthLargeReportModel> filteredData = <FixedWidthLargeReportModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }

  void _loadMockData() {
    final data = List<FixedWidthLargeReportModel>.generate(5000, (index) => FixedWidthLargeReportModel(
      id: "${index + 1}",
      name: "Employee ${index + 1}",
      address: "${100 + index} Main St, City Alpha",
      phone: "+1-555-010$index",
      email: "user$index@company.com",
      status: index % 3 == 0 ? "Active" : "On Leave",
      date: "2024-05-15",
      dept: index % 2 == 0 ? "IT" : "HR",
      role: "Staff",
      salary: 4000.0 + (index * 10),
    ), growable: true);

    allData.addAll(data);
    filteredData.assignAll(data);
  }

  void runFilter(String query) {
    searchText.value = query;

    if (query.isEmpty) {
      filteredData.assignAll(allData);
      return;
    }

    final cleanQuery = query.trim().toLowerCase();

    final results = allData.where((user) {
      return user.name.toLowerCase().contains(cleanQuery) ||
          user.address.toLowerCase().contains(cleanQuery);
    }).toList();

    filteredData.assignAll(results);
  }

  void clearSearch() {
    searchController.clear();
    runFilter("");
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}