import 'package:flutter/material.dart';
import 'package:sqlite_company/controller/services/employee_service_impl.dart';
import 'package:sqlite_company/model/employee_model.dart';

class EmployeeProvider with ChangeNotifier {
  EmployeeServiceImpl employeeServiceImpl = EmployeeServiceImpl();
  List<EmployeeModel> employees = [];
  bool isLoading = false;

  TextEditingController namecontroller = TextEditingController();
  TextEditingController departmentcontroller = TextEditingController();
  TextEditingController salarycontroller = TextEditingController();

  Future<void> addEmployee() async {
    final name = namecontroller.text.trim();
    final dept = departmentcontroller.text.trim();
    final salary = int.tryParse(salarycontroller.text.trim());

    final newEmployee =
        EmployeeModel(name: name, department: dept, salary: salary!);

    await employeeServiceImpl.addEmployee(newEmployee);
    employees.insert(0, newEmployee);

    clearControllers();
    
    notifyListeners();

    // await fetchEmployees();
  }

  Future<void> fetchEmployees() async {
    try {
      isLoading = true;
      notifyListeners();

      final result = await employeeServiceImpl.fetchEmployees();
      employees = result;
    } catch (e) {
      debugPrint("Error fetching employees: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateEmployee(EmployeeModel employee) async {
    await employeeServiceImpl.updateEmployee(employee);
    await fetchEmployees();
  }

  Future<void> deleteEmployee(int id) async {
    await employeeServiceImpl.deleteEmployee(id);
    await fetchEmployees();
  }

  void clearControllers() {
    namecontroller.clear();
    departmentcontroller.clear();
    salarycontroller.clear();
    notifyListeners();
  }
}
