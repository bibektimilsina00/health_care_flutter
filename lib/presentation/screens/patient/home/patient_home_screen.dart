import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:health_care/core/notifiers/auth/auth_notifiers.dart';
import 'package:health_care/core/notifiers/ai/ai_notifier.dart';
import 'package:health_care/core/notifiers/patient/patient_notifier.dart';
import 'package:health_care/presentation/widgets/custom_app_bar.dart';
import 'package:health_care/presentation/screens/patient/home/widgets/health_summary_card.dart';
import 'package:health_care/presentation/screens/patient/home/widgets/risk_prediction_card.dart';
import 'package:health_care/presentation/screens/patient/home/widgets/quick_actions_card.dart';
import 'package:health_care/presentation/screens/patient/home/widgets/recent_consultations_card.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});

  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final patientNotifier = context.read<PatientNotifier>();
    final aiNotifier = context.read<AiNotifier>();

    await Future.wait([
      patientNotifier.loadPatientData(),
      aiNotifier.loadHealthPredictions(),
      patientNotifier.loadConsultationHistory(),
    ]);
  }

  Future<void> _onRefresh() async {
    await _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthNotifier>(
        builder: (context, authNotifier, child) {
          final user = authNotifier.state.user;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                backgroundColor: Theme.of(context).primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Hello, ${user?.fullName.split(' ').first ?? 'User'}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'How are you feeling today?',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Theme.of(context).primaryColor,
                          Theme.of(context).primaryColor.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Navigate to notifications
                    },
                  ),
                ],
              ),

              SliverToBoxAdapter(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Health Summary
                        Consumer<AiNotifier>(
                          builder: (context, aiNotifier, child) {
                            if (aiNotifier.state.isLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            return const HealthSummaryCard();
                          },
                        ),

                        const SizedBox(height: 16),

                        // Risk Predictions
                        Consumer<AiNotifier>(
                          builder: (context, aiNotifier, child) {
                            return const RiskPredictionCard();
                          },
                        ),

                        const SizedBox(height: 16),

                        // Quick Actions
                        const QuickActionsCard(),

                        const SizedBox(height: 16),

                        // Recent Consultations
                        Consumer<PatientNotifier>(
                          builder: (context, patientNotifier, child) {
                            return const RecentConsultationsCard();
                          },
                        ),

                        const SizedBox(height: 16),

                        // Health Tips Section
                        Card(
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.lightbulb_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Today\'s Health Tip',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).primaryColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Stay hydrated! Aim for 8-10 glasses of water daily to maintain optimal health and support your body\'s natural functions.',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
