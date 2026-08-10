class DivisionModel {
  final String divId;
  final String circleId;      // which circle it belongs to
  final String divEname;      // English name
  final String? divHname;     // Hindi name - optional
  final String? districtCode;
  final String? std;
  final String? phoneno;
  final String? mobileno;
  final String? faxno;
  final String? email;
  final String? remark;
  final String? updateOn;
  final String? names;

  DivisionModel({
    required this.divId,
    required this.circleId,
    required this.divEname,
    this.divHname,
    this.districtCode,
    this.std,
    this.phoneno,
    this.mobileno,
    this.faxno,
    this.email,
    this.remark,
    this.updateOn,
    this.names,
  });
}