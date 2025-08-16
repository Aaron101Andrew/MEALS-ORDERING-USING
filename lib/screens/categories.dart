import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/category_grid_item.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';//to make meal type available on this file.

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key, 
    required this.availableMeals
    });

final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>  with SingleTickerProviderStateMixin{
  late AnimationController animationController;

 @override
  void initState() {
    super.initState();

    animationController = AnimationController(
     vsync:this,
     duration: const Duration(milliseconds: 300),
     lowerBound: 0,
     upperBound: 1, 
    );

    animationController.forward();
  }

  @override
  void dispose(){
    animationController.dispose();
  super.dispose();

  }
 
 
 void _selectCategory(BuildContext context, Category category){
   final filteredMeals = widget.availableMeals
   .where((meal) => meal.categories.contains(category.id))
   .toList();
 
 Navigator.of(context).push(MaterialPageRoute(
  builder: (ctx) => MealsScreen(
    title: category.title,
     meals: filteredMeals,
     )));// Navigator.of push(context, route);
 }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      child: GridView(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 3/2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          ),//controlls the layout of gridview
        children:  [

          for (final category in availableCategories)//AVAILABLE CATEGORIES WAS CALLED from dummy_data and we should import the dummy_Data.dart
            CategoryGridItem(
              category: category, 
              onSelectCatagory:(){_selectCategory(context, category);
              },
              )
          ],
          ) ,
       builder: (context, child) =>SlideTransition(//sliding happens on the button when clicked
        position: //animationController.drive(is been replace by "animate"
          Tween(
            begin: const Offset(0, 0.3),
             end: const Offset(0, 0),
          ).animate(
            CurvedAnimation(parent: animationController, 
            curve: Curves.easeInOut,//is a way of doing explicit animations
            )
          ),
            child:child,
          ),
           ); 
  }
}