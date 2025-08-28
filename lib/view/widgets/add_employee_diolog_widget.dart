import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_company/controller/provider/employee_provider.dart';
import 'package:sqlite_company/view/widgets/textform_field_widget.dart';

class AddEmployeeDiologWidget extends StatelessWidget {
  const AddEmployeeDiologWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeProvider = Provider.of<EmployeeProvider>(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add Employee',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(height: 20),
              TextformFieldWidget(
                hintText: 'Name',
                controller: employeeProvider.namecontroller,
              ),
              const SizedBox(height: 15),
              TextformFieldWidget(
                hintText: 'Department',
                controller: employeeProvider.departmentcontroller,
              ),
              const SizedBox(height: 15),
              TextformFieldWidget(
                hintText: 'Salary',
                controller: employeeProvider.salarycontroller,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      employeeProvider.addEmployee();
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Add",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
