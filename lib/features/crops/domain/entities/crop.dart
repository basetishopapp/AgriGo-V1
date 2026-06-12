class Crop {
  final String id;
  final String cropType;
  final DateTime plantingDate;
  final DateTime? harvestDate;
  final String fieldLocation;
  final double quantity;
  final String status;
  final String notes;
  final DateTime createdAt;

  Crop({
    required this.id,
    required this.cropType,
    required this.plantingDate,
    this.harvestDate,
    required this.fieldLocation,
    required this.quantity,
    required this.status,
    required this.notes,
    required this.createdAt,
  });

  Crop copyWith({
    String? id,
    String? cropType,
    DateTime? plantingDate,
    DateTime? harvestDate,
    String? fieldLocation,
    double? quantity,
    String? status,
    String? notes,
    DateTime? createdAt,
  }) {
    return Crop(
      id: id ?? this.id,
      cropType: cropType ?? this.cropType,
      plantingDate: plantingDate ?? this.plantingDate,
      harvestDate: harvestDate ?? this.harvestDate,
      fieldLocation: fieldLocation ?? this.fieldLocation,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Crop.fromJson(Map<String, dynamic> json, String id) {
    return Crop(
      id: id,
      cropType: json['cropType'] as String? ?? '',
      plantingDate: json['plantingDate'] != null ? DateTime.parse(json['plantingDate'] as String) : DateTime.now(),
      harvestDate: json['harvestDate'] != null ? DateTime.parse(json['harvestDate'] as String) : null,
      fieldLocation: json['fieldLocation'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'Growing',
      notes: json['notes'] as String? ?? '',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cropType': cropType,
      'plantingDate': plantingDate.toIso8601String(),
      'harvestDate': harvestDate?.toIso8601String(),
      'fieldLocation': fieldLocation,
      'quantity': quantity,
      'status': status,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
