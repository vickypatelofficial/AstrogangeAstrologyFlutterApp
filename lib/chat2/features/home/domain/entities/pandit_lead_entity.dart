class PanditLeadEntity {
  final String id;
  final String pujaType;
  final String pujaMode;
  final String name;
  final String location;
  final String phone;
  final String? email;
  final String isPujaSamagri;
  final String date;
  final String time;
  final String pincode;

  PanditLeadEntity({
    required this.id,
    required this.pujaType,
    required this.pujaMode,
    required this.name,
    required this.location,
    required this.phone,
    this.email,
    required this.isPujaSamagri,
    required this.date,
    required this.time,
    required this.pincode,
  });

  factory PanditLeadEntity.fromJson(Map<String, dynamic> json) {
    return PanditLeadEntity(
      id: json['id'].toString(),
      pujaType: json['puja_type'] ?? "",
      pujaMode: json['puja_mode'] ?? "",
      name: json['name'] ?? "",
      location: json['location'] ?? "",
      phone: json['phone'] ?? "",
      email: json['email'],
      isPujaSamagri: json['is_puja_samagri'] ?? "",
      date: json['date'] ?? "",
      time: json['time'] ?? "",
      pincode: json['pincode'] ?? "",
    );
  }
}
