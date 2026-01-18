class MedicineModel {
  final String id;
  final String name;
  final String time;
  final int hour;
  final int minute;

  MedicineModel({
    required this.id,
    required this.name,
    required this.time,
    required this.hour,
    required this.minute,
  });

  // Convert object to Map (for Hive)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'time': time,
      'hour': hour,
      'minute': minute,
    };
  }

  // Convert Map to object
  factory MedicineModel.fromMap(Map<dynamic, dynamic> map) {
    return MedicineModel(
      id: map['id'],
      name: map['name'],
      time: map['time'],
      hour: map['hour'],
      minute: map['minute'],
    );
  }
}
