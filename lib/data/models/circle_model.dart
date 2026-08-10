class CircleModel {
  final String circleId;
  final String circleEname;    // English name
  final String? circleHname;   // Hindi name - optional
  final String? circleType;
  final String? std;           // STD code
  final String? phoneno;
  final String? mobileno;
  final String? faxno;
  final String? email;
  final String? remark;
  final String? updateOn;
  final String? designation;
  final String? empName;

  CircleModel({
    required this.circleId,
    required this.circleEname,
    this.circleHname,
    this.circleType,
    this.std,
    this.phoneno,
    this.mobileno,
    this.faxno,
    this.email,
    this.remark,
    this.updateOn,
    this.designation,
    this.empName,
  });
}