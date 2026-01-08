import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/appointment_model.dart';
import 'dart:math';

class AppointmentsNotifier extends Notifier<List<Appointment>> {
  @override
  List<Appointment> build() {
    // Initial hardcoded data
    return [
      const Appointment(
        id: '1',
        doctorName: "Dr. Sarah Wilson",
        specialization: "Cardiologist",
        hospital: "City General Hospital",
        date: "Mon, Oct 24",
        time: "10:00 AM",
        appointmentNumber: 24,
        patientsAhead: 3,
      ),
      const Appointment(
        id: '2',
        doctorName: "Dr. James Lee",
        specialization: "Orthopedic",
        hospital: "City General Hospital",
        date: "Wed, Oct 26",
        time: "2:30 PM",
        appointmentNumber: 12,
        patientsAhead: 0,
      ),
    ];
  }

  void addAppointment(Appointment appointment) {
    state = [...state, appointment];
  }

  void cancelAppointment(String id) {
    state = state.map((a) => a.id == id ? a.copyWith(status: 'Cancelled') : a).toList();
  }
}

final appointmentsProvider = NotifierProvider<AppointmentsNotifier, List<Appointment>>(() {
  return AppointmentsNotifier();
});
