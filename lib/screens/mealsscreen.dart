import 'package:daily_spark/cubits/cubit/meals_cubit.dart';
import 'package:daily_spark/screens/dishdetailsscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cubit/meals_state.dart';
import '../models/model.dart';

class MealsScreen extends StatelessWidget {
  final String? category;
  const MealsScreen({super.key, this.category});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MealsCubit()..categoryName = category..getMeals(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Main Dish')),
        body: BlocBuilder<MealsCubit, MealsState>(
          builder: (context, state) {
            if (state is MealsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              );
            } else if (state is MealsError) {
              return const Center(child: Text(' خطأ'));
            } else if (state is MealsSuccess) {
              final mealsList = state.meals;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  itemCount: mealsList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final MealsModel currentMeal = mealsList[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DishDetailsScreen(mealId: currentMeal.id,

                            ),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        clipBehavior: Clip.antiAlias,
                        elevation: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Container(
                                // لون خلفية خفيف (مثلاً برتقالي فاتح جداً)
                                color: Colors.orange.withOpacity(0.2),
                                child: Center(
                                  child: Image.network(currentMeal.image),
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                currentMeal.name ?? 'بدون اسم',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

              );
            }
            return const SizedBox();
          },

        ),

      ),

    );
  }
}
