import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:retailer/components/network_image_with_loader.dart';

const productDemoImg1 = "https://i.imgur.com/CGCyp1d.png";
const productDemoImg2 = "https://i.imgur.com/AkzWQuJ.png";
const productDemoImg3 = "https://i.imgur.com/J7mGZ12.png";
const productDemoImg4 = "https://i.imgur.com/q9oF9Yq.png";
const productDemoImg5 = "https://i.imgur.com/MsppAcx.png";
const productDemoImg6 = "https://i.imgur.com/JfyZlnO.png";

const grandisExtendedFont = "Grandis Extended";

const Color primaryColor = Color(0xFF7B61FF);
const MaterialColor primaryMaterialColor =
    MaterialColor(0xFF9581FF, <int, Color>{
  50: Color(0xFFEFECFF),
  100: Color(0xFFD7D0FF),
  200: Color(0xFFBDB0FF),
  300: Color(0xFFA390FF),
  400: Color(0xFF8F79FF),
  500: Color(0xFF7B61FF),
  600: Color(0xFF7359FF),
  700: Color(0xFF684FFF),
  800: Color(0xFF5E45FF),
  900: Color(0xFF6C56DD),
});

const Color blackColor = Color(0xFF16161E);
const Color whiteColor = Colors.white;

const double defaultPadding = 16.0;
const double defaultBorderRadious = 12.0;
const Duration defaultDuration = Duration(milliseconds: 300);

final passwordValidator = MultiValidator([
  RequiredValidator(errorText: 'يجب إدخال كلمة المرور'),
  MinLengthValidator(8,
      errorText: 'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل'),
  PatternValidator(r'(?=.*?[#?!@$%^&*-])',
      errorText: 'يجب أن تحتوي كلمة المرور على حرف خاص على الأقل')
]);

final emaildValidator = MultiValidator([
  RequiredValidator(errorText: 'البريد الإلكتروني مطلوب'),
  EmailValidator(errorText: "يرجى إدخال بريد إلكتروني صالح"),
]);

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String query = '';
  String selectedCategory = 'All';
  double minPrice = 0.0;
  double maxPrice = 1000.0;

  // هذه هي البيانات الوهمية للمنتجات، يجب دمجها مع API
  final List<Map<String, String>> productList = [
    {
      'name': 'المنتج 1',
      'image': productDemoImg1,
      'category': 'الإلكترونيات',
      'price': '50'
    },
    {
      'name': 'المنتج 2',
      'image': productDemoImg2,
      'category': 'الملابس',
      'price': '30'
    },
    {
      'name': 'المنتج 3',
      'image': productDemoImg3,
      'category': 'المواد الغذائية',
      'price': '15'
    },
    // المزيد من المنتجات هنا
  ];

  void _onSearchChanged(String value) {
    setState(() {
      query = value;
    });
  }

  List<Map<String, String>> _filteredProducts() {
    return productList.where((product) {
      final matchQuery =
          product['name']!.toLowerCase().contains(query.toLowerCase());
      final matchCategory =
          selectedCategory == 'All' || product['category'] == selectedCategory;
      final price = double.parse(product['price']!);
      final matchPrice = price >= minPrice && price <= maxPrice;
      return matchQuery && matchCategory && matchPrice;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بحث المنتجات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => showModalBottomSheet(
              context: context,
              builder: (_) => _buildFilterSheet(),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // حقل البحث
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'ابحث عن المنتجات...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadious),
                ),
              ),
            ),
          ),
          // عرض النتائج
          Expanded(
            child: _filteredProducts().isEmpty
                ? const Center(child: Text('لا توجد نتائج'))
                : ListView.builder(
                    itemCount: _filteredProducts().length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts()[index];
                      return ListTile(
                        leading: NetworkImageWithLoader(product['image']!),
                        title: Text(product['name']!),
                        subtitle: Text('السعر: \$${product['price']}'),
                        trailing: Text(product['category']!),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // بناء شاشة الفلاتر
  Widget _buildFilterSheet() {
    return Padding(
      padding: const EdgeInsets.all(defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'خيارات الفلترة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: defaultPadding),
          // فئة البحث
          const Text('الفئة'),
          DropdownButton<String>(
            value: selectedCategory,
            onChanged: (newCategory) {
              setState(() {
                selectedCategory = newCategory!;
              });
              Navigator.pop(context);
            },
            items: ['All', 'الإلكترونيات', 'الملابس', 'المواد الغذائية']
                .map((category) {
              return DropdownMenuItem<String>(
                value: category,
                child: Text(category),
              );
            }).toList(),
          ),
          const SizedBox(height: defaultPadding),
          // نطاق السعر
          const Text('نطاق السعر'),
          Row(
            children: [
              Expanded(
                child: Text('الحد الأدنى: \$${minPrice.toStringAsFixed(2)}'),
              ),
              Expanded(
                child: Text('الحد الأقصى: \$${maxPrice.toStringAsFixed(2)}'),
              ),
            ],
          ),
          RangeSlider(
            min: 0.0,
            max: 1000.0,
            values: RangeValues(minPrice, maxPrice),
            onChanged: (RangeValues values) {
              setState(() {
                minPrice = values.start;
                maxPrice = values.end;
              });
            },
          ),
          const SizedBox(height: defaultPadding),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {}); // تحديث النتائج بعد الفلاتر
            },
            child: const Text('تطبيق الفلاتر'),
          ),
        ],
      ),
    );
  }
}
