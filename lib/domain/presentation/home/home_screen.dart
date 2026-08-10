import 'package:flutter/material.dart';
import 'package:on_balance/domain/presentation/components/body_fat_card.dart';
import 'package:on_balance/domain/presentation/components/body_wather_card.dart';
import 'package:on_balance/domain/presentation/components/weight_card.dart';
import 'package:on_balance/domain/presentation/home/home_state.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeState(),
      child: HomeScreenContent(),
    );
  }
}

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 8),
          Expanded(child: WeightCard(weight: 72.4)),
          SizedBox(height: 8),
          Expanded(child: BodyWaterCard(water: 54.1)),
          SizedBox(height: 8),
          Expanded(child: BodyFatCard(bodyFat: 18.7)),
        ],
      ),
    );
  }
}
