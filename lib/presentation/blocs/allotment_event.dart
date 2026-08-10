import 'package:equatable/equatable.dart';

abstract class AllotmentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// When allotment screen opens - load all allotments
class LoadAllotments extends AllotmentEvent {}

// When user selects Circle - load its divisions
class LoadCircles extends AllotmentEvent {}

// When user selects a circle from dropdown
// load divisions belonging to that circle
class LoadDivisions extends AllotmentEvent {
  final String circleId;

  LoadDivisions(this.circleId);

  @override
  List<Object?> get props => [circleId];
}

// When user submits allotment form
class CreateAllotment extends AllotmentEvent {
  final String serialNo;
  final String product;
  final String formFactor;
  final String allotType;    // Circle or Division
  final String? circleId;
  final String? divId;
  final String invoiceNo;
  final String modelNo;
  final String allotmentYear;
  final String userOfficeId;
  final String allotedByOfficeId;
  final String? comment;

  CreateAllotment({
    required this.serialNo,
    required this.product,
    required this.formFactor,
    required this.allotType,
    this.circleId,
    this.divId,
    required this.invoiceNo,
    required this.modelNo,
    required this.allotmentYear,
    required this.userOfficeId,
    required this.allotedByOfficeId,
    this.comment,
  });

  @override
  List<Object?> get props => [serialNo, allotType];
}