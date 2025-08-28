import 'package:flutter/foundation.dart';
import 'package:sqlite_company/controller/services/employee_service_impl.dart';
import 'package:sqlite_company/model/employee_model.dart';

class EmployeeProvider with ChangeNotifier {
  EmployeeServiceImpl employeeServiceImpl = EmployeeServiceImpl();
  List<EmployeeModel> employees = [];
  bool isLoading = false;

  Future<void> addEmployee(EmployeeModel employee) async {
    await employeeServiceImpl.addEmployee(employee);

    await fetchEmployees();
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
}
