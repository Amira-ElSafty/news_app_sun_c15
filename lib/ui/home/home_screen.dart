import 'package:flutter/material.dart';
import 'package:news_app_sun_c15/model/category.dart';
import 'package:news_app_sun_c15/ui/home/category_details/category_details.dart';
import 'package:news_app_sun_c15/ui/home/category_fragment/category_fragment.dart';
import 'package:news_app_sun_c15/ui/home/drawer/home_drawer.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? 'Home' : selectedCategory!.title,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
      drawer: Drawer(
        child: HomeDrawer(
          onDrawerItemClick: onDrawerItemClick,
        ),
      ),
      body: selectedCategory == null
          ? CategoryFragment(
              onCategoryItemClick: onCategoryItemClick,
            )
          : CategoryDetails(
              category: selectedCategory!,
            ),
    );
  }

  Category? selectedCategory;

  void onCategoryItemClick(Category newSelectedCategory) {
    //todo: newSelectedCategory => user
    selectedCategory = newSelectedCategory;
    setState(() {});
  }

  void onDrawerItemClick() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }
}

