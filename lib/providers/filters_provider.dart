import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/meals_provider.dart';

enum Filter {//This enum can be used in your code to represent different types of food filters.
  glutenFree,// enumeration — a special type used to define a group of named constants.
  lactoseFree,
  vegetarian,
  vegan,
}

class FiltersNotifier extends StateNotifier<Map<Filter, bool>> {
  FiltersNotifier()
      :super({
        Filter.glutenFree: false,
        Filter.lactoseFree: false,
        Filter.vegetarian: false,
        Filter.vegan: false,
      });

  void setFilters(Map<Filter, bool> chosenFilters){
    state = chosenFilters;
  }

      void setFilter(Filter filter, bool isActive) {
        state = {
          ...state,
          filter: isActive,
        };
      }
}

final filtersProvider = 
    StateNotifierProvider<FiltersNotifier, Map<Filter, bool>>(
  (ref) => FiltersNotifier()); 

  final filteredMealsProvider = Provider((ref){
    final meals = ref.watch(mealsProvider);//Provider that depends on other provider.
    final activeFilters = ref.watch(filtersProvider);

    return meals.where((meal){
  if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree){
    return false;
  }
  if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree){
    return false;
  }
  if (activeFilters[Filter.vegetarian]! && !meal.isVegetarian){
    return false;
  }
  if (activeFilters[Filter.vegan]! && !meal.isVegan){
    return false;
  }
  return true;
}).toList();
  });