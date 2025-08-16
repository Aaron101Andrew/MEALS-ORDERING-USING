
// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';//global state management solution
import 'package:meals/models/meal.dart';
import 'package:meals/providers/favorites_provider.dart';

class MealDetailsScreen extends ConsumerWidget {
   const MealDetailsScreen({
    super.key, 
    required this.meal,
    });
 
  final Meal meal;
  
  @override//"REF" is used for listening to providers is addded as parameta "widgetRef ref"
  Widget build(BuildContext context, WidgetRef ref)// watch provider state
   {
   final favoriteMeals = ref.watch(favoriteMealsProvider);

   final isFavorite = favoriteMeals.contains(meal);

    return  Scaffold(
      appBar: AppBar(
        title: Text(meal.title), actions:[
          IconButton(
            onPressed: (){
           final wasAddded = ref
           .read(favoriteMealsProvider.notifier)//method used by provider
           .toggleMealFavoriteStatus(meal);
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                  content: Text(
                    wasAddded ? 'Meal added as favorite.' : 'Meal removed.'
                    ),
                      ),
              );
           }, 
           icon: AnimatedSwitcher(//is used in Implicit animation, to switch in two different widget with the help of KEY.
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation){
              return RotationTransition(
                turns: Tween<double>(begin:0.8, end:6).animate(animation),//OR USE//turns: animation, child: child,
                child: child,
                );
            },
            
            child: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              key:ValueKey(isFavorite),

              ),),//clicked to favorite star symbol when you like button, supported by provider feature,
            )
         ]
        ),
        body:SingleChildScrollView(
          child: Column( //'ListView' can also be use
            children: [ 
              Hero(//Has come from "meal_item" its IMPLICIT animation is has less code.
                tag: meal.id,
                child: Image.network(
                            meal.imageUrl,
                            height:300,
                            width:double.infinity,
                            fit:BoxFit.cover,
                  ),
              ),
                SizedBox(height: 14),
                Text('Ingredients', 
                style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
                ),),
                
                const SizedBox(height: 14),
                for(final ingredient  in meal.ingredients) 
                
                Text(
          'ingredients', 
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.onBackground,),),
               
               const SizedBox(height: 24),
                Text('Steps', 
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
                ),),
          
               const SizedBox(height: 14),
                for(final step in meal.steps) 
                
                Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          child: Text(
            step, 
          textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              // ignore: deprecated_member_use
              color: Theme.of(context).colorScheme.onBackground,
              ),),
                ),
               
                ],),
        )
    );
  }
}