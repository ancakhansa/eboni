import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';
import 'package:flutter_application_1/utils/consts.dart';
import 'package:flutter_application_1/views/detail/components/add_to_cart.dart';
import 'package:flutter_application_1/views/detail/components/color_and_size.dart';
import 'package:flutter_application_1/views/detail/components/description.dart';
import 'package:flutter_application_1/views/detail/components/fav_button.dart';
import 'package:flutter_application_1/views/detail/components/product_title.dart';

class DetailScreen extends StatefulWidget {
  final ProductsModel product;

  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int quantity = 0;

  void increment() {
    setState(() {
      quantity++;
    });
  }

  void decrement() {
    setState(() {
      if (quantity > 1) quantity--;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: widget.product.color,
      appBar: AppBar(
        backgroundColor: widget.product.color,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: textColor1),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined, color: textColor1),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: size.height,
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: size.height * 0.38),
                    padding: EdgeInsets.only(
                      top: defaultPadding,
                      left: 25,
                      right: defaultPadding,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 50),
                        ColorAndSize(product: widget.product),
                        SizedBox(height: defaultPadding),
                        Description(product: widget.product),
                        SizedBox(height: 20),


                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: decrement,
                                  icon: Icon(Icons.remove_circle_outline),
                                ),
                                Text(
                                  quantity.toString().padLeft(2, "0"),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  onPressed: increment,
                                  icon: Icon(Icons.add_circle_outline),
                                ),
                              ],
                            ),

                            FavButton(product: widget.product),
                          ],
                        ),
                        SizedBox(height: 20),

                        AddToCart(product: widget.product, quantity: quantity),
                      ],
                    ),
                  ),
                  Positioned(
                    top: size.height * 0.10,
                    left: defaultPadding,
                    right: 1,
                    child: ProductTitle(product: widget.product),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
