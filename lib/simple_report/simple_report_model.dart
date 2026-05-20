class SimpleReportModel {
  final String id;
  final String name;
  final String address;
  final String phone;

  const SimpleReportModel({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
  });

  /// Factory constructor to parse JSON seamlessly and safely with fallbacks
  factory SimpleReportModel.fromJson(Map<String, dynamic> json) {
    return SimpleReportModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
    );
  }
}