class FixedWidthLargeReportModel {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String email;
  final String status;
  final String date;
  final String dept;
  final String role;
  final double salary; // Changed to double for rapid processing/sorting

  const FixedWidthLargeReportModel({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
    required this.status,
    required this.date,
    required this.dept,
    required this.role,
    required this.salary,
  });

  /// Factory constructor to parse JSON seamlessly and safely with fallbacks
  factory FixedWidthLargeReportModel.fromJson(Map<String, dynamic> json) {
    return FixedWidthLargeReportModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      dept: json['dept']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      salary: double.tryParse(json['salary']?.toString() ?? '0') ?? 0.0,
    );
  }
}