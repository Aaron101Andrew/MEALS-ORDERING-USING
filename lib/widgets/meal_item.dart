import 'package:flutter/material.dart';
import 'package:meals/widgets/meal_item_trait.dart';
import 'package:meals/models/meal.dart';
import 'package:transparent_image/transparent_image.dart';

class MealItem extends StatelessWidget {
  const MealItem({
    super.key, 
  required this.meal,
  required this.onSelectMeal,});

  final Meal meal;
  //additional function that stores 'ONSELECTMEAL'
  final void Function(BuildContext context, Meal meal) onSelectMeal;
  
  String get affordabilityText {
    return meal.affordability.name[0].toUpperCase() + 
    meal.affordability.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      shape:RoundedRectangleBorder(
        borderRadius:BorderRadius.circular(8),),
      clipBehavior: Clip.hardEdge, //helps to cut off the image that is out of the border
      elevation: 2,
      child: InkWell(
      onTap:(){//'meal' is been passed as avalue
        onSelectMeal(context,meal);
      },
      child:Stack( //is used to put widget on top to one another
        children:[
          Hero(//Is a way to animate image that you want to changge then you go to a place where you want that image to be animated to "Meal_details"
            tag: meal.id,
            child: FadeInImage(//"FadeInImage" is been changed to
              placeholder: MemoryImage(kTransparentImage), 
              image: NetworkImage(meal.imageUrl), 
              fit:BoxFit.cover,
              height:200,
              width:double.infinity,
              ),
          ),
        Positioned(
           bottom: 0,
             left: 0,
             right: 0,
             child: Container(
              color: Colors.black54,
              padding: EdgeInsets.symmetric(vertical:6, horizontal:44),
              child: Column(
                children: [
                  Text(
                    meal.title,
                    maxLines: 2,
                    textAlign:TextAlign.center,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,//very long text
                    style:TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color:Colors.white,
                    )
                 
                  ),
                  SizedBox(height: 12),//metadata arrangement
                  Row(
                    mainAxisAlignment:MainAxisAlignment.center,//arrange metadate to the center.
                    children: [
                    MealItemTrait(icon:Icons.schedule, 
                    label:'${meal.duration}',),
                  
                  const SizedBox(width:12),
                  MealItemTrait(
                    icon:Icons.work, 
                    label:'$affordabilityText',),
                
                  const SizedBox(width:12),
                  MealItemTrait(
                    icon:Icons.attach_money, 
                    label:'$affordabilityText',)
                
                  ]),
                ],
              ),
             ),
        )
        ],
      ),
    ),);
  }
}