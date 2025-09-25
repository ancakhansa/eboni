import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/consts.dart';

class BannerSlider extends StatelessWidget {
  const BannerSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: 180),
      child: PageView(
        children: [
          _BannerImage(asset: "assets/images/banner-1.png"),
          _BannerImage(asset: "assets/images/banner-2.png"),
          _BannerImage(asset: "assets/images/banner-3.png"),
        ],
      ),
    );
  }
}

class _BannerImage extends StatelessWidget {
  final String asset;

  const _BannerImage({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(defaultPadding),
      child: Image.asset(asset, fit: BoxFit.cover),
    );
  }
}