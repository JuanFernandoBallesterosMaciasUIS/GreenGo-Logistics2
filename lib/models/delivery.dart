/// Modelo que representa una entrega en el sistema
class Delivery {
  final String id;
  final String clientName;
  final String address;
  final String deliveryPerson;
  bool isDelivered;
  final DateTime createdAt;
  DateTime? deliveredAt;

  Delivery({
    required this.id,
    required this.clientName,
    required this.address,
    required this.deliveryPerson,
    this.isDelivered = false,
    required this.createdAt,
    this.deliveredAt,
  });

  /// Convierte el objeto a un mapa para serialización
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'clientName': clientName,
      'address': address,
      'deliveryPerson': deliveryPerson,
      'isDelivered': isDelivered,
      'createdAt': createdAt.toIso8601String(),
      'deliveredAt': deliveredAt?.toIso8601String(),
    };
  }

  /// Crea una instancia desde un mapa (para deserialización)
  factory Delivery.fromMap(Map<String, dynamic> map) {
    return Delivery(
      id: map['id'] as String,
      clientName: map['clientName'] as String,
      address: map['address'] as String,
      deliveryPerson: map['deliveryPerson'] as String,
      isDelivered: map['isDelivered'] as bool? ?? false,
      createdAt: DateTime.parse(map['createdAt'] as String),
      deliveredAt: map['deliveredAt'] != null
          ? DateTime.parse(map['deliveredAt'] as String)
          : null,
    );
  }

  /// Crea una copia del objeto con cambios opcionales
  Delivery copyWith({
    String? id,
    String? clientName,
    String? address,
    String? deliveryPerson,
    bool? isDelivered,
    DateTime? createdAt,
    DateTime? deliveredAt,
  }) {
    return Delivery(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      address: address ?? this.address,
      deliveryPerson: deliveryPerson ?? this.deliveryPerson,
      isDelivered: isDelivered ?? this.isDelivered,
      createdAt: createdAt ?? this.createdAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }
}
