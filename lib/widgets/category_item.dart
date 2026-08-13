import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.image,
    required this.categName,
    required this.bgColor,
  });

  final String image;
  final String categName;
  final int bgColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        CircleAvatar(
          radius: 50,
          backgroundColor: Color(bgColor),

          child: Image.asset(
            image,
          ),
        ),

        SizedBox(height: 6),

        Text(
          categName,
        ),
      ],
    );
  }
}