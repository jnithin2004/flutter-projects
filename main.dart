import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: DoctorApp()));

class DoctorApp extends StatelessWidget {
  final doctors = [
    {"name": "Cardiologist", "time": "10:00-11:00"},
    {"name": "Dentist", "time": "12:00-13:00"},
    {"name": "Neurologist", "time": "14:00-15:00"},
  ];
  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: Text("Doctor Appointments"), backgroundColor: Colors.deepPurple),
    body: ListView(
      children: doctors.map((d) => ListTile(
        title: Text(d['name']!), subtitle: Text("Time: ${d['time']}"),
        trailing: ElevatedButton(
          onPressed: () => showDialog(context: c, builder: (_) =>
            AlertDialog(title: Text("Booked!"), content: Text("${d['name']} confirmed."),
              actions: [TextButton(onPressed: ()=>Navigator.pop(c), child: Text("OK"))])),
          child: Text("Book")),
      )).toList(),
    ),
  );
}


