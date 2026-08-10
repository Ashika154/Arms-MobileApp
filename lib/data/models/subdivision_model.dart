class SubDivisionModel {
  final String subdivId;
  final String divId;          // which division it belongs to
  final String subdivEname;    // English name
  final String? subdivHname;   // Hindi name - optional
  final String? remark;
  final String? std;
  final String? phoneno;
  final String? mobileno;
  final String? faxno;
  final String? email;
  final String? updateOn;

  SubDivisionModel({
    required this.subdivId,
    required this.divId,
    required this.subdivEname,
    this.subdivHname,
    this.remark,
    this.std,
    this.phoneno,
    this.mobileno,
    this.faxno,
    this.email,
    this.updateOn,
  });
}