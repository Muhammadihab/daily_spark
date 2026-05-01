import 'package:daily_spark/cubits/cubit/meals_details_cubit.dart';
import 'package:daily_spark/cubits/cubit/meals_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DishDetailsScreen extends StatelessWidget {
  final String mealId;
  const DishDetailsScreen({
    super.key, required this.mealId,

  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MealDetailsCubit(mealId:mealId)..getMealsDetails(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Dish Details')),
        body: BlocBuilder<MealDetailsCubit, MealsDetailsState>(
            builder: (context, state) {
              if (state is MealsDetailsLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.orange),
                );
              } else if (state is MealDetailsError) {
                return const Center(child: Text(' خطأ'));
              } else if (state is MealsDetailsSuccess) {
                final mealsDetailsList = state.mealDetails;
                return ListView.builder(
                    itemCount: mealsDetailsList.length,
                    itemBuilder: (context, index) {
                      final currentMealDetail = mealsDetailsList[index];


                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                          Text(currentMealDetail.name
                          ,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(15),
                                bottomLeft: Radius.circular(15),
                              ),
                              child:  Image.network(currentMealDetail.image
                            ,width: 120,height: 120,fit: BoxFit.cover,)
                          ),

                        const SizedBox(height: 20),
                         Text(currentMealDetail.instructions,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        ],
                      ),);
                    }
                );
              }
              return const SizedBox();

            },

      ),
      ),
    );
  }
}
