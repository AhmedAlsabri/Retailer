import 'package:flutter/material.dart';
import 'package:retailer/components/product/product_card.dart';
import 'package:retailer/core/repositories/product_category_repository.dart';
import 'package:retailer/models/product_model.dart';
import 'package:retailer/route/route_constants.dart';
import 'package:retailer/screens/product/views/product_details_screen.dart';

import '../../../constants.dart';
import '../../../core/models/product_model.dart';

class BookmarkScreen extends StatefulWidget {
   BookmarkScreen({super.key,this.categoryId,this.categoryName});
int? categoryId; 
String? categoryName; 
  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
    // or String
List<ProductModelentity?> dataProjects=[];
  bool isLoading =false;
    getData( ){
      if(widget.categoryId==null){
           return;
      }
   
      isLoading = true;
      ProductCategoryRepository().fetchProductByCatId(widget.categoryId??0).then((value){

     
          isLoading = false;
          setState(() {
              dataProjects =value;
          });
      });
    }
    @override
  void initState() {
    super.initState();

    // Delay getting arguments until context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
                  getData();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.categoryName}"),centerTitle: true,),
      body:isLoading?Center(child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 40,),
          Text("جاري تحميل البيانات ...")
        ],
      ),):  SafeArea(
        child: CustomScrollView(
          slivers: [
            // While loading use 👇
            //  BookMarksSlelton(),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                  horizontal: defaultPadding, vertical: defaultPadding),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200.0,
                  mainAxisSpacing: defaultPadding,
                  crossAxisSpacing: defaultPadding,
                  childAspectRatio: 0.66,
                ),
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    return ProductCard(
                      image: dataProjects[index]!.fullImageUrl,
                      brandName: dataProjects[index]!.name,
                      title: dataProjects[index]!.descrption,
                      //price: dataProjects[index]!.idWho.toDouble(),
                      //priceAfetDiscount: dataProjects[index]!.idCateg.toDouble(),
                     // dicountpercent: dataProjects[index]!.idPro,
        press: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ProductDetailsScreen(
        dataProjects[index]!.fullImageUrl,
        dataProjects[index]!.name,
        dataProjects[index]!.descrption,
        dataProjects[index]!.idPro,
      ),
    ),
  );
},
                    );
                  },
                  childCount: dataProjects.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
