import 'package:flutter/material.dart';
import '../../constants.dart';
import '../network_image_with_loader.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات منتجات وهمية
    final products = List.generate(
      10,
      (index) => {
        "image": "https://via.placeholder.com/150",
        "brandName": "Brand $index",
        "title": "منتج رقم $index",
        "price": 100.0 + index,
        "priceAfterDiscount": 80.0 + index,
        "discount": 20,
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text("المنتجات")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عنصرين في كل صف
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return null;
            // return ProductCard(
            //   image: product["image"]!,
            //   brandName: product["brandName"]!,
            //   title: product["title"]!,
            //   price: product["price"] as double,
            //   priceAfetDiscount: product["priceAfterDiscount"] as double,
            //   dicountpercent: product["discount"] as int,
            //   press: () {
            //     // عند الضغط على المنتج
            //   },
            // );
          
          },
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.brandName,
    required this.title,
    this.price,
    this.priceAfetDiscount,
    this.dicountpercent,
    required this.press,
  });

  final String image, brandName, title;
  final double? price;
  final double? priceAfetDiscount;
  final int? dicountpercent;
  final VoidCallback press;

  Color get errorColor => Colors.red;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: press,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultBorderRadious),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.15,
            child: Stack(
              children: [
                NetworkImageWithLoader(image, radius: defaultBorderRadious),
                if (dicountpercent != null)
                  Positioned(
                    right: defaultPadding / 2,
                    top: defaultPadding / 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding / 2),
                      height: 16,
                      decoration: BoxDecoration(
                        color: errorColor,
                        borderRadius: BorderRadius.circular(defaultBorderRadious),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "$dicountpercent% خصم",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
              ],
            ),
          ),
        const SizedBox(height: 8),
Text(
  brandName.toUpperCase(),
  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontSize: 20,
        color: Colors.purple,
        fontWeight: FontWeight.bold,
      ),
),
const SizedBox(height: 4),
Text(
  title,
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
  style: Theme.of(context).textTheme.titleSmall!.copyWith(
        fontSize: 12,
      ),

),

          const Spacer(),
          //priceAfetDiscount != null

              // ? Row(
              //     children: [
              //       Text(
              //         "\$$priceAfetDiscount",
              //         style: const TextStyle(
              //           color: Color(0xFF31B0D8),
              //           fontWeight: FontWeight.w500,
              //           fontSize: 12,
              //         ),
              //       ),
              //       const SizedBox(width: defaultPadding / 4),
              //       Text(
              //         "\$$price",
              //         style: TextStyle(
              //           color: Theme.of(context).textTheme.bodyMedium!.color,
              //           fontSize: 10,
              //           decoration: TextDecoration.lineThrough,
              //         ),
              //       ),
              //     ],
              //   )
              // : Text(
              //     "\$$price",
              //     style: const TextStyle(
              //       color: Color(0xFF31B0D8),
              //       fontWeight: FontWeight.w500,
              //       fontSize: 12,
              //     ),
              //   ),
       
        ],
      ),
    );
  }
}
