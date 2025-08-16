import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meals/models/meal.dart';

class favoriteMealsNotifier extends StateNotifier<List<Meal>>{
  favoriteMealsNotifier() : super ([]);

  bool toggleMealFavoriteStatus(Meal meal){
    final mealIsFavorite = state.contains(meal);

    if (mealIsFavorite){
      state = state.where((m) => m.id != meal.id).toList();
    return false;//if the item was removed
    }else{
      state = [...state, meal];
      return true;// if the item was added
    }
  }
}

final favoriteMealsProvider = 
     StateNotifierProvider<favoriteMealsNotifier, List<Meal>>((ref){
  return favoriteMealsNotifier();
});