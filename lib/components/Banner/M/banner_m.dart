import 'package:flutter/material.dart';


class BannerM extends StatelessWidget {
  const BannerM(
      {super.key,
      required this.image,
      required this.press,
      required this.children});

  final String image;
  final VoidCallback press;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio:1.87,
      child: GestureDetector(
        onTap: press,
        child: Stack(
          children: [
Image.asset(
  image,
  fit: BoxFit.cover, // أو يمكنك تجربة BoxFit.fill, BoxFit.contain, حسب الحاجة
),
            // NetworkImageWithLoader(image, radius: 0),
            Container(color: const Color.fromARGB(115, 171, 163, 163)),
            ...children,
          ],
        ),
      ),
    );
  }
}
