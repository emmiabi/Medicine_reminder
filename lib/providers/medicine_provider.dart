import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:medicine_reminder/models/medicine_model.dart';
import 'package:medicine_reminder/services/notification_service.dart';
import 'package:uuid/uuid.dart';



class MedicineProvider extends ChangeNotifier {
  final Box _medicineBox = Hive.box('medicines');
  final List<MedicineModel> _medicines = [];

  List<MedicineModel> get medicines => _medicines;

  MedicineProvider() {
    loadMedicines();
  }

  void loadMedicines() {
    _medicines.clear();

    for (var key in _medicineBox.keys) {
      final data = _medicineBox.get(key);
      _medicines.add(MedicineModel.fromMap(data));
    }

    // Sort by time
    _medicines.sort((a, b) {
      if (a.hour == b.hour) {
        return a.minute.compareTo(b.minute);
      }
      return a.hour.compareTo(b.hour);
    });

    notifyListeners();
  }

  // ADD MEDICINE + NOTIFICATION
  void addMedicine({
    required String name,
    required int hour,
    required int minute,
  }) {
    final id = const Uuid().v4();
    final time =
        '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

    final medicine = MedicineModel(
      id: id,
      name: name,
      time: time,
      hour: hour,
      minute: minute,
    );

    _medicineBox.put(id, medicine.toMap());

    NotificationService().scheduleNotification(
      id: id.hashCode,
      title: 'Medicine Reminder',
      body: 'Time to take $name',
      hour: hour,
      minute: minute,
    );

    loadMedicines();
  }

  
  void deleteMedicine(String id) {
    NotificationService().cancelNotification(id.hashCode);
    _medicineBox.delete(id);
    loadMedicines();
  }
}
