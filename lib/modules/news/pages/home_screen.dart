import 'package:flutter/material.dart';
import 'package:news_c15/core/models/category_model.dart';
import 'package:news_c15/core/theme/app_colors.dart';
import 'package:news_c15/modules/news/data/api_manager.dart';
import 'package:news_c15/modules/news/pages/category_screen.dart';
import 'package:news_c15/modules/news/pages/news_screen.dart';
import 'package:news_c15/modules/news/widgets/card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      drawer: Drawer(
        backgroundColor: AppColors.black,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.white),
              child: Center(
                  child: Text(
                "Route",
                style: TextStyle(fontSize: 28),
              )),
            ),
            ListTile(
              leading: Icon(
                Icons.home,
                color: AppColors.white,
              ),
              title: Text(
                "Home",
                style: TextStyle(fontSize: 18, color: AppColors.white),
              ),
              onTap: () {
                selectedCategory = null;
                Navigator.pop(context);
                setState(() {});
              },
            )
          ],
        ),
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          selectedCategory?.name ?? "Home",
          style: TextStyle(color: AppColors.white),
        ),
        actions: [
          Icon(Icons.search),
        ],
      ),
      body: selectedCategory == null
          ? CategoryScreen(
              onTap: onSelectedCategory,
            )
          : NewsScreen(
              category: selectedCategory!,
            ),
    );
  }

  void onSelectedCategory(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }
}
