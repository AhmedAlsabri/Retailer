import 'package:flutter/material.dart';

class ProductReview {
  final String id;
  final String name;
  final String imageUrl;

  ProductReview({
    required this.id,
    required this.name,
    required this.imageUrl,
  });
}

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({Key? key}) : super(key: key);

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  List<ProductReview> reviewedProducts = []; // جعلها فارغة بشكل مبدئي

  void removeReview(String id) {
    setState(() {
      reviewedProducts.removeWhere((item) => item.id == id);
    });
  }

  void rateProduct(ProductReview product) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('تقييم ${product.name}'),
        content: const Text('شكراً لمشاركتك رأيك!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('تم'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مراجعة المنتجات'),
      ),
      body: reviewedProducts.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/empty_wishlist.png', width: 150),
                    const SizedBox(height: 20),
                    const Text(
                      'لا توجد أي مراجعات حالياً',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reviewedProducts.length,
              itemBuilder: (context, index) {
                final product = reviewedProducts[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        product.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontSize: 16),
                    ),
                    subtitle: Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => rateProduct(product),
                          icon: const Icon(Icons.star_border),
                          label: const Text('تقييم المنتج'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () => removeReview(product.id),
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
