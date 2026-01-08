import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_routes.dart';

// Import feature screens (will be created soon)
// For now, using placeholders to avoid errors during initial setup if screens don't exist yet
// Ideally we create screens first, but to keep 'runnable' state we can use placeholder widgets inline or create empty files.
// I will create the actual screen files immediately after this.

// import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import '../../features/onboarding/presentation/screens/role_selection_screen.dart';
import '../../features/onboarding/presentation/screens/caretaker_details_screen.dart';
import '../../features/onboarding/presentation/screens/caretaker_patient_details_screen.dart';
import '../../features/onboarding/presentation/screens/registration_success_screen.dart';
import '../../features/onboarding/presentation/screens/personal_info_screen.dart';
import '../../features/onboarding/presentation/screens/emergency_contact_screen.dart';
import '../../features/onboarding/presentation/screens/health_info_screen.dart';
import '../../features/onboarding/presentation/screens/notification_preferences_screen.dart';
import '../../core/presentation/screens/main_wrapper.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/bookings/presentation/screens/bookings_screen.dart';
import '../../features/bookings/presentation/screens/appointment_details_screen.dart';
import '../../features/health_monitor/presentation/screens/health_monitor_screen.dart';

import '../../features/reports/presentation/screens/medical_reports_screen.dart';
import '../../features/health_education/presentation/screens/health_education_screen.dart';
import '../../features/account/presentation/screens/account_screen.dart';
import '../../features/account/presentation/screens/personal_details_screen.dart';
import '../../features/account/presentation/screens/connected_caretakers_screen.dart';
import '../../features/account/presentation/screens/linked_devices_screen.dart';
import '../../features/account/presentation/screens/privacy_consent_screen.dart';
import '../../features/account/presentation/screens/medical_identity_screen.dart';
import '../../features/account/presentation/screens/insurance_info_screen.dart';
import '../../features/account/presentation/screens/settings_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.welcome,
    routes: [
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/notification',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(), 
      ),
      GoRoute(
        path: AppRoutes.roleSelection,
        builder: (context, state) => const RoleSelectionScreen(), 
      ),
      GoRoute(
        path: AppRoutes.caretakerDetails,
        builder: (context, state) => const CaretakerDetailsScreen(), 
      ),
      GoRoute(
        path: AppRoutes.caretakerPatientDetails,
        builder: (context, state) => const CaretakerPatientDetailsScreen(), 
      ),
      GoRoute(
        path: AppRoutes.registrationSuccess,
        builder: (context, state) => const RegistrationSuccessScreen(), 
      ),
      GoRoute(
        path: AppRoutes.personalInfo,
        builder: (context, state) => const PersonalInfoScreen(), 
      ),
      GoRoute(
        path: AppRoutes.emergencyContact,
        builder: (context, state) => const EmergencyContactScreen(), 
      ),
       GoRoute(
        path: AppRoutes.healthInfo,
        builder: (context, state) => const HealthInfoScreen(), 
      ),
       GoRoute(
        path: AppRoutes.notificationPreferences,
        builder: (context, state) => const NotificationPreferencesScreen(), 
      ),
      GoRoute(
        path: AppRoutes.appointmentDetails,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return AppointmentDetailsScreen(
            doctorName: extra['doctorName'] as String,
            specialization: extra['specialization'] as String,
            hospital: extra['hospital'] as String,
            date: extra['date'] as String,
            time: extra['time'] as String,
            appointmentNumber: extra['appointmentNumber'] as int,
            patientsAhead: extra['patientsAhead'] as int,
            showActions: extra['showActions'] as bool? ?? true,
            status: extra['status'] as String?,
            statusColor: extra['statusColor'] as Color?,
          );
        },
      ),
      
      // Shell Route for Bottom Navigation
      ShellRoute(
        builder: (context, state, child) {
          return MainWrapper(child: child);
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const HomeScreen(), 
          ),
          GoRoute(
            path: AppRoutes.bookings,
            builder: (context, state) => const BookingsScreen(), 
          ),
          GoRoute(
            path: AppRoutes.health,
            builder: (context, state) => const HealthMonitorScreen(), 
          ),
          GoRoute(
            path: AppRoutes.reports,
            builder: (context, state) => const MedicalReportsScreen(), 
          ),
          GoRoute(
            path: AppRoutes.education,
            builder: (context, state) => const HealthEducationScreen(), 
          ),
          GoRoute(
            path: AppRoutes.account,
            builder: (context, state) => const AccountScreen(), 
            routes: [
              GoRoute(
                path: AppRoutes.personalDetails,
                builder: (context, state) => const PersonalDetailsScreen(),
              ),
              GoRoute(
                path: AppRoutes.connectedCaretakers,
                builder: (context, state) => const ConnectedCaretakersScreen(),
              ),
              GoRoute(
                path: AppRoutes.linkedDevices,
                builder: (context, state) => const LinkedDevicesScreen(),
              ),
              GoRoute(
                path: AppRoutes.privacyConsent,
                builder: (context, state) => const PrivacyConsentScreen(),
              ),
              GoRoute(
                path: AppRoutes.medicalIdentity,
                builder: (context, state) => const MedicalIdentityScreen(),
              ),
               GoRoute(
                path: AppRoutes.insuranceInfo,
                builder: (context, state) => const InsuranceInfoScreen(),
              ),
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
