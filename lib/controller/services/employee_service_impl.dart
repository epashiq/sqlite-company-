import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqlite_company/controller/services/employee_service.dart';
import 'package:sqlite_company/model/employee_model.dart';

class EmployeeServiceImpl implements EmployeeService {
  static final EmployeeServiceImpl _instance = EmployeeServiceImpl._internal();

  factory EmployeeServiceImpl() => _instance;

  EmployeeServiceImpl._internal();

  static Database? _database;

  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  //INITIALIZE DATABASE
  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'company.db');
    // CREATE TABLE
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE employees(

         id INTEGER PRIMARY KEY AUTOINCREMENT,
         name TEXT,
         department TEXT,
         salary INTEGER
        )      
     ''');
      },
    );
  }

  //INSERT EMPLOYEE
  @override
  Future<int> addEmployee(EmployeeModel employee) async {
    try {
      final dbClient = await db;

      return await dbClient.insert('employees', employee.toMap());
    } catch (e) {
      debugPrint('Failed to add employee');
      throw Exception('Failed to add employee');
    }
  }

  //GET EMPLOYEES
  @override
  Future<List<EmployeeModel>> fetchEmployees() async {
    try {
      final dbClient = await db;

      final result = await dbClient.query('employees');

      return result.map((e) => EmployeeModel.fromMap(e)).toList();
    } catch (e) {
      debugPrint('Failed to fetch employees');
      throw Exception('Failed to fetch employees');
    }
  }

  // UPDATE EMPLOYEES
  @override
  Future<int> updateEmployee(EmployeeModel employee) async {
    try {
      final dbClient = await db;

      return await dbClient.update('employees', employee.toMap(),
          where: 'id = ?', whereArgs: [employee.id]);
    } catch (e) {
      debugPrint('Failed to update employees');
      throw Exception('Failed to update employees');
    }
  }

  //DELETE EMPLOYEES
  @override
  Future<int> deleteEmployee(int id) async {
    try {
      final dbClient = await db;

      return await dbClient
          .delete('employees', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      debugPrint('Failed to delete employees');
      throw Exception('Failed to delete employees');
    }
  }

  Future closeDB() async {
    final dbClient = await db;
    await dbClient.close();
  }
}
