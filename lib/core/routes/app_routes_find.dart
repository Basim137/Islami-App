import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/features/Home/presentation/home_screen.dart';
import 'package:islami/features/Introducation/intro_screen.dart';
import 'package:islami/features/details/presentation/sura_details_screen.dart';
import 'package:islami/features/splash/splash_screen.dart';

class AppRoutesFind {
  static Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case AppRoutes.introducation:
        return MaterialPageRoute(builder: (context) => IntroducationScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case AppRoutes.suraView:
        return MaterialPageRoute(
          builder: (context) => SuraDetailsScreen(
            sura:
                '[1] بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ [2] الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ [3] الرَّحْمَنِ الرَّحِيمِ [4] مَالِكِ يَوْمِ الدِّينِ [5] إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ [6] اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ [7] صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّين',
            suraName: 'الفاتحه',
          ),
        );

      default:
        return null;
    }
  }
}
