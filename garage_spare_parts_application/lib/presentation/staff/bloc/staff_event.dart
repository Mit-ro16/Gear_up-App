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
