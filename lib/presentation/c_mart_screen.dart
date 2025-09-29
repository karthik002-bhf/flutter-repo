import 'package:flutter/material.dart';

import 'package:bhf_customers/common/app_constant.dart';
import 'package:bhf_customers/presentation/category_list.dart';
import 'package:bhf_customers/presentation/enquiry_form.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:go_router/go_router.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import 'package:badges/badges.dart';

import '../model/category.dart';

class CMartScreen extends StatefulWidget {
  const CMartScreen({super.key});

  @override
  State<CMartScreen> createState() => _CMartScreenState();
}

class _CMartScreenState extends State<CMartScreen> {
  List<Category> categories = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();

    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Container(
          color: Colors.yellow.shade100,
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : LayoutBuilder(
                  builder: (context, constraints) {
                    // Decide crossAxisCount based on screen width
                    int crossAxisCount = constraints.maxWidth < 600 ? 2 : 3;

                    return GridView.builder(
                      shrinkWrap: true,
                      // ensures GridView takes only required height
                      physics: const BouncingScrollPhysics(),
                      //
                      padding: const EdgeInsets.all(12),
                      itemCount: categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 15,
                        childAspectRatio:
                            constraints.maxWidth /
                            crossAxisCount /
                            280, // adjust ratio for auto height
                      ),
                      itemBuilder: (context, index) {
                        final item = categories[index];
                        return GestureDetector(
                          onTap: () {
                            context.push(
                              '/category_list',
                              extra: item, // pass the full Category object
                            );
                          },
                          child: buildCardView(item),
                        );
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            filled: true,
            fillColor: Colors.white,
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget buildCardView(Category category) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Detect screen size
        bool isTablet = constraints.maxWidth > 600;

        // Adjust sizes
        double imageSize = isTablet ? 280 : 130;
        double fontSize = isTablet ? 22 : 15;

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: Colors.cyan.shade300, width: 2),
          ),
          color: Colors.white,
          elevation: 10,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CachedNetworkImage(
                  imageUrl: AppConstant.baseUrl + (category.imageUrl ?? ""),
                  fit: BoxFit.cover,
                  width: imageSize,
                  height: imageSize,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Image.asset(
                    "assets/images/ic_no_image.png",
                    fit: BoxFit.cover,
                    width: imageSize,
                    height: imageSize,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  category.name,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: Colors.cyan.shade900,
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> fetchData() async {
    try {
      var dio = Dio();
      final response = await dio.get(
        "${AppConstant.baseUrl}/api/categories/all",
      );

      final categoryResponse = CategoryResponse.fromJson(response.data);

      setState(() {
        categories = categoryResponse.data; // now it's List<Category>
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load categories: $e";
        isLoading = false;
      });
    }
  }
}
