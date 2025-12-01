import 'package:retailer/constants.dart';
import 'package:retailer/core/models/product_model.dart';
import 'package:retailer/core/services/prduct_api.dart';

class ProductMod {
  final String image;
  final String brandName;
  final String title;
  final double price;
  final double? priceAfterDiscount;
  final int? discountPercent;

  ProductMod({
    required this.image,
    required this.brandName,
    required this.title,
    required this.price,
    this.priceAfterDiscount,
    this.discountPercent,
  });
}
 final PrductApi _apiService = PrductApi();
  List<ProductModelentity> _products = [];

  List<ProductModelentity> get products => _products;  
 
  //get fetchProductsStream => null;

  // جلب قائمة المنتجات
  Future<void> fetchProducts() async {
    try{
    final products = await _apiService.fetchProducts();
    demoPopularProducts= products.map((product) => ProductModelentity.fromJson(product)).toList();
     }
      catch (e) {
    print("Error: $e");
    
  }
  }


List<ProductModelentity> demoPopularProducts = _products;
//   ProductMod(
//     image: productDemoImg1,  
//     title: "جاكيت نسائي من ماونتن ويرهاوس",
//     brandName: "ليبسي لندن",
//     price: 540,
//     priceAfterDiscount: 420,
//     discountPercent: 20,
//   ),
//   ProductMod(
//     image: productDemoImg4,
//     title: "جاكيت ماونتن بيتا",
//     brandName: "ليبسي لندن",
//     price: 800,
//   ),
//   ProductMod(
//     image: productDemoImg5,
//     title: "حذاء نايكي إير ماكس 270",
//     brandName: "ليبسي لندن",
//     price: 650.62,
//     priceAfterDiscount: 390.36,
//     discountPercent: 40,
//   ),
//   ProductMod(
//     image: productDemoImg6,
//     title: "بلوزة خضراء بطيات أمامية",
//     brandName: "ليبسي لندن",
//     price: 1264,
//     priceAfterDiscount: 1200.8,
//     discountPercent: 5,
//   ),
//   ProductMod(
//     image: "https://i.imgur.com/tXyOMMG.png",
//     title: "بلوزة خضراء بطيات أمامية",
//     brandName: "ليبسي لندن",
//     price: 650.62,
//     priceAfterDiscount: 390.36,
//     discountPercent: 40,
//   ),
//   ProductMod(
//     image: "https://i.imgur.com/h2LqppX.png",
//     title: "توب ستان أبيض",
//     brandName: "ليبسي لندن",
//     price: 1264,
//     priceAfterDiscount: 1200.8,
//     discountPercent: 5,
//   ),
// ];

List<ProductMod> demoFlashSaleProducts = [
  ProductMod(
    image: productDemoImg5,
    title: "حذاء نايكي إير ماكس 270",
    brandName: "ليبسي لندن",
    price: 650.62,
    priceAfterDiscount: 390.36,
    discountPercent: 40,
  ),
  ProductMod(
    image: productDemoImg6,
    title: "بلوزة خضراء بطيات أمامية",
    brandName: "ليبسي لندن",
    price: 1264,
    priceAfterDiscount: 1200.8,
    discountPercent: 5,
  ),
  ProductMod(
    image: productDemoImg4,
    title: "جاكيت ماونتن بيتا",
    brandName: "ليبسي لندن",
    price: 800,
    priceAfterDiscount: 680,
    discountPercent: 15,
  ),
];

List<ProductMod> demoBestSellersProducts = [
  ProductMod(
    image: "https://i.imgur.com/tXyOMMG.png",
    title: "بلوزة خضراء بطيات أمامية",
    brandName: "ليبسي لندن",
    price: 650.62,
    priceAfterDiscount: 390.36,
    discountPercent: 40,
  ),
  ProductMod(
    image: "https://i.imgur.com/h2LqppX.png",
    title: "توب ستان أبيض",
    brandName: "ليبسي لندن",
    price: 1264,
    priceAfterDiscount: 1200.8,
    discountPercent: 5,
  ),
  ProductMod(
    image: productDemoImg4,
    title: "جاكيت ماونتن بيتا",
    brandName: "ليبسي لندن",
    price: 800,
    priceAfterDiscount: 680,
    discountPercent: 15,
  ),
];

List<ProductMod> kidsProducts = [
  ProductMod(
    image: "https://i.imgur.com/dbbT6PA.png",
    title: "بلوزة خضراء بطيات أمامية",
    brandName: "ليبسي لندن",
    price: 650.62,
    priceAfterDiscount: 590.36,
    discountPercent: 24,
  ),
  ProductMod(
    image: "https://i.imgur.com/7fSxC7k.png",
    title: "فستان أطفال مزخرف بدون أكمام",
    brandName: "ليبسي لندن",
    price: 650.62,
  ),
  ProductMod(
    image: "https://i.imgur.com/pXnYE9Q.png",
    title: "فستان بأكمام كشكش",
    brandName: "ليبسي لندن",
    price: 400,
  ),
  ProductMod(
    image: "https://i.imgur.com/V1MXgfa.png",
    title: "جاكيت أخضر للأطفال",
    brandName: "ليبسي لندن",
    price: 400,
    priceAfterDiscount: 360,
    discountPercent: 20,
  ),
  ProductMod(
    image: "https://i.imgur.com/8gvE5Ss.png",
    title: "فستان أطفال مزخرف بدون أكمام",
    brandName: "ليبسي لندن",
    price: 654,
  ),
  ProductMod(
    image: "https://i.imgur.com/cBvB5YB.png",
    title: "جاكيت أطفال ماونتن",
    brandName: "ليبسي لندن",
    price: 250,
  ),
];
