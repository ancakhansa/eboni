import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';

class FavButton extends StatelessWidget {
  final ProductsModel product;

  const FavButton({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    bool isFavorite = true;

    return IconButton(
      onPressed: () {
        if (isFavorite =true) {
          // todo: dari provider, untuk memutuskan dia warna apa dan itemnya masuk kemana ketika ia true
        } else {
          // todo: masukkan kode untuk logika penambahan item 
        }
      },
      icon: Icon(
        Icons.favorite,
        color: Colors.red,
      ),
    );
  }
}