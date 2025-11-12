import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(MaterialApp(home: EMIApp()));

class EMIApp extends StatefulWidget {
  @override
  State<EMIApp> createState() => _EMIAppState();
}

class _EMIAppState extends State<EMIApp> {
  final p = TextEditingController(), r = TextEditingController(), n = TextEditingController();
  String result = "";

  void calc() {
    double P = double.parse(p.text), R = double.parse(r.text), N = double.parse(n.text);
    double rate = R / 12 / 100, emi = (P * rate * pow(1 + rate, N)) / (pow(1 + rate, N) - 1);
    setState(() => result = "EMI: ₹${emi.toStringAsFixed(2)}");
  }

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: Text("EMI Calculator")),
        body: Column(children: [
          TextField(controller: p, decoration: InputDecoration(labelText: "Loan Amount")),
          TextField(controller: r, decoration: InputDecoration(labelText: "Interest Rate")),
          TextField(controller: n, decoration: InputDecoration(labelText: "Tenure (Months)")),
          ElevatedButton(onPressed: calc, child: Text("Calculate")),
          Text(result)
        ]),
      );
}
