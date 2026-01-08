import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equatable/equatable.dart';

// Enum for User Role
enum UserRole { patient, caretaker }

// State
// Caretaker Data Model
class CaretakerInfo extends Equatable {
  final String name;
  final String relation;
  final String phone;
  final String email;
  final String address;
  final bool consent;

  const CaretakerInfo({
    this.name = '',
    this.relation = 'Daughter',
    this.phone = '',
    this.email = '',
    this.address = '',
    this.consent = false,
  });

  @override
  List<Object?> get props => [name, relation, phone, email, address, consent];
}

// State
class OnboardingState extends Equatable {
  final UserRole? userRole;
  
  // Patient/Shared Info
  final String fullName;
  final String age; 
  final String dob; // For caretaker flow
  final String gender;
  final String bloodGroup;
  final String phoneNumber;
  final List<String> reportPaths;
  final String generatedHealthId;

  // Caretaker Specific Info
  final List<CaretakerInfo> caretakers;

  // Step 3: Emergency Contact
  final String emergencyContactName;
  final String emergencyContactPhone;
  final String emergencyRelationship;

  // Step 4: Health Info
  final List<String> selectedConditions;
  final String otherConditions;

  // Step 5: Preferences
  final bool medicineReminders;
  final bool emergencyLocationSharing;
  final bool caretakerAlerts;

  const OnboardingState({
    this.userRole,
    this.fullName = '',
    this.age = '',
    this.dob = '',
    this.gender = '',
    this.bloodGroup = '',
    this.phoneNumber = '',
    this.reportPaths = const [],
    this.generatedHealthId = '',
    this.caretakers = const [],
    this.emergencyContactName = '',
    this.emergencyContactPhone = '',
    this.emergencyRelationship = 'Daughter', 
    this.selectedConditions = const [],
    this.otherConditions = '',
    this.medicineReminders = true,
    this.emergencyLocationSharing = true,
    this.caretakerAlerts = true,
  });

  OnboardingState copyWith({
    UserRole? userRole,
    String? fullName,
    String? age,
    String? dob,
    String? gender,
    String? bloodGroup,
    String? phoneNumber,
    List<String>? reportPaths,
    String? generatedHealthId,
    List<CaretakerInfo>? caretakers,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? emergencyRelationship,
    List<String>? selectedConditions,
    String? otherConditions,
    bool? medicineReminders,
    bool? emergencyLocationSharing,
    bool? caretakerAlerts,
  }) {
    return OnboardingState(
      userRole: userRole ?? this.userRole,
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      reportPaths: reportPaths ?? this.reportPaths,
      generatedHealthId: generatedHealthId ?? this.generatedHealthId,
      caretakers: caretakers ?? this.caretakers,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone: emergencyContactPhone ?? this.emergencyContactPhone,
      emergencyRelationship: emergencyRelationship ?? this.emergencyRelationship,
      selectedConditions: selectedConditions ?? this.selectedConditions,
      otherConditions: otherConditions ?? this.otherConditions,
      medicineReminders: medicineReminders ?? this.medicineReminders,
      emergencyLocationSharing: emergencyLocationSharing ?? this.emergencyLocationSharing,
      caretakerAlerts: caretakerAlerts ?? this.caretakerAlerts,
    );
  }

  @override
  List<Object?> get props => [
    userRole, fullName, age, dob, gender, bloodGroup, phoneNumber, reportPaths, generatedHealthId,
    caretakers,
    emergencyContactName, emergencyContactPhone, emergencyRelationship,
    selectedConditions, otherConditions,
    medicineReminders, emergencyLocationSharing, caretakerAlerts,
  ];
}

// Notifier
class OnboardingNotifier extends Notifier<OnboardingState> {
  @override
  OnboardingState build() {
    return const OnboardingState();
  }
  
  void setUserRole(UserRole role) {
    state = state.copyWith(userRole: role);
  }

  void addCaretaker(CaretakerInfo caretaker) {
    state = state.copyWith(caretakers: [...state.caretakers, caretaker]);
  }
  
  void removeCaretaker(int index) {
    final updated = List<CaretakerInfo>.from(state.caretakers);
    updated.removeAt(index);
    state = state.copyWith(caretakers: updated);
  }

  void updatePersonalInfo({
    String? fullName,
    String? age,
    String? dob,
    String? gender,
    String? bloodGroup,
    String? phoneNumber,
    String? generatedHealthId,
  }) {
    state = state.copyWith(
      fullName: fullName,
      age: age,
      dob: dob,
      gender: gender,
      bloodGroup: bloodGroup,
      phoneNumber: phoneNumber,
      generatedHealthId: generatedHealthId,
    );
  }
  
  void addReport(String path) {
    state = state.copyWith(reportPaths: [...state.reportPaths, path]);
  }

  void removeReport(String path) {
    final updated = state.reportPaths.where((p) => p != path).toList();
    state = state.copyWith(reportPaths: updated);
  }

  void updateEmergencyContact({
    String? name,
    String? phone,
    String? relationship,
  }) {
    state = state.copyWith(
      emergencyContactName: name,
      emergencyContactPhone: phone,
      emergencyRelationship: relationship,
    );
  }
  
  void toggleCondition(String condition) {
    final currentList = List<String>.from(state.selectedConditions);
    if (currentList.contains(condition)) {
      currentList.remove(condition);
    } else {
      currentList.add(condition);
    }
    state = state.copyWith(selectedConditions: currentList);
  }

  void updateOtherConditions(String value) {
    state = state.copyWith(otherConditions: value);
  }

  void updatePreferences({
    bool? medicineReminders,
    bool? emergencyLocationSharing,
    bool? caretakerAlerts,
  }) {
    state = state.copyWith(
      medicineReminders: medicineReminders,
      emergencyLocationSharing: emergencyLocationSharing,
      caretakerAlerts: caretakerAlerts,
    );
  }
}

final onboardingProvider = NotifierProvider<OnboardingNotifier, OnboardingState>(() {
  return OnboardingNotifier();
});
