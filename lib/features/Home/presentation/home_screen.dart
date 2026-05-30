import 'package:flutter/material.dart';
import 'package:islami/features/Home/presentation/widgets/Hadeath/hadeath_page.dart';
import 'package:islami/features/Home/presentation/widgets/Quran/quran_page.dart';
import 'package:islami/features/Home/presentation/widgets/custom_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<int> val = ValueNotifier(2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: QuranPage(),
      bottomNavigationBar: CustomNavigationBar(select: val),
    );
  }
}
