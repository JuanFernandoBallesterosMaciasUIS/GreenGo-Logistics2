import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/delivery_provider.dart';
import '../widgets/delivery_card.dart';
import '../widgets/progress_bar.dart';
import '../widgets/statistics_card.dart';
import '../theme/app_theme.dart';

/// Pantalla para supervisores
class SupervisorScreen extends StatefulWidget {
  const SupervisorScreen({Key? key}) : super(key: key);

  @override
  State<SupervisorScreen> createState() => _SupervisorScreenState();
}

class _SupervisorScreenState extends State<SupervisorScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
        title: const Text('Panel de Supervisor'),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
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
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
              tabs: const [
                Tab(
                  icon: Icon(Icons.dashboard, size: 22),
                  text: 'General',
                ),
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
          return TabBarView(
            controller: _tabController,
            children: [
              // Tab General - Resumen
              _buildGeneralTab(context, provider),
              // Tab Pendientes
              _buildPendingTab(context, provider),
              // Tab Completadas
              _buildCompletedTab(context, provider),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGeneralTab(BuildContext context, DeliveryProvider provider) {
    final total = provider.deliveries.length;
    final pending = provider.pendingDeliveries.length;
    final completed = provider.completedDeliveries.length;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Barra de progreso general
          AnimatedProgressBar(
            progress: provider.completionPercentage,
            title: 'Progreso General',
            subtitle:
                '$completed de $total entregas completadas en toda la ciudad',
          ),
          // Tarjetas de estadísticas
          Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                StatisticsCard(
                  title: 'Total',
                  value: total.toString(),
                  icon: Icons.local_shipping,
                  iconColor: AppTheme.primaryGreen,
                  backgroundColor: AppTheme.lightGreen,
                ),
                StatisticsCard(
                  title: 'Completadas',
                  value: completed.toString(),
                  icon: Icons.check_circle,
                  iconColor: AppTheme.successGreen,
                  backgroundColor: const Color(0xFFD5F4E6),
                ),
                StatisticsCard(
                  title: 'Pendientes',
                  value: pending.toString(),
                  icon: Icons.pending_actions,
                  iconColor: AppTheme.accentOrange,
                  backgroundColor: const Color(0xFFFEEBD5),
                ),
                StatisticsCard(
                  title: 'Repartidores',
                  value: provider.uniqueDeliveryPeople.length.toString(),
                  icon: Icons.people,
                  iconColor: Colors.purple,
                  backgroundColor: const Color(0xFFF3E5F5),
                ),
              ],
            ),
          ),
          // Entregas por repartidor
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Entregas por Repartidor',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                ...provider.uniqueDeliveryPeople.map((person) {
                  final personDeliveries =
                      provider.getDeliveriesByPerson(person);
                  final personCompleted =
                      personDeliveries.where((d) => d.isDelivered).length;
                  final personPending =
                      personDeliveries.where((d) => !d.isDelivered).length;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor:
                                    AppTheme.primaryGreen.withOpacity(0.2),
                                child: const Icon(
                                  Icons.person,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      person,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                    Text(
                                      '$personCompleted completadas / $personPending pendientes',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryGreen.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${((personCompleted / personDeliveries.length) * 100).toStringAsFixed(0)}%',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: AppTheme.primaryGreen,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: personCompleted / personDeliveries.length,
                              minHeight: 8,
                              backgroundColor: AppTheme.lightGreen,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                (personCompleted / personDeliveries.length) <
                                        0.5
                                    ? AppTheme.accentOrange
                                    : AppTheme.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingTab(BuildContext context, DeliveryProvider provider) {
    final pending = provider.pendingDeliveries;

    if (pending.isEmpty) {
      return Center(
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
              '¡Sin entregas pendientes!',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Todos los repartidores han completado su trabajo 🎉',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: pending.length,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context, index) {
        final delivery = pending[index];
        return DeliveryCard(
          delivery: delivery,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Entrega a ${delivery.clientName} asignada a ${delivery.deliveryPerson}',
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCompletedTab(BuildContext context, DeliveryProvider provider) {
    final completed = provider.completedDeliveries;

    if (completed.isEmpty) {
      return Center(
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
      );
    }

    return ListView.builder(
      itemCount: completed.length,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context, index) {
        final delivery = completed[index];
        return DeliveryCard(
          delivery: delivery,
          onTap: () {},
        );
      },
    );
  }
}
