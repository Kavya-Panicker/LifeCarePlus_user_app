import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HealthMonitorScreen extends StatelessWidget {
  const HealthMonitorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Monitor"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Real-time badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.error.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.fiber_manual_record, color: AppColors.error, size: 12),
                  const SizedBox(width: 6),
                  Text(
                    "Live Monitoring Active",
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.error, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Charts Area (Interactive)
            const _HeartRateChart(),
            const SizedBox(height: 24),
            
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: const [
                _VitalsCard(
                  icon: Icons.favorite,
                  title: "Heart Rate",
                  value: "75 bpm",
                   status: "Normal",
                  color: AppColors.cardRedBg,
                  iconColor: AppColors.cardRedIcon,
                ),
                 _VitalsCard(
                  icon: Icons.water_drop,
                  title: "Blood Pressure",
                  value: "118/79",
                   status: "Normal",
                  color: AppColors.cardBlueBg,
                  iconColor: AppColors.cardBlueIcon,
                ),
                 _VitalsCard(
                  icon: Icons.air,
                  title: "Blood Oxygen",
                  value: "99%",
                   status: "Excellent",
                  color: AppColors.cardGreenBg,
                  iconColor: AppColors.cardGreenIcon,
                ),
                 _VitalsCard(
                  icon: Icons.nightlight_round,
                  title: "Sleep",
                  value: "7h 30m",
                   status: "Good",
                  color: AppColors.cardPurpleBg,
                  iconColor: AppColors.cardPurpleIcon,
                ),
                _VitalsCard(
                  icon: Icons.psychology,
                  title: "Stress Level",
                  value: "Low",
                   status: "Normal",
                  color: Color(0xFFFFF3E0),
                  iconColor: Colors.orange,
                ),
                 _VitalsCard(
                  icon: Icons.directions_walk,
                  title: "Fall Detect",
                  value: "Active",
                   status: "Monitoring",
                  color: Color(0xFFE0F7FA),
                  iconColor: Colors.cyan,
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Medicine Reminders Section
            Text("Medicine Reminders", style: AppTextStyles.titleMedium),
            const SizedBox(height: 12),
            const _MedicineCard(
               name: "Metformin", 
               dosage: "500mg", 
               time: "8:00 AM", 
               status: "Taken",
            ),
            const SizedBox(height: 8),
            const _MedicineCard(
               name: "Lisinopril", 
               dosage: "20mg", 
               time: "12:00 PM", 
               status: "Taken",
            ),
            const SizedBox(height: 8),
            const _MedicineCard(
               name: "Metformin", 
               dosage: "500mg", 
               time: "2:00 PM", 
               status: "Upcoming",
            ),
            const SizedBox(height: 8),
            const _MedicineCard(
               name: "Aspirin", 
               dosage: "75mg", 
               time: "6:00 PM", 
               status: "Upcoming",
            ),
            const SizedBox(height: 8),
            const _MedicineCard(
               name: "Atorvastatin", 
               dosage: "10mg", 
               time: "9:00 PM", 
               status: "Upcoming",
            ),
            const SizedBox(height: 8),
            const _MedicineCard(
               name: "Omeprazole", 
               dosage: "40mg", 
               time: "10:00 PM", 
               status: "Upcoming",
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _VitalsCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String status;
  final Color color;
  final Color iconColor;

  const _VitalsCard({required this.icon, required this.title, required this.value, required this.status, required this.color, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 8),
              Flexible(child: Text(title, style: AppTextStyles.bodySmall.copyWith(fontSize: 12), overflow: TextOverflow.ellipsis)),
            ],
          ),
          Column(
             crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: AppTextStyles.titleLarge.copyWith(fontSize: 20)),
               Text(status, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textSecondary)),
            ],
          )
        ],
      ),
    );
  }
}

class _MedicineCard extends StatelessWidget {
  final String name;
  final String dosage;
  final String time;
  final String status;

  const _MedicineCard({required this.name, required this.dosage, required this.time, required this.status});

  @override
  Widget build(BuildContext context) {
    final bool isTaken = status.toLowerCase() == "taken";
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: AppColors.cardPurpleBg, shape: BoxShape.circle),
            child: const Icon(Icons.medication_liquid, color: AppColors.cardPurpleIcon),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.titleMedium),
                const SizedBox(height: 4),
                Text("$dosage • $time", style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
              ],
            ),
          ),
           Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isTaken ? AppColors.cardGreenBg : AppColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status, 
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 10, 
                color: isTaken ? AppColors.cardGreenIcon : AppColors.textSecondary,
                fontWeight: isTaken ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeartRateChart extends StatefulWidget {
  const _HeartRateChart();

  @override
  State<_HeartRateChart> createState() => _HeartRateChartState();
}

class _HeartRateChartState extends State<_HeartRateChart> {


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Heart Rate Trends", style: AppTextStyles.titleMedium),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, size: 14, color: AppColors.error),
                    const SizedBox(width: 4),
                    Text("Avg: 72 bpm", style: AppTextStyles.bodySmall.copyWith(color: AppColors.error, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: LineChart(
              mainData(),
            ),
          ),
        ],
      ),
    );
  }

  LineChartData mainData() {
    List<Color> gradientColors = [
      AppColors.primary,
      AppColors.primary.withOpacity(0.3),
    ];

    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 20,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: Theme.of(context).dividerColor.withOpacity(0.5),
            strokeWidth: 1,
            dashArray: [5, 5],
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 2,
            getTitlesWidget: (value, meta) {
              String text = '';
              switch (value.toInt()) {
                case 0: text = '08:00'; break;
                case 4: text = '12:00'; break;
                case 8: text = '16:00'; break;
                case 12: text = '20:00'; break;
              }
              return Text(text, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textSecondary));
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 40,
            getTitlesWidget: (value, meta) {
              return Text(value.toInt().toString(), style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textSecondary));
            },
            reservedSize: 28,
          ),
        ),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 12,
      minY: 40,
      maxY: 120,
      lineTouchData: LineTouchData(
        enabled: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (touchedSpot) => AppColors.primary,
          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
            return touchedBarSpots.map((barSpot) {
              return LineTooltipItem(
                '${barSpot.y.toInt()} bpm',
                const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              );
            }).toList();
          },
        ),
      ),
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 65),
            FlSpot(2, 72),
            FlSpot(4, 68),
            FlSpot(6, 85),
            FlSpot(8, 75),
            FlSpot(10, 70),
            FlSpot(12, 78),
          ],
          isCurved: true,
          gradient: LinearGradient(colors: gradientColors),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors.map((color) => color.withOpacity(0.2)).toList(),
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }
}
