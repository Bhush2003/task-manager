import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_project/domain/model/category_model.dart';
import 'package:todo_project/domain/model/list_tile_model.dart';

import '../../../appliction/controller/tasks_list_provider.dart';

void bottomSheet(BuildContext context,WidgetRef ref) {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  showModalBottomSheet(
    context: context,
    builder: (context) {
      return BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Container(
            height: 550,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: titleController,
                    maxLines: 1,
                    maxLength: 20,
                    decoration: InputDecoration(
                      hintText: "Enter title",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  TextFormField(
                    controller: descriptionController,
                    maxLines: 6,
                    maxLength: 500,
                    decoration: InputDecoration(
                      hintText: "Enter description",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text("Add Category"),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text("Choose Date"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      ref.read(tasksListProvider.notifier).add(ListTileModel(isCompleted: false, description: descriptionController.text, date: "22/2/1", title: titleController.text, category: CategoryModel(color: Colors.white, icon: Icon(Icons.add))));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: Size(400, 60)
                    ),
                    child: Text("Add Task"),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
