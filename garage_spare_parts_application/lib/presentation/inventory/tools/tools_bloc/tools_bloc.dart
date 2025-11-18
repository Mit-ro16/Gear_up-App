import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/add_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/delete_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/get_all_tools_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/search_tool_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/tools_usecases/update_tool_usecase.dart';

import 'tools_event.dart';
import 'tools_state.dart';

class ToolsBloc extends Bloc<ToolsEvent, ToolsState> {

  ToolsBloc(
    this.getAllTools,
    this.deleteTool,
    this.updateTool,
    this.searchTools,
    this.addTool,
  ) : super(ToolsInitial()) {
    
    on<FetchTools>((event, emit) async {
      emit(ToolsLoading());
      final result = await getAllTools();

      result.fold(
        (f) => emit(ToolsError(f.message)),
        (list) => emit(ToolsLoaded(list)),
      );
    });

    
    on<SearchToolsEvent>((event, emit) async {
      emit(ToolsLoading());
      final result = await searchTools(event.query, event.factoryId);

      result.fold(
        (f) => emit(ToolsError(f.message)),
        (list) => emit(ToolsLoaded(list)),
      );
    });

    
    on<DeleteToolEvent>((event, emit) async {
      emit(ToolsLoading());
      final result = await deleteTool();

      result.fold((f) => emit(ToolsError(f.message)), (msg) {
        emit(ToolDeleted(msg));
        add(FetchTools()); 
      });
    });

    
    on<UpdateToolEvent>((event, emit) async {
      emit(ToolsLoading());

      final body = {
        "id": event.id,
        "toolName": event.toolName,
        "toolType": event.toolType,
        "toolCategory": event.toolCategory,
        "toolNature": event.toolNature,
        "quantity": event.quantity,
        "factoryId": event.factoryId,
      };

      final result = await updateTool(body);

      result.fold(
        (f) => emit(ToolsError(f.message)),
        (msg) => emit(ToolUpdated(msg)),
      );
    });

    
    on<AddToolEvent>((event, emit) async {
  emit(ToolsLoading());

  final result = await addTool(
    toolName: event.toolName,
    toolType: event.toolType,
    toolCategory: event.toolCategory,
    quantity: event.quantity,
    toolNature: event.toolNature,
    factoryId: event.factoryId, // ✅ include
  );

  result.fold(
    (f) => emit(ToolsError(f.message)),
    (msg) => emit(ToolAdded(msg)),
  );
});


  }
  final GetAllToolsUsecase getAllTools;
  final DeleteToolUsecase deleteTool;
  final UpdateToolUsecase updateTool;
  final SearchToolUsecase searchTools;
  final AddToolUsecase addTool;
}
