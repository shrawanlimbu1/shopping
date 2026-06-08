import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/widget/Footer_contract.dart';
import 'package:flutter_application_1/features/home/widget/banner_section.dart';
import 'package:flutter_application_1/features/home/widget/top_info_bar.dart';
import 'package:flutter_application_1/features/home/widget/popular_product.dart';
import 'package:flutter_application_1/features/home/widget/catagory_navbar.dart';
import 'package:flutter_application_1/features/home/widget/banner_slider.dart';
import 'package:flutter_application_1/features/home/widget/home_Header.dart';
import 'package:flutter_application_1/features/home/widget/category_section.dart';
import 'package:flutter_application_1/data/categories.dart';
import 'package:flutter_application_1/features/home/widget/banner_serction2.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        
        child: Column(
          children: [
            TopInfoBar(),
            SizedBox(height: 2),
            HomeHeader(),
            SizedBox(height: 10),
            CategoryNavbar(
              categories: AppCategories.list,
              selectedIndex: selectedCategory,
              onCategorySelected: (index) {
                setState(() {
                  selectedCategory = index;
                });
              },
            ),
            SizedBox(height: 10),
            BannerSection(),
            SizedBox(height: 10),
            CategorySection(),
            SizedBox(height: 10),
            PopularProduct(),
            SizedBox(height: 10),
            BannerSection1(),
            SizedBox(height: 10),
            BannerSection2(),
            SizedBox(height: 10),
            FooterContract(),
          ],
        ),
      ),
    );
  }
}
