import 'package:daily_spark/cubits/cubit/random_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/cubit/meals_details_cubit.dart';
import '../cubits/cubit/meals_details_state.dart';
import '../cubits/cubit/random_state.dart';
import '../database/randomHelper.dart';

class RandomMealScreen extends StatelessWidget {

  const RandomMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RandomCubit()..getMeals(),
      child: Scaffold(
        appBar: AppBar(title: const Text('حظك اليوم 🍲')),
        // استخدام Builder عشان نقدر نوصل للـ context بتاع الكيوبيت جوه الشاشة
        body: BlocBuilder<RandomCubit, RandomState>(
                builder: (context, state) {
                  if (state is RandomLoading) {
                    return const Center(child: CircularProgressIndicator(color: Colors.orange));
                  } else if (state is RandomError) {
                    return Center(child: Text(state.message));
                  } else if (state is RandomSuccess) {


                    final randomList = state.randomMeals;

                    return ListView.builder(
                        itemCount: randomList.length,
                        itemBuilder: (context, index) {
                          final currentRandom = randomList[index];
                          return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.network(
                                      currentRandom.image, width: 200,
                                      height: 200,
                                      fit: BoxFit.cover),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  currentRandom.name,
                                  style: const TextStyle(fontSize: 24,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  currentRandom.instructions,
                                  style: const TextStyle(
                                      fontSize: 16, height: 1.5),
                                  textAlign: TextAlign.justify,
                                ),
                                const SizedBox(height: 30),
                                // زرار عشان يجيب أكلة تانية عشوائية
                          BlocBuilder<RandomCubit, RandomState>(
                          builder: (context, state) {
                          return ElevatedButton.icon(
                          onPressed: (){

                          context
                              .read<RandomCubit>()
                              .getMeals();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('مش عجباني، هات غيرها!'),
                          style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          ),
                          );
                          })

                              ],
                            ),
                          );

                        }
                    );
                  }
                  return const SizedBox();
                },
              ),
      )
    );
  }
}