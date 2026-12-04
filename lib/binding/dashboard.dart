class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int RuanganTersedia;

  DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.RuanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalUser: json['total_user'] ?? 0,
      totalRuangan: json['total_ruangan'] ?? 0,
      totalBooking: json['total_booking'] ?? 0,
      RuanganTersedia: json['ruangan_tersedia'] ?? 0,
    );
  }
}
