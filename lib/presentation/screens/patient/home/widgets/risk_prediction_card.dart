import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:health_care/core/notifiers/ai/ai_notifier.dart';

class RiskPredictionCard extends StatelessWidget {
  const RiskPredictionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AiNotifier>(
      builder: (context, aiNotifier, child) {
        return Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.psychology_outlined,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'AI Health Predictions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/ai-predictions');
                      },
                      child: const Text('View All'),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Risk Chart
                SizedBox(
                  height: 200,
                  child: aiNotifier.state.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _buildRiskChart(context),
                ),
                
                const SizedBox(height: 16),
                
                // Risk Categories
                Row(
                  children: [
                    _buildRiskIndicator(context, 'Cardiovascular', 0.25, Colors.green),
                    const SizedBox(width: 16),
                    _buildRiskIndicator(context, 'Diabetes', 0.65, Colors.orange),
                    const SizedBox(width: 16),
                    _buildRiskIndicator(context, 'Mental Health', 0.35, Colors.blue),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Recommendations Preview
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lightbulb_outline, color: Colors.blue, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Consider increasing physical activity to reduce diabetes risk',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRiskChart(BuildContext context) {
    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 60,
        sections: [
          PieChartSectionData(
            color: Colors.green,
            value: 25,
            title: '25%',
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            radius: 50,
          ),
          PieChartSectionData(
            color: Colors.orange,
            value: 65,
            title: '65%',
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            radius: 60,
          ),
          PieChartSectionData(
            color: Colors.blue,
            value: 35,
            title: '35%',
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            radius: 55,
          ),
        ],
      ),
    );
  }

  Widget _buildRiskIndicator(BuildContext context, String title, double value, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: value,
            backgroundColor: color.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          const SizedBox(height: 2),
          Text(
            '${(value * 100).toInt()}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
