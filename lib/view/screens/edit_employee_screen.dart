import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_company/controller/provider/employee_provider.dart';
import 'package:sqlite_company/model/employee_model.dart';
import 'package:sqlite_company/view/widgets/textform_field_widget.dart';

class EditEmployeeScreen extends StatefulWidget {
  final EmployeeModel employee;
  const EditEmployeeScreen({super.key, required this.employee});

  @override
  State<EditEmployeeScreen> createState() => _EditEmployeeScreenState();
}

class _EditEmployeeScreenState extends State<EditEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController designationController;
  late TextEditingController salaryController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.employee.name);
    designationController =
        TextEditingController(text: widget.employee.department);
    salaryController =
        TextEditingController(text: widget.employee.salary.toString());
  }

  @override
  void dispose() {
    nameController.dispose();
    designationController.dispose();
    salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final employeeProvider = Provider.of<EmployeeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: const Text(
          'Edit Employee',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextformFieldWidget(
                    hintText: 'Name', controller: nameController),
                const SizedBox(height: 10),
                TextformFieldWidget(
                    hintText: 'Department', controller: designationController),
                const SizedBox(height: 10),
                TextformFieldWidget(
                  hintText: 'Salary',
                  controller: salaryController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final updatedEmployee = EmployeeModel(
                          id: widget.employee.id,
                          name: nameController.text.trim(),
                          department: designationController.text.trim(),
                          salary:
                              int.tryParse(salaryController.text.trim()) ?? 0,
                        );
                        await employeeProvider.updateEmployee(updatedEmployee);
                        Navigator.pop(context);
                      }
                    },
                    child: const Text(
                      'Update',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                )
              ],
            )),
      ),
    );
  }
}
