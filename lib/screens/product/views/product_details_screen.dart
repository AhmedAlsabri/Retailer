import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:retailer/components/cart_button.dart';
import 'package:retailer/components/custom_modal_bottom_sheet.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/core/models/order_model.dart';
import 'package:retailer/core/repositories/order_provider.dart';
import 'package:retailer/core/services/order_api.dart';
import 'package:retailer/screens/product/views/product_returns_screen.dart';
import 'package:retailer/ui/utils/ui_tools/my_snackbar.dart';
import '../../../components/review_card.dart';
import 'components/notify_me_card.dart';
import 'components/product_images.dart';
import 'components/product_info.dart';
import 'components/product_list_tile.dart';

class ProductDetailsScreen extends StatefulWidget {
    String image;
   String brandName;
   String title;
   int idPro;

   ProductDetailsScreen(
     this.image,
     this.brandName,
     this.title,
     this.idPro, {super.key}
  );

 
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState(image,brandName,title,idPro);
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
    String image;
   String brandName;
   String title;
   int idPro;

   _ProductDetailsScreenState(
     this.image,
     this.brandName,
     this.title,
     this.idPro,
  );

  
  final _formKey = GlobalKey<FormState>();
  final bool _isLoading = false;

  Future<void> _submitForm() async {
    // final isValid = _formKey.currentState?.validate() ?? false;

    // if (!isValid || widget.image.isEmpty) return;

    final OrderModel productModel = OrderModel(
      idOrder: 0,
      idPro: idPro,
      productName: brandName,
      idRetrail: 1012,
      productImage: image,
      quentity:1,
      price: 300,
    );

    _formKey.currentState?.save();
    final productProvider = Provider.of<OrdersRepository>(context, listen: false);
    try {
      await productProvider.addOrder(productModel);
      MySnackBar().showSnackBar('تم الرفع بنجاح', context);
      _formKey.currentState?.reset();
    } catch (e) {
      MySnackBar().showSnackBar('حدث خطأ أثناء إرسال الطلب', context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CartButton(
        price: 140,
        press: _submitForm,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              floating: true,
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(
                    "assets/icons/Bookmark.svg",
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                ),
              ],
            ),
            ProductImages(images: widget.image),
            ProductInfo(
              brand: widget.brandName,
              title: widget.title,
              isAvailable: true,
              description:"",
              rating: 4.4,
              numOfReviews: 126,
            ),
            ProductListTile(
              svgSrc: "assets/icons/Return.svg",
              title: "المرتجعات",
              isShowBottomBorder: true,
              press: () {
                customModalBottomSheet(
                  context,
                  height: MediaQuery.of(context).size.height * 0.92,
                  child: const ProductReturnsScreen(),
                );
              },
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(defaultPadding),
                child: ReviewCard(
                  rating: 4.3,
                  numOfReviews: 128,
                  numOfFiveStar: 80,
                  numOfFourStar: 30,
                  numOfThreeStar: 5,
                  numOfTwoStar: 4,
                  numOfOneStar: 1,
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: defaultPadding),
            ),
          ],
        ),
      ),
    );
  }
}
