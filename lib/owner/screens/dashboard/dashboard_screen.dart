import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../widgets/cards/dashboard_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // FAKE DATA
    int totalBookings = 24;
    int todayRevenue = 1200;
    int monthlyRevenue = 32000;
    double utilization = 0.7;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DashboardCard(
              title: "Total Bookings",
              value: totalBookings.toString(),
              icon: Icons.book,
            ),
            DashboardCard(
              title: "Today's Revenue",
              value: "₹$todayRevenue",
              icon: Icons.currency_rupee,
            ),
            DashboardCard(
              title: "Monthly Revenue",
              value: "₹$monthlyRevenue",
              icon: Icons.bar_chart,
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text("Charger Utilization"),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: utilization,
                    minHeight: 10,
                    backgroundColor: Colors.grey[300],
                    color: Colors.green,
                  ),
                  const SizedBox(height: 5),
                  Text("${(utilization * 100).toInt()}%"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}