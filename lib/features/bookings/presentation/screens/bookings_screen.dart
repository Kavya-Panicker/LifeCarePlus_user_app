import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/router/app_routes.dart';
import '../providers/appointments_provider.dart';
import '../../data/models/appointment_model.dart';
import 'dart:math';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Bookings & Appointments"),
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: "Appointments"),
              Tab(text: "Find Doctors"),
              Tab(text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _AppointmentsTab(),
            _FindDoctorsTab(),
            _HistoryTab(),
          ],
        ),
      ),
    );
  }
}

class _AppointmentsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments = ref.watch(appointmentsProvider);
    final upcomingAppointments = appointments.where((a) => a.status == 'Upcoming').toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Search Bar
        TextField(
          decoration: InputDecoration(
            hintText: "Search doctors, hospitals...",
            prefixIcon: Icon(Icons.search, color: Theme.of(context).iconTheme.color),
            fillColor: Theme.of(context).inputDecorationTheme.fillColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 24),
        
        Text("Upcoming", style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        
        if (upcomingAppointments.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text("No upcoming appointments", style: AppTextStyles.bodyMedium),
            ),
          )
        else
          ...upcomingAppointments.map((appointment) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _AppointmentCard(
              doctorName: appointment.doctorName,
              specialization: appointment.specialization,
              hospital: appointment.hospital,
              date: appointment.date,
              time: appointment.time,
              appointmentNumber: appointment.appointmentNumber,
              patientsAhead: appointment.patientsAhead,
            ),
          )).toList(),
      ],
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final String doctorName;
  final String specialization;
  final String hospital;
  final String date;
  final String time;
  final int appointmentNumber;
  final int patientsAhead;

  final String? status;
  final Color? statusColor;

  const _AppointmentCard({
    required this.doctorName,
    required this.specialization,
    required this.hospital,
    required this.date,
    required this.time,
    required this.appointmentNumber,
    required this.patientsAhead,
    this.status,
    this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push(
          AppRoutes.appointmentDetails,
          extra: {
            'doctorName': doctorName,
            'specialization': specialization,
            'hospital': hospital,
            'date': date,
            'time': time,
            'appointmentNumber': appointmentNumber,
            'patientsAhead': patientsAhead,
            'showActions': status == null,
            'status': status,
            'statusColor': statusColor,
          },
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.cardBlueBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person, color: AppColors.cardBlueIcon, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctorName, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      specialization,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.primary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(hospital, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              if (status != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (statusColor ?? AppColors.primary).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: statusColor ?? AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                )
              else
                Icon(Icons.chevron_right, color: Theme.of(context).iconTheme.color),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
              const SizedBox(width: 8),
              Text(date, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(width: 16),
              Icon(Icons.access_time, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
              const SizedBox(width: 8),
              Text(time, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ],
      ),
    ),
    );
  }
}

class _FindDoctorsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Search Bar
        TextField(
          decoration: InputDecoration(
            hintText: "Search hospitals, specialists...",
            prefixIcon: Icon(Icons.search, color: Theme.of(context).iconTheme.color),
            fillColor: Theme.of(context).inputDecorationTheme.fillColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 24),
        
        Text("Nearby Hospitals", style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        
        _HospitalCard(
          name: "City General Hospital",
          address: "123 Main Street, Downtown",
          distance: "2.5 km",
          rating: 4.8,
          specialties: ["Cardiology", "Neurology", "Orthopedics"],
        ),
        const SizedBox(height: 16),
        _HospitalCard(
          name: "Metro Grace Hospital",
          address: "456 Oak Avenue, Midtown",
          distance: "3.2 km",
          rating: 4.6,
          specialties: ["Emergency Care", "Surgery", "Pediatrics"],
        ),
        
        const SizedBox(height: 24),
        Text("Top Specialists", style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        
        _DoctorCard(
          name: "Dr. Sarah Johnson",
          specialization: "Cardiologist",
          hospital: "City General Hospital",
          rating: 4.9,
          experience: "15 years",
          availableSlots: "3 slots today",
        ),
        const SizedBox(height: 16),
        _DoctorCard(
          name: "Dr. Michael Chen",
          specialization: "Neurologist",
          hospital: "Metro Grace Hospital",
          rating: 4.7,
          experience: "12 years",
          availableSlots: "5 slots tomorrow",
        ),
      ],
    );
  }
}

class _HospitalCard extends StatelessWidget {
  final String name;
  final String address;
  final String distance;
  final double rating;
  final List<String> specialties;

  const _HospitalCard({
    required this.name,
    required this.address,
    required this.distance,
    required this.rating,
    required this.specialties,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.cardBlueBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.local_hospital, color: AppColors.cardBlueIcon, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: Theme.of(context).textTheme.bodySmall?.color),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            address,
                            style: Theme.of(context).textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: AppColors.warning),
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.directions_car, size: 14, color: Theme.of(context).textTheme.bodySmall?.color),
              const SizedBox(width: 4),
              Text(distance, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: specialties.map((specialty) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                specialty,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontSize: 11,
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    useRootNavigator: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => _BookingBottomSheet(
                      doctorName: "General Staff",
                      specialization: specialties.isNotEmpty ? specialties.first : "General",
                      hospital: name,
                    ),
                  );
                },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Book Appointment"),
            ),
          ),
        ],
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final String name;
  final String specialization;
  final String hospital;
  final double rating;
  final String experience;
  final String availableSlots;

  const _DoctorCard({
    required this.name,
    required this.specialization,
    required this.hospital,
    required this.rating,
    required this.experience,
    required this.availableSlots,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.cardGreenBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person, color: AppColors.cardGreenIcon, size: 30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      specialization,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.primary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.local_hospital, size: 12, color: Theme.of(context).textTheme.bodySmall?.color),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            hospital,
                            style: Theme.of(context).textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: AppColors.warning),
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.work_outline, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
                  const SizedBox(width: 6),
                  Text(experience, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  availableSlots,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.success,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useRootNavigator: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => _BookingBottomSheet(
                    doctorName: name,
                    specialization: specialization,
                    hospital: hospital,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Book Appointment"),
            ),
          ),
        ],
      ),
    );
  }
}
class _HistoryTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Search Bar
        TextField(
          decoration: InputDecoration(
            hintText: "Search history...",
            prefixIcon: Icon(Icons.search, color: Theme.of(context).iconTheme.color),
            fillColor: Theme.of(context).inputDecorationTheme.fillColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 24),
        
        Text("Previous Appointments", style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        
        _AppointmentCard(
          doctorName: "Dr. Emily Brown",
          specialization: "Dermatologist",
          hospital: "Skin Care Clinic",
          date: "Sun, Oct 15",
          time: "11:30 AM",
          appointmentNumber: 5,
          patientsAhead: 0,
          status: "Completed",
          statusColor: AppColors.success,
        ),
        const SizedBox(height: 16),
        _AppointmentCard(
          doctorName: "Dr. Robert Smith",
          specialization: "General Physician",
          hospital: "City General Hospital",
          date: "Fri, Oct 10",
          time: "09:00 AM",
          appointmentNumber: 2,
          patientsAhead: 0,
          status: "Completed",
          statusColor: AppColors.success,
        ),
        const SizedBox(height: 16),
        _AppointmentCard(
          doctorName: "Dr. Sarah Wilson",
          specialization: "Cardiologist",
          hospital: "City General Hospital",
          date: "Mon, Oct 02",
          time: "10:00 AM",
          appointmentNumber: 21,
          patientsAhead: 0,
          status: "Cancelled",
          statusColor: AppColors.error,
        ),
      ],
    );
  }
}
class _BookingBottomSheet extends ConsumerStatefulWidget {
  final String doctorName;
  final String specialization;
  final String hospital;

  const _BookingBottomSheet({
    required this.doctorName,
    required this.specialization,
    required this.hospital,
  });

  @override
  ConsumerState<_BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends ConsumerState<_BookingBottomSheet> {
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  String selectedTime = "10:00 AM";

  final List<String> timeSlots = [
    "09:00 AM", "10:00 AM", "11:00 AM",
    "02:00 PM", "03:00 PM", "04:00 PM"
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text("Select Date & Time", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("Book your session with ${widget.doctorName}", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 32),
          
          Text("Available Dates", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              itemBuilder: (context, index) {
                final date = DateTime.now().add(Duration(days: index + 1));
                final isSelected = DateUtils.isSameDay(date, selectedDate);
                
                return GestureDetector(
                  onTap: () => setState(() => selectedDate = date),
                  child: Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('EEE').format(date),
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          date.day.toString(),
                          style: AppTextStyles.titleMedium.copyWith(
                            color: isSelected ? Colors.white : Theme.of(context).textTheme.titleMedium?.color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 32),
          Text("Available Time Slots", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: timeSlots.map((time) {
              final isSelected = time == selectedTime;
              return GestureDetector(
                onTap: () => setState(() => selectedTime = time),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor),
                  ),
                  child: Text(
                    time,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final newAppointment = Appointment(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  doctorName: widget.doctorName,
                  specialization: widget.specialization,
                  hospital: widget.hospital,
                  date: DateFormat('EEE, MMM d').format(selectedDate),
                  time: selectedTime,
                  appointmentNumber: Random().nextInt(50) + 1,
                  patientsAhead: Random().nextInt(10),
                );
                
                ref.read(appointmentsProvider.notifier).addAppointment(newAppointment);
                
                context.pop();
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("Appointment Booked Successfully!"),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text("Confirm Booking", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
