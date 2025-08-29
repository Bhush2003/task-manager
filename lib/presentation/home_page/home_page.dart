import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_project/domain/model/category_model.dart';
import 'package:todo_project/domain/model/list_tile_model.dart';
import '../../appliction/controller/tasks_list_provider.dart';
import '../../data/damy_list/list_tile_model_list.dart';
import 'helper/bottom_navigation_bar.dart';
import 'helper/list_tile_expansion.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  // TextEditingController title=TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Manager App"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.filter_alt, size: 25)),
        ],
      ),
      body: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) {
          listTileModellist = ref.watch(tasksListProvider);
          return ListView.separated(
            padding: EdgeInsetsGeometry.all(10),
            shrinkWrap: true,
            itemCount: ref.watch(tasksListProvider).length,
            itemBuilder: (context, index) {
              return ListTileExpansion(listTileModel: listTileModellist[index]);
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 8);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          bottomSheet(context,ref);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
