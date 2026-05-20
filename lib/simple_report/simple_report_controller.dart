import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reports/simple_report/simple_report_model.dart';

class SimpleReportController extends GetxController {

  // Search logic
  final TextEditingController searchController = TextEditingController();
  final RxString searchText = "".obs;

  // Data lists
  final List<SimpleReportModel> allData = [];
  final RxList<SimpleReportModel> filteredData = <SimpleReportModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
  }

  void _loadMockData() {
    final data = List<SimpleReportModel>.generate(5000, (index) => SimpleReportModel(
      id: "${index + 1}",
      name: "Employee ${index + 1}",
      address: "${100 + index} Main",
      phone: "+1-555-010$index",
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