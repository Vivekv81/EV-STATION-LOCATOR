import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'add_station_screen.dart';
import 'edit_station_screen.dart';
import '../../widgets/cards/station_card.dart';

class StationListScreen extends StatefulWidget {
  const StationListScreen({super.key});

  @override
  State<StationListScreen> createState() => _StationListScreenState();
}

class _StationListScreenState extends State<StationListScreen> {
  List<Map<String, dynamic>> stations = [];

  void addStation(String name, String price) {
    setState(() {
      stations.add({"name": name, "price": price, "active": true});
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Station Added")));
  }

  void deleteStation(int index) {
    setState(() => stations.removeAt(index));

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Station Deleted")));
  }

  void updateStation(int index, String name, String price) {
    setState(() {
      stations[index]["name"] = name;
      stations[index]["price"] = price;
    });
  }

  void toggleStation(int index, bool value) {
    setState(() {
      stations[index]["active"] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("My Stations"),
        backgroundColor: AppColors.primary,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddStationScreen(onAdd: addStation),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: stations.isEmpty
          ? const Center(child: Text("No stations added"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: stations.length,
              itemBuilder: (context, index) {
                final s = stations[index];

                return StationCard(
                  name: s["name"],
                  price: s["price"],
                  isActive: s["active"],
                  onDelete: () => deleteStation(index),
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditStationScreen(
                          station: s,
                          onUpdate: (name, price) =>
                              updateStation(index, name, price),
                        ),
                      ),
                    );
                  },
                  onToggle: (val) => toggleStation(index, val),
                );
              },
            ),
    );
  }
}