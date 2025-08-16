import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/meals_provider.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/main_drawer.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/providers/favorites_provider.dart';
import 'package:meals/providers/filters_provider.dart';

const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan:false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int selectedPageIndex = 0;

  void selectPage(int index){
   setState(() {//help to get updated 
     selectedPageIndex = index;
   });
  }
//define function identifier
  void setScreen(String identifier) async{
   Navigator.of(context).pop();//"POP" Helps to close the page
   if (identifier == 'filters'){ 
     await Navigator.of(context).push<Map<Filter, bool>>(
    MaterialPageRoute(//UPDATE FROM THE FILTER.
      builder: (ctx) => FiltersScreen(),),
   );   
   
   } /*else {//'is replaced by NAVIGATOR.OF(CONTEXT).POP();'
    Navigator.of(context).pop();
   }*/
  }
  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(mealsProvider);
    final activeFilters = ref.watch(filtersProvider);
final availableMeals = ref.watch(filteredMealsProvider);

    Widget activePage = CategoriesScreen(
     availableMeals: availableMeals,
      ); //is supportive for button navigation
    
    var activePageTitle = 'Categories';

    if (selectedPageIndex == 1){
      final favoriteMeals = ref.watch(favoriteMealsProvider);
       activePage = MealsScreen( 
        meals: favoriteMeals, 
      );
       activePageTitle = 'Your Favorites';
    }
    
    return  Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer:MainDrawer(onSelectScreen: setScreen,),
      body: activePage,//as a value of body indicates the selected screen which is the active screen
      bottomNavigationBar:BottomNavigationBar(
         onTap: selectPage,
         currentIndex: selectedPageIndex,
         items: const[
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label:'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label:'Favorite',),
         ],
      ) ,
    );
  }
}