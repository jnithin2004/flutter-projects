import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: DoctorApp()));

class DoctorApp extends StatelessWidget {
  final doctors = [
    {"name": "Cardiologist", "area": "Chennai", "fee": "Five Hundred Rupees"},
    {"name": "Dentist", "area": "Coimbatore", "fee": "Three Hundred Rupees"},
    {"name": "Neurologist", "area": "Madurai", "fee": "Six Hundred Rupees"},
  ];

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text("Doctor Appointments")),
        body: ListView(
          children: doctors.map((d) => ListTile(
            title: Text("${d['name']}"),
            subtitle: Text("Area: ${d['area']} | Fee: ${d['fee']}"),
            trailing: ElevatedButton(
              onPressed: () => showDialog(
                context: c,
                builder: (_) => AlertDialog(
                  title: Text("Booked!"),
                  content: Text(
                      "${d['name']} appointment in ${d['area']} confirmed.\nFee: ${d['fee']}"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: Text("OK"),
                    )
                  ],
                ),
              ),
              child: Text("Book"),
            ),
          )).toList(),
        ),
      );
}
