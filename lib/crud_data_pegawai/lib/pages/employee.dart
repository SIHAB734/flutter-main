import 'package:flutter/material.dart';
import '../models/employee_model.dart';

class Employee extends StatelessWidget {
  final data = [
    EmployeeModel(
      id: '1',
      employeeName: 'Deny Hidayatullah',
      employeeSalary: '320800',
      employeeAge: '54',
      profileImage: '',
    ),
    EmployeeModel(
      id: '2',
      employeeName: 'Arie Gunawan',
      employeeSalary: '40000',
      employeeAge: '45',
      profileImage: '',
    ),
    EmployeeModel(
      id: '3',
      employeeName: 'Sari Ningsih',
      employeeSalary: '120000',
      employeeAge: '60',
      profileImage: '',
    ),
    EmployeeModel(
      id: '4',
      employeeName: 'Dhieka A Lantana',
      employeeSalary: '28000',
      employeeAge: '37',
      profileImage: '',
    ),
  ];

  Employee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karyawan GRID'),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, i) {
          return Card(
            elevation: 8,
            child: ListTile(
              title: Text(
                data[i].employeeName,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Umur: ${data[i].employeeAge}'),
              trailing: Text('Rp ${data[i].employeeSalary}'),
            ),
          );
        },
      ),
    );
  }
}