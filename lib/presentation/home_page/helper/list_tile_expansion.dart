import 'package:flutter/material.dart';
import 'package:todo_project/domain/model/list_tile_model.dart';

import '../../description_page/description_page.dart';
import 'list_item_widget.dart';

class ListTileExpansion extends StatelessWidget {
  final ListTileModel listTileModel;
  const ListTileExpansion({super.key, required this.listTileModel});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(15),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(15),
      ),
      collapsedBackgroundColor: Colors.amber,
      backgroundColor: Colors.lightBlue,
      title: Text(listTileModel.title),
      subtitle: SizedBox(height:30,child: Text(listTileModel.description, overflow: TextOverflow.ellipsis ,softWrap: true)),
      leading: CircleAvatar(
        backgroundColor: listTileModel.category.color,
        radius: 30,
        child: listTileModel.category.icon,
      ),
      trailing: listTileModel.isCompleted
          ? Text("Completed", style: TextStyle(color: Colors.green))
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Pending", style: TextStyle(color: Colors.yellow)),
                Text(
                  listTileModel.date,
                  style: TextStyle(color: Colors.yellow),
                ),
              ],
            ),
      children: [
        SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ListItemWidget(title: 'Description',icon: IconButton( onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>DescriptionPage(listTileModel: listTileModel,)));
              }, icon: Icon(Icons.menu),),),
              ListItemWidget(title: 'Update',icon: IconButton(onPressed: (){}, icon: Icon(Icons.edit)),),
              ListItemWidget(title: 'Delete',icon: IconButton(onPressed: (){}, icon: Icon(Icons.delete)),),
            ],
          ),
        ),
      ],
    );
  }
}
