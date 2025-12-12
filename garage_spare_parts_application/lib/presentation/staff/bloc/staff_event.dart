abstract class StaffEvent {}

class FetchStaff extends StaffEvent {
  final String role;
  FetchStaff(this.role);
}

class SearchStaffEvent extends StaffEvent {
  final String query;
  final String role;
  SearchStaffEvent(this.query, this.role);
}

class DeleteStaffEvent extends StaffEvent {
  final int id;
  DeleteStaffEvent(this.id);
}

class UpdateStaffEvent extends StaffEvent {
  final int id;
  final Map<String, dynamic> body;

  UpdateStaffEvent(this.id, this.body);
}



