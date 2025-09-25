import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';
import 'package:flutter_application_1/utils/consts.dart';
import 'package:flutter_application_1/views/detail/components/color_picker.dart';


class ColorAndSize extends StatelessWidget {
  final ProductsModel product;

  const ColorAndSize({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Colors", style: TextStyle(color: textColor1)),
              Row(
                children: [
                  ColorPicker(color: Color(0xFF90B4C6), isSelected: true),
                  ColorPicker(color: Color(0xFFFCEABF), isSelected: false),
                  ColorPicker(color: Color(0xFF989493), isSelected: false),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Size",
                style: TextStyle(
                  color: textColor1
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: textColor1
                  ),
                  children:[
                    TextSpan(
                      text: "${product.size} oz",
                      style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(fontWeight: FontWeight.bold)
                  )
                  ] 
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}