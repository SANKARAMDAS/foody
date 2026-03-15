import 'package:flutter/material.dart';
import 'package:foody/components/my_current_location.dart';
import 'package:foody/components/my_description_box.dart';
import 'package:foody/components/my_drawer.dart';
import 'package:foody/components/my_food_tile.dart';
import 'package:foody/components/my_silver_appbar.dart';
import 'package:foody/components/my_tab_bar.dart';
import 'package:foody/models/food.dart';
import 'package:foody/models/resturant.dart';
import 'package:foody/pages/food_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin{

  //tab controller
  late TabController _tabController;

  @override
  void initState(){
    super.initState();
    _tabController = TabController(length: FoodCategory.values.length, vsync: this);
  }

  @override
  void dispose(){
    _tabController.dispose();
    super.dispose();
  }

  List<Food> _filterMenuByCategory(FoodCategory category, List<Food> fullMenu) {
    return fullMenu.where((food) => food.category == category).toList();
  }

  List<Widget> getFoodInThisCategory(List<Food> fullMenu) {
    return FoodCategory.values.map((category) {
      List<Food> categoryMenu = _filterMenuByCategory(category, fullMenu);

      return ListView.builder(
        itemCount: categoryMenu.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index){
          
          //get individual food
          final food = categoryMenu[index];
          return MyFoodTile(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => FoodPage(food: food),),), food: food);
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      body: NestedScrollView(headerSliverBuilder: (context,innerBoxIsScrolled) => [
        MySilverAppbar(
          title: MyTabBar(tabController: _tabController),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Divider(
              indent: 25.0,
              endIndent: 25.0,
              color: Theme.of(context).colorScheme.secondary,
            ),

            //location
            const MyCurrentLocation(),

            //description box
            const MyDescriptionBox(),
          ],
        ),),
      ], body: Consumer<Restaurant>(builder: (context, restaurant, child) =>
          TabBarView(children: getFoodInThisCategory(restaurant.menu),
            controller: _tabController,),),
      ),);
  }
}
