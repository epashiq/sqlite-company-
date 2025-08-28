import 'package:sqlite_company/model/employee_model.dart';

abstract class EmployeeService {
    Future<int> insertEmployee(EmployeeModel employee);

}