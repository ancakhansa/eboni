import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/consts.dart';


class CatalogueAppBar extends StatelessWidget implements PreferredSizeWidget{
  const CatalogueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // 
      automaticallyImplyLeading: false,
      backgroundColor: Color(0xFFEEEFE9),
      elevation: 0,
      title: Padding(
        padding: EdgeInsets.only(left: 16),
        child: Row(
          
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("assets/images/avatar-profile.png"),
              backgroundColor: Colors.transparent,
            ),
            SizedBox(width: 10),
            Text(
              "Cooky",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: textColor2,
              ),
            )
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications_none, color: Colors.black),
        )
      ],
    );
  }

  // Default syntax apabila ingin mengambil ukuran dari sebuah widget
  // yang mengimplement PreferredSizeWidget
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}