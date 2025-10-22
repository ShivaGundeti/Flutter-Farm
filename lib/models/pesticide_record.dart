class PesticideRecord {
  int? id;
  String cropName;
  String pesticideName;
  DateTime applicationDate;
  double quantity;
  String unit;
  String area;
  String notes;

  PesticideRecord({
    this.id,
    required this.cropName,
    required this.pesticideName,
    required this.applicationDate,
    required this.quantity,
    required this.unit,
    required this.area,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cropName': cropName,
      'pesticideName': pesticideName,
      'applicationDate': applicationDate.millisecondsSinceEpoch,
      'quantity': quantity,
      'unit': unit,
      'area': area,
      'notes': notes,
    };
  }

  factory PesticideRecord.fromMap(Map<String, dynamic> map) {
    return PesticideRecord(
      id: map['id'],
      cropName: map['cropName'],
      pesticideName: map['pesticideName'],
      applicationDate: DateTime.fromMillisecondsSinceEpoch(map['applicationDate']),
      quantity: map['quantity'],
      unit: map['unit'],
      area: map['area'],
      notes: map['notes'],
    );
  }
}