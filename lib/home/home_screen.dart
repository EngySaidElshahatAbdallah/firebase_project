import 'package:flutter/material.dart';
import 'package:firebase_project/widgets/deals_item.dart';
import 'package:firebase_project/widgets/category_item.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  List<String> categName = ['Fruits', 'Vegetables', 'Meat', 'Fish',];

  List<String> categImage = [
    'assets/images/fruits.png',
    'assets/images/vegetables.png',
    'assets/images/salmon.png',
    'assets/images/fish.png',
  ];

  List<int> bgColor = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFACCCC,];

  List<String> fruitImage = [
    'assets/images/apple.png',
    'assets/images/banana.png',
    'assets/images/avocado.png',
    'assets/images/salmon.png',
  ];

  List<String> fruitName = ['Apple', 'Banana', 'Avocado', 'Salmon',];

  List<String> fruitPrice = [r'$4.99', r'$5.99', r'$6.99', r'$8.99',];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Icon(
                      Icons.menu,
                      color: Colors.brown,
                    ),

                    Text(
                      'Shopping',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),

                    Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.brown,
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Image.asset(
                  'assets/images/banner.png',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),

                SizedBox(height: 20),

                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),

                SizedBox(height: 10),

                SizedBox(
                  height: 150,

                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categName.length,

                    itemBuilder: (context, index) {

                      return Padding(
                        padding: const EdgeInsets.all(8.0),

                        child: CategoryItem(
                          image: categImage[index],
                          bgColor: bgColor[index],
                          categName: categName[index],
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      'Popular Deals',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),

                    Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 15),

                SizedBox(
                  height: 220,

                  child: ListView.builder(
                    itemCount: fruitName.length,
                    scrollDirection: Axis.horizontal,

                    itemBuilder: (context, index) => DealsItem(
                      image: fruitImage[index],
                      fruitName: fruitName[index],
                      fruitPrice: fruitPrice[index],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}