import 'package:islami/core/constants/image_paths.dart';

class IntroItemInfo {
  final String headImage;
  final String bodyImage;
  final String title;
  final String? describation;

  const IntroItemInfo({
    required this.headImage,
    required this.bodyImage,
    required this.title,
    this.describation,
  });
}

final List<IntroItemInfo> items = const [
  IntroItemInfo(
    headImage: AssetsPath.comonMosque,
    bodyImage: AssetsPath.introWelcome,
    title: 'Welcome To Islami App',
  ),
  IntroItemInfo(
    headImage: AssetsPath.comonMosque,
    bodyImage: AssetsPath.introMosque,
    title: 'Welcome To Islami',
    describation: 'We Are Very Excited To Have You In Our Community',
  ),
  IntroItemInfo(
    headImage: AssetsPath.comonMosque,
    bodyImage: AssetsPath.introQuran,
    title: 'Reading The Quran',
    describation: 'Read, and your Lord is the Most Generous',
  ),
  IntroItemInfo(
    headImage: AssetsPath.comonMosque,
    bodyImage: AssetsPath.introBearish,
    title: 'Bearish',
    describation: 'Praise the name of your Lord, the Most High',
  ),
  IntroItemInfo(
    headImage: AssetsPath.comonMosque,
    bodyImage: AssetsPath.introRadio,
    title: 'Holy Quran Radio',
    describation:
        'You can listen to the Holy Quran Radio through the application for free and easily',
  ),
];
