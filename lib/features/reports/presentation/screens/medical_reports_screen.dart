import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/report_card.dart';

class MedicalReportsScreen extends ConsumerStatefulWidget {
  const MedicalReportsScreen({super.key});

  @override
  ConsumerState<MedicalReportsScreen> createState() => _MedicalReportsScreenState();
}

class _MedicalReportsScreenState extends ConsumerState<MedicalReportsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Lab', 'Rx', 'Discharge', 'Imaging'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Medical Reports', style: Theme.of(context).textTheme.headlineMedium),
            Text(
              'Scan & share your reports instantly',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text("Upload"),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Tabs
          Container(
            color: Theme.of(context).scaffoldBackgroundColor, // Was white
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _filters.map((filter) {
                  final isSelected = _selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() => _selectedFilter = filter);
                      },
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      backgroundColor: Theme.of(context).cardTheme.color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected ? Colors.transparent : Theme.of(context).dividerTheme.color ?? AppColors.border,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Reports List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                ReportCard(
                  reportName: "Blood Test – Complete Panel",
                  reportType: "Lab Report",
                  date: "Dec 28, 2025",
                  hospitalName: "City General Hospital",
                  doctorName: "Dr. Sarah Johnson",
                  isVerified: true,
                ),
                ReportCard(
                  reportName: "Chest X-Ray",
                  reportType: "Imaging",
                  date: "Dec 15, 2025",
                  hospitalName: "City Imaging Center",
                  doctorName: "Dr. Michael Chen",
                  isVerified: true,
                ),
                ReportCard(
                  reportName: "Discharge Summary - Viral Fever",
                  reportType: "Discharge",
                  date: "Nov 10, 2025",
                  hospitalName: "Metro Grace Hospital",
                  doctorName: "Dr. Emily Wilson",
                  isVerified: false,
                ),
                 ReportCard(
                  reportName: "Prescription - Hypertension",
                  reportType: "Rx",
                  date: "Oct 22, 2025",
                  hospitalName: "Family Clinic",
                  doctorName: "Dr. Robert Brown",
                  isVerified: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
