import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/profile_header_card.dart';
import '../widgets/stats_section.dart';
import '../widgets/account_options_list.dart';
import '../widgets/emergency_contact_card.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Account & Profile',
          style: AppTextStyles.headlineMedium,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ProfileHeaderCard(),
          SizedBox(height: 20),
          StatsSection(),
          SizedBox(height: 20),
          AccountOptionsList(),
          SizedBox(height: 20),
          EmergencyContactCard(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
