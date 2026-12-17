import '../models/app_state.dart';
import '../actions/module_actions.dart';

AppState appReducer(AppState state, dynamic action) {
  if (action is CompleteModuleAction) {
    if (!state.doneModuleList.contains(action.moduleName)) {
      final updatedList = List<String>.from(state.doneModuleList)
        ..add(action.moduleName);
      return state.copyWith(doneModuleList: updatedList);
    }
  }
  return state;
}
