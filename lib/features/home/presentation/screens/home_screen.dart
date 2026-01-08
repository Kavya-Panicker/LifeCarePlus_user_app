import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/router/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good afternoon,",
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
            ),
            Text(
              "John Doe",
              style: AppTextStyles.titleLarge,
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _showHealthIDPopup(context), 
            icon: const Icon(Icons.qr_code_scanner),
          ),
          IconButton(
            onPressed: () => context.push(AppRoutes.notifications), 
            icon: const Badge(child: Icon(Icons.notifications_outlined)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Emergency Quick Actions
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _EmergencyButton(
                    icon: Icons.sos,
                    label: "Emergency\nCall",
                    color: AppColors.error,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: _EmergencyActionCard(
                    icon: Icons.share_location,
                    label: "Share\nLocation",
                    color: AppColors.warning,
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 12),
                 Expanded(
                  flex: 2,
                  child: _EmergencyActionCard(
                    icon: Icons.person,
                    label: "Call\nCaretaker",
                    color: AppColors.primary,
                    onTap: () {},
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            Text("Vitals Overview", style: AppTextStyles.titleMedium),
            const SizedBox(height: 16),
            
            // Vitals Grid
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
                  value: "72 bpm",
                  status: "Normal",
                  color: AppColors.cardRedBg,
                  iconColor: AppColors.cardRedIcon,
                ),
                 _VitalsCard(
                  icon: Icons.water_drop,
                  title: "Blood Pressure",
                  value: "120/80",
                  status: "Normal",
                  color: AppColors.cardBlueBg,
                  iconColor: AppColors.cardBlueIcon,
                ),
                 _VitalsCard(
                  icon: Icons.air,
                  title: "SpO2",
                  value: "98%",
                  status: "Normal",
                  color: AppColors.cardGreenBg,
                  iconColor: AppColors.cardGreenIcon,
                ),
                 _VitalsCard(
                  icon: Icons.directions_walk,
                  title: "Steps",
                  value: "1,240",
                  status: "Goal: 5,000",
                  color: AppColors.cardPurpleBg,
                  iconColor: AppColors.cardPurpleIcon,
                ),
              ],
            ),
             const SizedBox(height: 24),
             


             const SizedBox(height: 24),
            
            // Section 1: Medicine Reminders (Enhanced)
            _SectionHeader(title: "Medicine Reminders", action: "View All", onTap: () {
              context.go(AppRoutes.health);
            }),
            const SizedBox(height: 12),
            _MedicineCard(
               name: "Metformin", 
               dosage: "500mg", 
               time: "2:00 PM", 
               status: "Upcoming",
            ),
             const SizedBox(height: 8),
            _MedicineCard(
               name: "Atorvastatin", 
               dosage: "10mg", 
               time: "9:00 PM", 
               status: "Upcoming",
            ),
            
            const SizedBox(height: 24),

            // Section 2: Upcoming Appointments
            _SectionHeader(title: "Upcoming Appointments", action: "See All", onTap: () {
              context.go(AppRoutes.bookings);
            }),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Theme.of(context).dividerColor),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                       Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
                        child: const Icon(Icons.calendar_month, color: AppColors.primary),
                       ),
                       const SizedBox(width: 12),
                       Expanded(
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text("Dr. Sarah Smith", style: AppTextStyles.titleMedium),
                             Text("Cardiologist • City Hospital", style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                           ],
                         ),
                       ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            Text("Jan 12, 10:00 AM", style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {},
                      child: const Text("Reschedule"),
                    ),
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 16),
             SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.go(AppRoutes.bookings);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Book New Appointment"),
              ),
            ),
             
             const SizedBox(height: 24),

            // Section 3: Health Education
            _SectionHeader(title: "Health Education", action: "See More", onTap: () {
              context.go(AppRoutes.education);
            }),
            const SizedBox(height: 12),
            _HealthArticleCard(
               title: "What to do during a heart attack", 
               imageIcon: Icons.favorite_border,
               color: AppColors.cardRedBg,
               textColor: AppColors.cardRedIcon,
            ),
            const SizedBox(height: 12),
             _HealthArticleCard(
               title: "First aid before ambulance arrives", 
               imageIcon: Icons.medical_services_outlined,
               color: AppColors.cardBlueBg,
               textColor: AppColors.cardBlueIcon,
            ),

             const SizedBox(height: 32),


          ],
        ),
      ),
    );
  }

  void _showHealthIDPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 16),
              Text("Your Health ID", style: AppTextStyles.headlineLarge.copyWith(fontSize: 22)),
              const SizedBox(height: 24),
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white, // QR needs white background to be scannable
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.qr_code_2, size: 150, color: Colors.black),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "Scan this QR code to access your medical information",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "ID: JD-2026-001234",
                  style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback onTap;

  const _SectionHeader({required this.title, required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.titleMedium),
        GestureDetector(
          onTap: onTap,
          child: Text(action, style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
        ),
      ],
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
            decoration: BoxDecoration(color: AppColors.cardPurpleBg, shape: BoxShape.circle),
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
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }
}

class _HealthArticleCard extends StatelessWidget {
  final String title;
  final IconData imageIcon;
  final Color color;
  final Color textColor;

  const _HealthArticleCard({required this.title, required this.imageIcon, required this.color, required this.textColor});

  @override
  Widget build(BuildContext context) {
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
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(imageIcon, color: textColor, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleMedium.copyWith(fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Text("Read Article", style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ],
      ),
    );
  }

}

class _EmergencyButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _EmergencyButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMedium.copyWith(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmergencyActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  
  const _EmergencyActionCard({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMedium.copyWith(color: color, fontSize: 13),
            ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // In dark mode, use card color. In light mode, use the pastel color.
        color: isDark ? Theme.of(context).cardTheme.color : color,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? Border.all(color: color.withOpacity(0.3)) : null,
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
