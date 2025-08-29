import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/model/category_model.dart';
import '../../domain/model/list_tile_model.dart';

final tasksListProvider =
    StateNotifierProvider<TasksListStateNotifier, List<ListTileModel>>((ref) {
      return TasksListStateNotifier();
    });

class TasksListStateNotifier extends StateNotifier<List<ListTileModel>> {
  TasksListStateNotifier() : super([]);

  void add(ListTileModel listTileModel) {
    state.add(listTileModel);
  }

  void update({
    String? title,
    String? description,
    CategoryModel? category,
    bool? isCompleted,
    String? date,
    required ListTileModel oldListTileModel,
  }) {
    ListTileModel newListTileModel=oldListTileModel.copyWith(title, description, category, isCompleted, date);
    int x=state.indexOf(oldListTileModel);
    state.insert(x, newListTileModel);
  }

  void delete(ListTileModel listTileModel){
    state.remove(listTileModel);
  }
}
