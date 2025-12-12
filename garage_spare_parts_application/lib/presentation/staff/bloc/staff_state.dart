import 'package:garage_spare_parts_application/data/model/staff_model.dart';

abstract class StaffState {}

class StaffInitial extends StaffState {}

class StaffLoading extends StaffState {}

class StaffLoaded extends StaffState {
  final List<StaffModel> staff;
  StaffLoaded(this.staff);
}

class StaffSuccess extends StaffState {
  final String message;
  StaffSuccess(this.message);
}

class StaffError extends StaffState {
  final String message;
  StaffError(this.message);
}
