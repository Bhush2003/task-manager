import 'package:flutter/material.dart';
import 'package:todo_project/domain/model/list_tile_model.dart';

import '../home_page/helper/list_item_widget.dart';

class DescriptionPage extends StatefulWidget {
  final ListTileModel listTileModel;
  const DescriptionPage({super.key, required this.listTileModel});

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Description"),backgroundColor: Colors.blue,),
      body: Column(
        children: [
          SizedBox(height: 10,),
          widget.listTileModel.isCompleted
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.circle, color: Colors.green),
                    Text("Completed"),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.circle, color: Colors.yellow),
                    Text("Pending"),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: 450,
            height: 70,
            padding: EdgeInsetsGeometry.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.blue[100],
              border: Border.all(width: 4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Title",style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),),
                Container(child: Text(widget.listTileModel.title,style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),)),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.blue[100],
              border: Border.all(width: 4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Description",style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),),
                SizedBox(width: 10),
                Container(
                  width: 280,
                  alignment: Alignment.center,
                  child: Text(
                    widget.listTileModel.description,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
