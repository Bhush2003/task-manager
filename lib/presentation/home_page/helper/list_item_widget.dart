import 'package:flutter/material.dart';

class ListItemWidget extends StatelessWidget {
  final String title;
  final IconButton icon;
  const ListItemWidget({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[300],
          child: icon,
        ),
        SizedBox(
          height: 6,
        ),
        Text(title),
      ],
    );
  }
}
