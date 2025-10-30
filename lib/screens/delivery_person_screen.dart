import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/delivery_provider.dart';
import '../widgets/delivery_card.dart';
import '../widgets/progress_bar.dart';
import '../theme/app_theme.dart';

/// Pantalla para repartidores
class DeliveryPersonScreen extends StatefulWidget {
  final String deliveryPersonName;

  const DeliveryPersonScreen({
    Key? key,
    required this.deliveryPersonName,
  }) : super(key: key);

  @override
  State<DeliveryPersonScreen> createState() => _DeliveryPersonScreenState();
}

class _DeliveryPersonScreenState extends State<DeliveryPersonScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Entregas - ${widget.deliveryPersonName}'),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            color: AppTheme.darkGreen,
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              indicator: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.7),
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
              tabs: const [
                Tab(
                  icon: Icon(Icons.pending_actions, size: 22),
                  text: 'Pendientes',
                ),
                Tab(
                  icon: Icon(Icons.done_all, size: 22),
                  text: 'Completadas',
                ),
              ],
            ),
          ),
        ),
      ),
      body: Consumer<DeliveryProvider>(
        builder: (context, provider, _) {
          final myDeliveries =
              provider.getDeliveriesByPerson(widget.deliveryPersonName);
          final pending = myDeliveries.where((d) => !d.isDelivered).toList();
          final completed = myDeliveries.where((d) => d.isDelivered).toList();

          // Calcular porcentaje de progreso
          final double progressPercentage = myDeliveries.isEmpty
              ? 0
              : (completed.length / myDeliveries.length) * 100;

          return TabBarView(
            controller: _tabController,
            children: [
              // Tab de Pendientes
              Column(
                children: [
                  if (pending.isNotEmpty)
                    AnimatedProgressBar(
                      progress: progressPercentage,
                      title: 'Mi Progreso',
                      subtitle:
                          '${completed.length} de ${myDeliveries.length} entregas completadas',
                    ),
                  Expanded(
                    child: pending.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  size: 80,
                                  color: AppTheme.successGreen.withOpacity(0.5),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '¡Todas las entregas completadas!',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Buen trabajo, repartidor 🚴‍♂️',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: pending.length,
                            padding: const EdgeInsets.only(bottom: 16),
                            itemBuilder: (context, index) {
                              final delivery = pending[index];
                              return DeliveryCard(
                                delivery: delivery,
                                onTap: () {
                                  _showCompleteDialog(
                                      context, delivery, provider);
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
              // Tab de Completadas
              completed.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox,
                            size: 80,
                            color: AppTheme.textLight.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Sin entregas completadas',
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: completed.length,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      itemBuilder: (context, index) {
                        final delivery = completed[index];
                        return DeliveryCard(
                          delivery: delivery,
                          onTap: () {
                            _showUndoDialog(context, delivery, provider);
                          },
                        );
                      },
                    ),
            ],
          );
        },
      ),
    );
  }

  void _showCompleteDialog(
    BuildContext context,
    dynamic delivery,
    DeliveryProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Confirmar Entrega'),
        content: Text(
          '¿Marcar como entregado a ${delivery.clientName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.completeDelivery(delivery.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✓ Entrega completada'),
                  backgroundColor: AppTheme.successGreen,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _showUndoDialog(
    BuildContext context,
    dynamic delivery,
    DeliveryProvider provider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Deshacer Entrega'),
        content: Text(
          '¿Marcar como pendiente a ${delivery.clientName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.undoDelivery(delivery.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Entrega marcada como pendiente'),
                  backgroundColor: AppTheme.accentOrange,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Deshacer'),
          ),
        ],
      ),
    );
  }
}
