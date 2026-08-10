class AllotmentModel {
  final String allotId;
  final String allotType;         // type of allotment
  final String? circleId;         // which circle
  final String? divId;            // which division
  final String? subdivId;         // which subdivision
  final String? rangeId;          // which range
  final String officeType;        // APCCF, Circle, Division
  final String product;           // weapon name
  final String formFactor;        // weapon type
  final String? ammunitionId;
  final String serialNo;
  final String status1;           // allotment status
  final String? comment;          // optional remarks
  final String dateOfAllotment;
  final String? dateAllotEntered;
  final String? reasonForReturn;  // why weapon returned
  final String? returnDate;
  final String? returnDateEntered;
  final String? acId;
  final String invoiceNo;
  final String? ackId;            // acknowledgement id
  final String allotmentYear;
  final String? productReturnYear;
  final String modelNo;
  final String? omStatus;
  final String userOfficeId;
  final String allotedByOfficeId;
  final String? cader;            // officer cader
  final String? postDescription;
  final String? firstAllotedBy;
  final String? secondAllotedBy;
  final String? thirdAllotedBy;
  final String? latestAllotedBy;
  final String? currentLocation;
  final String? fac61No;          // FAC 61 form number
  final String? fac61Date;        // FAC 61 form date

  AllotmentModel({
    required this.allotId,
    required this.allotType,
    this.circleId,
    this.divId,
    this.subdivId,
    this.rangeId,
    required this.officeType,
    required this.product,
    required this.formFactor,
    this.ammunitionId,
    required this.serialNo,
    required this.status1,
    this.comment,
    required this.dateOfAllotment,
    this.dateAllotEntered,
    this.reasonForReturn,
    this.returnDate,
    this.returnDateEntered,
    this.acId,
    required this.invoiceNo,
    this.ackId,
    required this.allotmentYear,
    this.productReturnYear,
    required this.modelNo,
    this.omStatus,
    required this.userOfficeId,
    required this.allotedByOfficeId,
    this.cader,
    this.postDescription,
    this.firstAllotedBy,
    this.secondAllotedBy,
    this.thirdAllotedBy,
    this.latestAllotedBy,
    this.currentLocation,
    this.fac61No,
    this.fac61Date,
  });
}