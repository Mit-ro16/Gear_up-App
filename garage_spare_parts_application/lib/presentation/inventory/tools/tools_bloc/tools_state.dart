import 'package:garage_spare_parts_application/data/model/tools_model.dart';

abstract class ToolsState {}

class ToolsInitial extends ToolsState {}

class ToolsLoading extends ToolsState {}

class ToolsLoaded extends ToolsState {
  final List<ToolModel> tools;
  ToolsLoaded(this.tools);
}

class ToolsError extends ToolsState {
  final String message;
  ToolsError(this.message);
}

class ToolAdded extends ToolsState {
  final String message;
  ToolAdded(this.message);
}

class ToolUpdated extends ToolsState {
  final String message;
  ToolUpdated(this.message);
}

class ToolDeleted extends ToolsState {
  final String message;
  ToolDeleted(this.message);
}
