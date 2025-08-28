import 'package:sqflite/sqflite.dart';
import 'package:sqlite_company/controller/services/employee_service.dart';
import 'package:sqlite_company/model/employee_model.dart';

class EmployeeServiceImpl implements EmployeeService{

  static final EmployeeServiceImpl _instance = EmployeeServiceImpl._internal();

  factory EmployeeServiceImpl()=> _instance;

  EmployeeServiceImpl._internal();

  static Database? _database;

  Future<Database> get db async {

    if(_database!=null)return _database!;


   return _database!;
  }

  
  @override
  Future<int> insertEmployee(EmployeeModel employee) {
    throw UnimplementedError();
  }

}