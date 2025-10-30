import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/delivery.dart';

/// Provider que gestiona el estado de las entregas
class DeliveryProvider with ChangeNotifier {
  late List<Delivery> _deliveries = [];
  late SharedPreferences _prefs;

  List<Delivery> get deliveries => _deliveries;

  /// Obtiene las entregas pendientes
  List<Delivery> get pendingDeliveries =>
      _deliveries.where((d) => !d.isDelivered).toList();

  /// Obtiene las entregas completadas
  List<Delivery> get completedDeliveries =>
      _deliveries.where((d) => d.isDelivered).toList();

  /// Obtiene el porcentaje de entregas completadas
  double get completionPercentage {
    if (_deliveries.isEmpty) return 0;
    return (completedDeliveries.length / _deliveries.length) * 100;
  }

  /// Obtiene entregas por repartidor
  List<Delivery> getDeliveriesByPerson(String personName) {
    return _deliveries.where((d) => d.deliveryPerson == personName).toList();
  }

  /// Obtiene repartidores únicos
  List<String> get uniqueDeliveryPeople {
    final Set<String> people = {};
    for (var delivery in _deliveries) {
      people.add(delivery.deliveryPerson);
    }
    return people.toList();
  }

  /// Inicializa el provider y carga los datos guardados
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadDeliveries();
    if (_deliveries.isEmpty) {
      _initializeWithDemoData();
      await _saveDeliveries();
    }
  }

  /// Marca una entrega como completada
  Future<void> completeDelivery(String deliveryId) async {
    final index = _deliveries.indexWhere((d) => d.id == deliveryId);
    if (index != -1) {
      _deliveries[index] = _deliveries[index].copyWith(
        isDelivered: true,
        deliveredAt: DateTime.now(),
      );
      await _saveDeliveries();
      notifyListeners();
    }
  }

  /// Marca una entrega como pendiente (deshacer completada)
  Future<void> undoDelivery(String deliveryId) async {
    final index = _deliveries.indexWhere((d) => d.id == deliveryId);
    if (index != -1) {
      _deliveries[index] = _deliveries[index].copyWith(
        isDelivered: false,
        deliveredAt: null,
      );
      await _saveDeliveries();
      notifyListeners();
    }
  }

  /// Agrega una nueva entrega
  Future<void> addDelivery(Delivery delivery) async {
    _deliveries.add(delivery);
    await _saveDeliveries();
    notifyListeners();
  }

  /// Guarda las entregas en SharedPreferences
  Future<void> _saveDeliveries() async {
    final json = jsonEncode(
      _deliveries.map((d) => d.toMap()).toList(),
    );
    await _prefs.setString('deliveries', json);
  }

  /// Carga las entregas desde SharedPreferences
  Future<void> _loadDeliveries() async {
    final json = _prefs.getString('deliveries');
    if (json != null && json.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(json);
        _deliveries = decoded
            .map((item) => Delivery.fromMap(item as Map<String, dynamic>))
            .toList();
      } catch (e) {
        print('Error al cargar entregas: $e');
        _deliveries = [];
      }
    }
  }

  /// Inicializa con datos de demostración
  void _initializeWithDemoData() {
    final now = DateTime.now();
    _deliveries = [
      Delivery(
        id: '1',
        clientName: 'Tienda Central',
        address: 'Cra 5 #10-20, Centro',
        deliveryPerson: 'Juan Pérez',
        createdAt: now.subtract(Duration(hours: 2)),
      ),
      Delivery(
        id: '2',
        clientName: 'Café Aroma',
        address: 'Cra 7 #25-30, La Floresta',
        deliveryPerson: 'María López',
        isDelivered: true,
        createdAt: now.subtract(Duration(hours: 1)),
        deliveredAt: now.subtract(Duration(minutes: 30)),
      ),
      Delivery(
        id: '3',
        clientName: 'Farmacia 24h',
        address: 'Cra 3 #15-40, Centro',
        deliveryPerson: 'Juan Pérez',
        createdAt: now.subtract(Duration(hours: 3)),
      ),
      Delivery(
        id: '4',
        clientName: 'Restaurante Verde',
        address: 'Cra 9 #35-50, Chapinero',
        deliveryPerson: 'Carlos Ramírez',
        isDelivered: true,
        createdAt: now.subtract(Duration(hours: 1, minutes: 30)),
        deliveredAt: now.subtract(Duration(minutes: 45)),
      ),
      Delivery(
        id: '5',
        clientName: 'Oficina Principal',
        address: 'Cra 11 #45-60, Zona Empresarial',
        deliveryPerson: 'María López',
        createdAt: now.subtract(Duration(hours: 4)),
      ),
      Delivery(
        id: '6',
        clientName: 'Librería Planeta',
        address: 'Cra 6 #20-25, La Candelaria',
        deliveryPerson: 'Carlos Ramírez',
        isDelivered: true,
        createdAt: now.subtract(Duration(hours: 2)),
        deliveredAt: now.subtract(Duration(minutes: 20)),
      ),
      Delivery(
        id: '7',
        clientName: 'Supermercado Fresh',
        address: 'Cra 15 #50-70, Suba',
        deliveryPerson: 'Juan Pérez',
        createdAt: now.subtract(Duration(minutes: 45)),
      ),
      Delivery(
        id: '8',
        clientName: 'Clínica Salud+',
        address: 'Cra 8 #30-45, Usaquén',
        deliveryPerson: 'Carlos Ramírez',
        createdAt: now.subtract(Duration(minutes: 30)),
      ),
    ];
  }
}
