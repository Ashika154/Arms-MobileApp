class RangeModel {
  final String rangeId;
  final String subdivId;      // which subdivision it belongs to
  final String divId;         // which division it belongs to
  final String rangeEname;    // English name
  final String? rangeHname;   // Hindi name - optional
  final String? rangeType;
  final String? remark;
  final String? std;
  final String? phoneno;
  final String? mobileno;
  final String? faxno;
  final String? email;
  final String? updateOn;

  RangeModel({
    required this.rangeId,
    required this.subdivId,
    required this.divId,
    required this.rangeEname,
    this.rangeHname,
    this.rangeType,
    this.remark,
    this.std,
    this.phoneno,
    this.mobileno,
    this.faxno,
    this.email,
    this.updateOn,
  });
}