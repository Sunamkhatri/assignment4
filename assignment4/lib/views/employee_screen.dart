import 'package:flutter/material.dart';
import '../models/employee.dart';

class EmployeeScreen extends StatefulWidget {
  @override
  _EmployeeScreenState createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  TextEditingController idController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController deptController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String selectedGender = 'Male';
  List<Employee> employeeList = [];

  void saveEmployee() {
    if (idController.text.isEmpty ||
        nameController.text.isEmpty ||
        deptController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    Employee newEmployee = Employee(
      employeeId: idController.text,
      fullName: nameController.text,
      gender: selectedGender,
      department: deptController.text,
      username: usernameController.text,
      password: passwordController.text,
    );

    setState(() {
      employeeList.add(newEmployee);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Employee saved successfully!')),
    );

    idController.clear();
    nameController.clear();
    deptController.clear();
    usernameController.clear();
    passwordController.clear();
    setState(() {
      selectedGender = 'Male';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Employee Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Employee ID'),
                  SizedBox(height: 6),
                  TextField(
                    controller: idController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Employee ID',
                    ),
                  ),
                  SizedBox(height: 16),

                  Text('Full Name'),
                  SizedBox(height: 6),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Full Name',
                    ),
                  ),
                  SizedBox(height: 16),

                  Text('Gender'),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'Male',
                        groupValue: selectedGender,
                        onChanged: (String? value) {
                          setState(() {
                            selectedGender = value!;
                          });
                        },
                      ),
                      Text('Male'),
                      SizedBox(width: 20),
                      Radio<String>(
                        value: 'Female',
                        groupValue: selectedGender,
                        onChanged: (String? value) {
                          setState(() {
                            selectedGender = value!;
                          });
                        },
                      ),
                      Text('Female'),
                    ],
                  ),
                  SizedBox(height: 16),

                  Text('Department'),
                  SizedBox(height: 6),
                  TextField(
                    controller: deptController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Department',
                    ),
                  ),
                  SizedBox(height: 16),

                  Text('Username'),
                  SizedBox(height: 6),
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Username',
                    ),
                  ),
                  SizedBox(height: 16),

                  Text('Password'),
                  SizedBox(height: 6),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Password',
                    ),
                  ),
                  SizedBox(height: 24),

                  Center(
                    child: ElevatedButton(
                      onPressed: saveEmployee,
                      child: Text('Save Employee'),
                    ),
                  ),

                  SizedBox(height: 30),

                  Text(
                    'Employee List',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  employeeList.isEmpty
                      ? Text('No employees added yet.')
                      : Column(
                          children: employeeList.map((Employee emp) {
                            return Card(
                              child: ListTile(
                                title: Text(emp.fullName),
                                subtitle: Text(
                                    '${emp.employeeId} - ${emp.department}'),
                                trailing: Text(emp.gender),
                              ),
                            );
                          }).toList(),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}