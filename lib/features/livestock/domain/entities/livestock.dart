class VaccinationRecord {
  final String name;
  final DateTime dateAdministered;
  final String? notes;

  VaccinationRecord({
    required this.name,
    required this.dateAdministered,
    this.notes,
  });

  factory VaccinationRecord.fromJson(Map<String, dynamic> json) {
    return VaccinationRecord(
      name: json['name'] as String? ?? '',
      dateAdministered: json['dateAdministered'] != null 
          ? DateTime.parse(json['dateAdministered'] as String) 
          : DateTime.now(),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'dateAdministered': dateAdministered.toIso8601String(),
      'notes': notes,
    };
  }
}

class Livestock {
  final String id;
  final String animalId;
  final String type;
  final String breed;
  final String gender;
  final DateTime birthDate;
  final double weight;
  final String healthStatus;
  final List<VaccinationRecord> vaccinationRecords;
  final String notes;
  final DateTime createdAt;

  Livestock({
    required this.id,
    required this.animalId,
    required this.type,
    required this.breed,
    required this.gender,
    required this.birthDate,
    required this.weight,
    required this.healthStatus,
    required this.vaccinationRecords,
    required this.notes,
    required this.createdAt,
  });

  Livestock copyWith({
    String? id,
    String? animalId,
    String? type,
    String? breed,
    String? gender,
    DateTime? birthDate,
    double? weight,
    String? healthStatus,
    List<VaccinationRecord>? vaccinationRecords,
    String? notes,
    DateTime? createdAt,
  }) {
    return Livestock(
      id: id ?? this.id,
      animalId: animalId ?? this.animalId,
      type: type ?? this.type,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      weight: weight ?? this.weight,
      healthStatus: healthStatus ?? this.healthStatus,
      vaccinationRecords: vaccinationRecords ?? this.vaccinationRecords,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Livestock.fromJson(Map<String, dynamic> json, String id) {
    return Livestock(
      id: id,
      animalId: json['animalId'] as String? ?? '',
      type: json['type'] as String? ?? 'Cattle',
      breed: json['breed'] as String? ?? '',
      gender: json['gender'] as String? ?? 'Female',
      birthDate: json['birthDate'] != null ? DateTime.parse(json['birthDate'] as String) : DateTime.now(),
      weight: (json['weight'] as num?)?.toDouble() ?? 0.0,
      healthStatus: json['healthStatus'] as String? ?? 'Healthy',
      vaccinationRecords: (json['vaccinationRecords'] as List<dynamic>?)
              ?.map((e) => VaccinationRecord.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList() ??
          [],
      notes: json['notes'] as String? ?? '',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'animalId': animalId,
      'type': type,
      'breed': breed,
      'gender': gender,
      'birthDate': birthDate.toIso8601String(),
      'weight': weight,
      'healthStatus': healthStatus,
      'vaccinationRecords': vaccinationRecords.map((e) => e.toJson()).toList(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
