import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ReportCard extends StatelessWidget {
  final String reportName;
  final String reportType;
  final String date;
  final String hospitalName;
  final String doctorName;
  final bool isVerified;

  const ReportCard({
    super.key,
    required this.reportName,
    required this.reportType,
    required this.date,
    required this.hospitalName,
    required this.doctorName,
    this.isVerified = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Barcode Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: isDark ? Colors.black.withOpacity(0.2) : const Color(0xFFF8F9FA),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Column(
              children: [
                // Simulated Barcode (Using Row of containers for visual effect without asset)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(40, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1.5),
                      width: index % 5 == 0 ? 3 : 1.5,
                      height: 40,
                      color: isDark ? Colors.white.withOpacity(0.8) : Colors.black87,
                    );
                  }),
                ),
                const SizedBox(height: 8),
                Text(
                  "Scan to access full report",
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          
          // Details Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        reportName, // "Blood Test – Complete Panel"
                        style: AppTextStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isVerified ? const Color(0xFFE8F5E9) : const Color(0xFFE3F2FD),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isVerified ? Icons.verified : Icons.cloud_upload,
                            size: 14,
                            color: isVerified ? const Color(0xFF2E7D32) : const Color(0xFF1565C0),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isVerified ? "Verified" : "Uploaded",
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isVerified ? const Color(0xFF2E7D32) : const Color(0xFF1565C0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "$reportType • $date",
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 12),
                
                Row(
                  children: [
                    const Icon(Icons.local_hospital_outlined, size: 16, color: AppColors.textSecondary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        hospitalName,
                        style: AppTextStyles.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 16, color: AppColors.textSecondary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        doctorName,
                        style: AppTextStyles.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                const Divider(height: 1, color: AppColors.divider),
                const SizedBox(height: 12),
                
                // Action Buttons & Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Doctor Scan Text
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              "Doctors can scan to view",
                              style: GoogleFonts.inter(fontSize: 10, color: Theme.of(context).textTheme.bodySmall?.color),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Actions
                    Row(
                      children: [
                        _ActionButton(icon: Icons.visibility_outlined, onTap: () {}),
                        const SizedBox(width: 12),
                        _ActionButton(icon: Icons.download_outlined, onTap: () {}),
                        const SizedBox(width: 12),
                        _ActionButton(icon: Icons.share_outlined, onTap: () {}),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(icon, size: 20, color: Theme.of(context).iconTheme.color),
      ),
    );
  }
}
