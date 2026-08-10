import 'package:bloc/bloc.dart';
import '../../data/models/allotment_model.dart';
import '../../data/services/mock_data_service.dart';
import 'allotment_event.dart';
import 'allotment_state.dart';

class AllotmentBloc extends Bloc<AllotmentEvent, AllotmentState> {

  // MockDataService to get data
  final MockDataService _mock = MockDataService();

  AllotmentBloc() : super(AllotmentInitial()) {
    on<LoadAllotments>(_onLoadAllotments);
    on<LoadCircles>(_onLoadCircles);
    on<LoadDivisions>(_onLoadDivisions);
    on<CreateAllotment>(_onCreateAllotment);
  }

  // ─── LOAD ALL ALLOTMENTS ──────────────────────────────────
  Future<void> _onLoadAllotments(
      LoadAllotments event,
      Emitter<AllotmentState> emit,
      ) async {

    emit(AllotmentLoading());

    try {
      // get allotments from mock service
      final allotments = await _mock.getAllotments();

      emit(AllotmentLoaded(allotments));

    } catch (e) {
      emit(AllotmentError('Failed to load allotments'));
    }
  }

  // ─── LOAD CIRCLES ─────────────────────────────────────────
  Future<void> _onLoadCircles(
      LoadCircles event,
      Emitter<AllotmentState> emit,
      ) async {

    emit(AllotmentLoading());

    try {
      // get all circles for dropdown
      final circles = await _mock.getCircles();

      emit(CirclesLoaded(circles));

    } catch (e) {
      emit(AllotmentError('Failed to load circles'));
    }
  }

  // ─── LOAD DIVISIONS ───────────────────────────────────────
  // loads only divisions of selected circle
  Future<void> _onLoadDivisions(
      LoadDivisions event,
      Emitter<AllotmentState> emit,
      ) async {

    emit(AllotmentLoading());

    try {
      // pass circleId to get only that circle's divisions
      final divisions = await _mock.getDivisions(
        circleId: event.circleId,
      );

      emit(DivisionsLoaded(divisions));

    } catch (e) {
      emit(AllotmentError('Failed to load divisions'));
    }
  }

  // ─── CREATE ALLOTMENT ─────────────────────────────────────
  Future<void> _onCreateAllotment(
      CreateAllotment event,
      Emitter<AllotmentState> emit,
      ) async {

    emit(AllotmentLoading());

    try {
      // create AllotmentModel from event data
      final allotment = AllotmentModel(
        allotId: DateTime.now()
            .millisecondsSinceEpoch.toString(),
        allotType: event.allotType,
        officeType: event.allotType,
        product: event.product,
        formFactor: event.formFactor,
        serialNo: event.serialNo,
        status1: 'Active',
        dateOfAllotment: DateTime.now()
            .toString().substring(0, 10),
        invoiceNo: event.invoiceNo,
        allotmentYear: event.allotmentYear,
        modelNo: event.modelNo,
        userOfficeId: event.userOfficeId,
        allotedByOfficeId: event.allotedByOfficeId,
        circleId: event.circleId,
        divId: event.divId,
        comment: event.comment,
      );

      // save to mock service
      await _mock.createAllotment(allotment);

      // show success message
      emit(AllotmentCreated(
        'Product allotted successfully!',
      ));

    } catch (e) {
      emit(AllotmentError(
        e.toString().replaceAll('Exception: ', ''),
      ));
    }
  }
}