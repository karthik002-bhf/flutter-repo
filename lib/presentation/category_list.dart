import 'dart:math';
import 'package:bhf_customers/model/category_product.dart' hide Category;
import 'package:bhf_customers/presentation/brand_view.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart' hide Badge;

import 'package:badges/badges.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';

import '../common/app_constant.dart';
import '../remote/cubit/category_product_cubit.dart';
import '../model/category.dart';
import '../widgets/quantity_widget.dart';

class CategoryListScreen extends StatefulWidget {
  final Category category;

  CategoryListScreen({super.key, required this.category});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  late CategoryProductData categoryProductData;
  List<Product> productList = [];
  var selectedBrand="all";
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();

    fetchData(widget.category.slug);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFF1F0FB),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            color: Colors.yellow.shade100,
            child:ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: AppBar(
              backgroundColor: Colors.orange.shade800,
              centerTitle: true,
              title: Text(
                widget.category.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.person, color: Colors.white,size: 30,),
                  onPressed: () {},
                ),
                SizedBox(width: 20,),
                IconButton(
                  icon: const Icon(Icons.logout_outlined, color: Colors.white,size: 30,),
                  onPressed: () {},
                ),
               /* Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Badge(
                    badgeContent: const Text(
                      '10',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    badgeStyle: BadgeStyle(
                      badgeColor: Colors.green.shade600,
                    ),
                    position: BadgePosition.topEnd(top: -5, end: -5),
                    child: IconButton(
                      icon: const Icon(Icons.shopping_cart, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ),*/
                SizedBox(width: 20,)
              ],
            ),
          ),
        ),),
        floatingActionButton: Container(
          width: 70,
          height: 70,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              FloatingActionButton(
                onPressed: () {
                  print('Shopping cart pressed');
                  // Add your cart navigation logic here
                },
                backgroundColor: Colors.orange.shade800,
                child: const Icon(Icons.shopping_cart, color: Colors.white,size: 35,),
              ),
              Positioned(
                top: -5,
                right: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade600,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 20,
                    minHeight: 20,
                  ),
                  child: const Text(
                    '10',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,


        body: SizedBox.expand(
          child:Container(
            color: Colors.yellow.shade100,
            child:isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage != null
            ? Center(child: Text(errorMessage!))
            : Padding(
                padding: const EdgeInsets.only(
                  bottom: 20.0,
                  left: 12.0,
                  right: 12.0,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 16),
                    CategorySelector(
                      brands: categoryProductData.filters.brands,
                      onCategorySelected: (selected) {
                        setState(() {
                          selectedBrand = selected.name;
                          productList.clear();
                         productList.addAll(getProductList(selectedBrand));
                        });
                      },
                    ),

                    SizedBox(height: 16),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          // Decide crossAxisCount based on screen width
                          int crossAxisCount = constraints.maxWidth < 600
                              ? 2
                              : 3;

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.all(12),
                            itemCount: productList.length,
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent:
                                      constraints.maxWidth / crossAxisCount,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 5,
                                  childAspectRatio: constraints.maxWidth < 600 ? 0.42 : 0.55, // Adjust as needed
                                ),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  _showCustomBottomSheet(
                                    context,
                                    productList[index],
                                  );
                                  /*context.go(
                                      '/category_list',
                                      extra: item, // pass the full Category object
                                    );*/
                                },
                                child: buildCardView(
                                  productList[index],
                                    constraints.maxWidth < 600
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),),),
      ),
    );
  }
  List<Product> getProductList(String key) {
    if (key.toLowerCase() == "all") {
      return categoryProductData.products;
    } else {
      return categoryProductData.products.where((product) {
        return product.brand.name.toLowerCase().contains(key.toLowerCase());
      }).toList();
    }
  }
  Widget buildCardView(Product product, bool isMobile) {
    return Stack(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side:  BorderSide(color: Colors.cyan.shade300, width: 2),
          ),
          color: Colors.white,
          elevation: 10,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image section
                Stack(
                    alignment: Alignment.center,
                    children: [
                      CachedNetworkImage(
                        width: isMobile ? 100 : 150,
                        height: isMobile ? 100 : 150,
                        imageUrl:
                            AppConstant.baseUrl + (product.brandImageUrl ?? ""),
                        fit: BoxFit.contain,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) => Image.asset(
                          "assets/images/ic_no_image.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                      product.brand.brandLogo != null
                          ? Container(
                        width: isMobile ? 40 : 60,
                        height: isMobile ? 40 : 60,
                              child: CachedNetworkImage(

                                imageUrl:
                                    AppConstant.baseUrl +
                                    (product.brand.brandLogo ?? ""),
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) =>
                                    Image.asset(
                                      "assets/images/ic_no_image.png",
                                      fit: BoxFit.contain,
                                    ),
                              ),
                            )
                          : SizedBox(),
                    ],
                  ),

                const SizedBox(height: 8),

                // Product name
                Text(
                  product.brandProductName,
                  style:  TextStyle(
                    fontSize: isMobile ? 12:15,
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                // Price
                Text(
                  "₹.${product.price}/${product.unitSi}",
                  style:  TextStyle(
                    fontSize: isMobile ? 12:19,
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                // buildQuantityView(1),
                QuantityView(
                  isMobile: isMobile,
                  isDecimal: product.unitSi == "MT",
                  initialQuantity: 1,
                  onQuantityChanged: (value) {
                    print("Quantity changed to $value");
                  },
                ),
                const SizedBox(height: 10),

                // Add to cart
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    print("Add To cart");
                  },
                  child:  Text("Add To Cart", style:  TextStyle(
                  fontSize: isMobile ? 12:18,
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.thumb_up, color: Colors.green, size:  isMobile ? 15:20),
                        const SizedBox(width: 5),
                        Text(
                          "20K",
                          style:  TextStyle(
                            fontSize:  isMobile ? 8:12,
                            color: Colors.black87,
                            fontWeight: FontWeight.w900,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),

                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < 4 ? Icons.star : Icons.star_border,
                          color: Colors.green,
                          size:  isMobile ? 12:17,
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Favorite icon in top-right corner
        Positioned(
          top: 15,
          right: 15,
          child: InkWell(
            onTap: () {
              print("Favorite clicked");
            },
            borderRadius: BorderRadius.circular(50),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.favorite_border,
                color: Colors.green,
                size: 22,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> fetchData(String name) async {
    try {
      var dio = Dio();
      final response = await dio.get(
        "${AppConstant.baseUrl}/api/categories/$name",
      );

      final categoryResponse = CategoryProductResponse.fromJson(response.data);

      setState(() {
        categoryProductData = categoryResponse.data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load categories: $e";
        isLoading = false;
      });
    }
  }

  void _showCustomBottomSheet(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        width: MediaQuery.of(context).size.width * 0.95,
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                // Handle bar
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 8),
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Text(
                    product.brandProductName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),

                // Main scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        // Image section (fixed height)
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              height: MediaQuery.of(context).size.height * 0.3,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: CachedNetworkImage(
                                imageUrl:
                                AppConstant.baseUrl +
                                    (product.brandImageUrl ?? ""),
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) => Image.asset(
                                  "assets/images/ic_no_image.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            product.brand.brandLogo !=null  ? SizedBox(
                              height: 150,

                              child: CachedNetworkImage(
                                imageUrl:
                                AppConstant.baseUrl +
                                    (product.brand.brandLogo ?? ""),
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) => Image.asset(
                                  "assets/images/ic_no_image.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ):SizedBox(),
                          ],
                        ),


                        // Description section (scrollable)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                              child: Text(
                                "Specification:-",
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w900,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.green,
                                  decorationThickness: 2.0,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.0),
                              child: Html(
                                data: product.specifications,
                                style: {
                                  "body": Style(
                                    textAlign: TextAlign.start,
                                    margin: Margins.zero,
                                  ),
                                  "p": Style(margin: Margins.only(bottom: 12)),
                                },
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                              child: Text(
                                "Description:-",
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w900,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.green,
                                  decorationThickness: 2.0,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.0),
                              child: Html(
                                data: product.description,
                                style: {
                                  "body": Style(
                                    textAlign: TextAlign.start,
                                    margin: Margins.zero,
                                  ),
                                  "p": Style(margin: Margins.only(bottom: 12)),
                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Fixed bottom section (not scrollable)
                // Fixed bottom section (not scrollable)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Container(
                        width: 220,
                        child: QuantityView(
                          isDecimal: product.unitSi == "MT",
                          initialQuantity: 1,
                          onQuantityChanged: (value) {
                            print("Quantity changed to $value");
                          },
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Ratings and likes - Fixed to prevent overflow
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox(
                            width: constraints.maxWidth,
                            // Constrain to parent width
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  // Use Flexible to prevent overflow
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.thumb_up,
                                        color: Colors.green,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 5),
                                      Flexible(
                                        child: Text(
                                          "20K",
                                          style: const TextStyle(
                                            fontSize: 20,
                                            color: Colors.black87,
                                            fontWeight: FontWeight.w900,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Flexible(
                                  // Use Flexible to prevent overflow
                                  child: Wrap(
                                    // Use Wrap instead of Row for better overflow handling
                                    children: List.generate(5, (index) {
                                      return Icon(
                                        index < 4
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: Colors.green,
                                        size: 25,
                                      );
                                    }),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // Add to cart button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Add To Cart'),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 20,
              right: 20,
              child: InkWell(
                onTap: () {
                  print("Favorite clicked");
                },
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.green,
                    size: 35,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
