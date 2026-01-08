import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class PrivacyConsentScreen extends StatefulWidget {
  const PrivacyConsentScreen({super.key});

  @override
  State<PrivacyConsentScreen> createState() => _PrivacyConsentScreenState();
}

class _PrivacyConsentScreenState extends State<PrivacyConsentScreen> {
  bool shareRecords = true;
  bool emergencyAccess = true;
  bool caretakerAccess = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Consent'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader("Data Sharing"),
          _buildSwitch(
            "Share medical records with doctors",
            "Allow doctors to view your full history",
            shareRecords,
            (v) => setState(() => shareRecords = v),
          ),
          _buildSwitch(
            "Emergency Access",
            "Allow paramedics to access vital info",
            emergencyAccess,
            (v) => setState(() => emergencyAccess = v),
          ),
           _buildSwitch(
            "Caretaker Access",
            "Allow primary caretaker to view reports",
            caretakerAccess,
            (v) => setState(() => caretakerAccess = v),
          ),
          
          const SizedBox(height: 24),
          _buildSectionHeader("Consent History"),
          _buildHistoryItem("Dr. Smith accessed Medical Records", "Today, 10:30 AM"),
          _buildHistoryItem("Caretaker Sarah viewed Vitals", "Yesterday, 2:15 PM"),
          _buildHistoryItem("Hospital Admin verified Insurance", "05 Jan, 09:00 AM"),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.primary, // Using primary color for headers matches settings
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildSwitch(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      value: value,
      onChanged: onChanged,
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.primary,
    );
  }

  Widget _buildHistoryItem(String action, String time) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        radius: 16,
        backgroundColor: AppColors.cardBlueBg,
        child: Icon(Icons.history, size: 16, color: AppColors.cardBlueIcon),
      ),
      title: Text(action, style: Theme.of(context).textTheme.bodyMedium),
      subtitle: Text(time, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
