import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';

final List<ProductsModel> products = [
  ProductsModel(
    id: 1,
    title: "Eboni Happiness - \nLovely",
    // data asli berformat int
    price: 433800,
    // data yang sudah dikonversimenjadi string
    size: 34,
    description: "Jam tangan dengan desain simple namun elegan, menghadirkan nuansa manis dan penuh keceriaan. Cocok untuk melengkapi gaya sehari-hari dengan sentuhan lovely yang timeless.",
    image: "assets/images/eboni/eboni-1.png",
    color: const Color(0xFFE1EFF9)),
  ProductsModel(
    id: 2,
    title: "Eboni Happiness - \nSweet",
    price: 349500,
    size: 34,
    description: "Jam tangan dengan sentuhan manis dan lembut, menghadirkan kesan hangat yang cocok dipadukan dengan gaya santai maupun formal.",
    image: "assets/images/eboni/eboni-2.png",
    color: const Color(0xFFE4F2F0)),
  ProductsModel(
    id: 3,
    title: "Eboni Happiness - \nDelight",
    price: 425500,
    size: 34,
    description: "Jam tangan yang memancarkan keceriaan dan energi positif, cocok untuk menemani setiap momen penuh kebahagiaan.",
    image: "assets/images/eboni/eboni-3.png",
    color: const Color(0xFFD0C3C7)),
  ProductsModel(
    id: 4,
    title: "Eboni Happiness - \nGlory",
    price: 578000,
    size: 34,
    description: "Eboni Happiness – Glory adalah jam tangan yang melambangkan kemewahan dan pencapaian hidup. Dengan desain elegan yang berkelas, setiap detik terasa penuh kebanggaan dan makna.",
    image: "assets/images/eboni/eboni-4.png",
    color: const Color(0xFFD2C9B6)),
  ProductsModel(
    id: 5,
    title: "Eboni Happiness - \nHyper",
    price: 425500,
    size: 34,
    description: "Eboni Happiness – Hyper hadir dengan desain modern yang penuh semangat dan energi. Cocok untuk jiwa muda yang aktif, berani, dan selalu bergerak maju tanpa batas.",
    image: "assets/images/eboni/eboni-5.png",
    color: const Color(0xFFFFE6EA)),
  ProductsModel(
    id: 6,
    title: "Eboni Jam Tangan Kayu Happiness Holiday Series",
    price: 380000,
    size: 34,
    description: "Eboni Happiness Holiday Series terinspirasi dari hangatnya momen liburan. Jam tangan kayu dengan sentuhan alami ini menghadirkan keceriaan, kehangatan, dan ketenangan, menjadikan setiap detik terasa seperti liburan yang tak pernah berakhir.",
    image: "assets/images/eboni/eboni-6.png",
    color: const Color(0xFFB0BBCC),
  ),
];