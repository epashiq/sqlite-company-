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

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'company.db');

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

  @override
  Future<int> insertEmployee(EmployeeModel employee) {
    throw UnimplementedError();
  }
}
