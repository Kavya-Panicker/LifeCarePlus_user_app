import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  final String id;
  final String doctorName;
  final String specialization;
  final String hospital;
  final String date;
  final String time;
  final int appointmentNumber;
  final int patientsAhead;
  final String status;

  const Appointment({
    required this.id,
    required this.doctorName,
    required this.specialization,
    required this.hospital,
    required this.date,
    required this.time,
    required this.appointmentNumber,
    required this.patientsAhead,
    this.status = 'Upcoming',
  });

  @override
  List<Object?> get props => [
        id,
        doctorName,
        specialization,
        hospital,
        date,
        time,
        appointmentNumber,
        patientsAhead,
        status,
      ];

  Appointment copyWith({
    String? id,
    String? doctorName,
    String? specialization,
    String? hospital,
    String? date,
    String? time,
    int? appointmentNumber,
    int? patientsAhead,
    String? status,
  }) {
    return Appointment(
      id: id ?? this.id,
      doctorName: doctorName ?? this.doctorName,
      specialization: specialization ?? this.specialization,
      hospital: hospital ?? this.hospital,
      date: date ?? this.date,
      time: time ?? this.time,
      appointmentNumber: appointmentNumber ?? this.appointmentNumber,
      patientsAhead: patientsAhead ?? this.patientsAhead,
      status: status ?? this.status,
    );
  }
}
