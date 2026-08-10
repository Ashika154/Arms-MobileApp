import 'package:equatable/equatable.dart';
import '../../data/models/allotment_model.dart';
import '../../data/models/circle_model.dart';
import '../../data/models/division_model.dart';

abstract class AllotmentState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Nothing happened yet
class AllotmentInitial extends AllotmentState {}

// Data is being fetched - show spinner
class AllotmentLoading extends AllotmentState {}

// Allotment list is ready - show list
class AllotmentLoaded extends AllotmentState {
  final List<AllotmentModel> allotments;

  AllotmentLoaded(this.allotments);

  @override
  List<Object?> get props => [allotments];
}

// Circles loaded - show in dropdown
class CirclesLoaded extends AllotmentState {
  final List<CircleModel> circles;

  CirclesLoaded(this.circles);

  @override
  List<Object?> get props => [circles];
}

// Divisions loaded - show in dropdown
class DivisionsLoaded extends AllotmentState {
  final List<DivisionModel> divisions;

  DivisionsLoaded(this.divisions);

  @override
  List<Object?> get props => [divisions];
}

// New allotment created successfully
class AllotmentCreated extends AllotmentState {
  final String message;

  AllotmentCreated(this.message);

  @override
  List<Object?> get props => [message];
}

// Something went wrong
class AllotmentError extends AllotmentState {
  final String message;

  AllotmentError(this.message);

  @override
  List<Object?> get props => [message];
}