import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/consts.dart';
import 'package:flutter_application_1/views/home/components/app_bar.dart';
import 'package:flutter_application_1/views/home/components/balance_card.dart';
import 'package:flutter_application_1/views/home/components/banner_slider.dart';
import 'package:flutter_application_1/views/home/components/buttom_nav_bar.dart';
import 'package:flutter_application_1/views/home/components/categories.dart';
import 'package:flutter_application_1/views/home/components/drinkware_grid.dart';

class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}


class _CatalogueScreenState extends State<CatalogueScreen> {
  int _selectedIndex= 0;

  final List<Widget> _widgetOptions = [
    // TODO: menampilkan list dari widget yang akan ditampilkan di bottom navbar
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0 ? CatalogueAppBar() : null,
      body: _selectedIndex == 0
          ? SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 16, bottom: 8),
                  child: Text(
                  "Eboni",
                  style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: textColor2
                  ),
                ),
                ),
                // BallanceCard(),
                BannerSlider(),
                SizedBox(height: 15),
                Categories(),
                SizedBox(height: 15),
                Padding(
                padding: EdgeInsets.all(defaultPadding),
                child: Text(
                  "Drinkware",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor2
                  ),
                ),
                ),
                DrinkwareGrid()
              ],
            ),
          )
          : _widgetOptions[_selectedIndex - 1], // index > 0 untuk tab lain
      bottomNavigationBar: BottomNavbar(
        selectedIndex: _selectedIndex,
        onItemsTapped: _onItemTapped,
      )
    );
  }
}