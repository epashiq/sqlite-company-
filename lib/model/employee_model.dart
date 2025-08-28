
// ignore_for_file: public_member_api_docs, sort_constructors_first
class EmployeeModel {
  final int? id;
  final String name;
  final String department;
  final int salary;
  EmployeeModel({
    this.id,
    required this.name,
    required this.department,
    required this.salary,
  });


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'department': department,
      'salary': salary,
    };
  }

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      id: map['id'] != null ? map['id'] as int : null,
      name: map['name'] ?? '',
      department: map['department'] ?? '',
      salary: map['salary'] as int,
    );
  }

}
