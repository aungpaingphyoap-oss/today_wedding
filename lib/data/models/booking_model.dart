enum BookingStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  completed('Completed'),
  cancelled('Cancelled');

  const BookingStatus(this.label);
  final String label;
}

class BookingModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String? customerEmail;
  final List<String> serviceIds;
  final double totalPrice;
  final DateTime weddingDate;
  final DateTime createdAt;
  final BookingStatus status;
  final String? notes;

  const BookingModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    this.customerEmail,
    required this.serviceIds,
    required this.totalPrice,
    required this.weddingDate,
    required this.createdAt,
    this.status = BookingStatus.pending,
    this.notes,
  });

  BookingModel copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    List<String>? serviceIds,
    double? totalPrice,
    DateTime? weddingDate,
    DateTime? createdAt,
    BookingStatus? status,
    String? notes,
  }) {
    return BookingModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      serviceIds: serviceIds ?? this.serviceIds,
      totalPrice: totalPrice ?? this.totalPrice,
      weddingDate: weddingDate ?? this.weddingDate,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerEmail': customerEmail,
      'serviceIds': serviceIds,
      'totalPrice': totalPrice,
      'weddingDate': weddingDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'status': status.name,
      'notes': notes,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] as String,
      customerName: map['customerName'] as String,
      customerPhone: map['customerPhone'] as String,
      customerEmail: map['customerEmail'] as String?,
      serviceIds: List<String>.from(map['serviceIds'] as List),
      totalPrice: (map['totalPrice'] as num).toDouble(),
      weddingDate: DateTime.parse(map['weddingDate'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
      status: BookingStatus.values.firstWhere(
        (s) => s.name == map['status'],
        orElse: () => BookingStatus.pending,
      ),
      notes: map['notes'] as String?,
    );
  }
}
