class AttendanceRecord {
  final DateTime date;
  final String status; // Present, Absent, Sick Leave

  AttendanceRecord({required this.date, required this.status});

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String? ?? 'Present',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'status': status,
    };
  }
}

class Worker {
  final String id;
  final String fullName;
  final String role;
  final String phoneNumber;
  final double dailyWage;
  final double monthlyWage;
  final bool isActive;
  final List<AttendanceRecord> attendance;
  final DateTime joinedDate;
  final DateTime createdAt;

  Worker({
    required this.id,
    required this.fullName,
    required this.role,
    required this.phoneNumber,
    required this.dailyWage,
    required this.monthlyWage,
    required this.isActive,
    required this.attendance,
    required this.joinedDate,
    required this.createdAt,
  });

  Worker copyWith({
    String? id,
    String? fullName,
    String? role,
    String? phoneNumber,
    double? dailyWage,
    double? monthlyWage,
    bool? isActive,
    List<AttendanceRecord>? attendance,
    DateTime? joinedDate,
    DateTime? createdAt,
  }) {
    return Worker(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dailyWage: dailyWage ?? this.dailyWage,
      monthlyWage: monthlyWage ?? this.monthlyWage,
      isActive: isActive ?? this.isActive,
      attendance: attendance ?? this.attendance,
      joinedDate: joinedDate ?? this.joinedDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Worker.fromJson(Map<String, dynamic> json, String id) {
    return Worker(
      id: id,
      fullName: json['fullName'] as String? ?? '',
      role: json['role'] as String? ?? 'Laborer',
      phoneNumber: json['phoneNumber'] as String? ?? '',
      dailyWage: (json['dailyWage'] as num?)?.toDouble() ?? 0.0,
      monthlyWage: (json['monthlyWage'] as num?)?.toDouble() ?? 0.0,
      isActive: json['isActive'] as bool? ?? true,
      attendance: (json['attendance'] as List<dynamic>?)
              ?.map((e) => AttendanceRecord.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList() ??
          [],
      joinedDate: json['joinedDate'] != null ? DateTime.parse(json['joinedDate'] as String) : DateTime.now(),
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'role': role,
      'phoneNumber': phoneNumber,
      'dailyWage': dailyWage,
      'monthlyWage': monthlyWage,
      'isActive': isActive,
      'attendance': attendance.map((e) => e.toJson()).toList(),
      'joinedDate': joinedDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
