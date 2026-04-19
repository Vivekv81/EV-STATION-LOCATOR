import 'package:flutter/material.dart';
import 'owner/screens/auth/login_screen.dart';
import 'owner/screens/dashboard/dashboard_screen.dart';
import 'owner/screens/stations/station_list_screen.dart';
import 'owner/screens/bookings/booking_requests_screen.dart';
import 'owner/screens/profile/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // ❌ removed const here
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // OK now
    );
  }
}

class OwnerHome extends StatefulWidget {
  const OwnerHome({super.key});

  @override
  State<OwnerHome> createState() => _OwnerHomeState();
}

class _OwnerHomeState extends State<OwnerHome> {
  int index = 0;

  final List<Widget> screens = [
    const DashboardScreen(),
    const StationListScreen(),
    const BookingRequestsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.green,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.ev_station), label: "Stations"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Bookings"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}