import 'package:flutter/material.dart';
import 'package:islami/features/details/presentation/widgets/ayah.dart';

class SuraAyatView extends StatefulWidget {
  final List<String> ayat;

  const SuraAyatView({super.key, required this.ayat});

  @override
  State<SuraAyatView> createState() => _SuraAyatViewState();
}

class _SuraAyatViewState extends State<SuraAyatView> {
  int? isTapped;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.ayat.length,
      itemBuilder: (context, index) => Ayah(
        onPressed: () {
          setState(() {
            isTapped = index;
          });
        },
        isPressed: index == isTapped,
        ayah: widget.ayat[index],
      ),
    );
  }
}
