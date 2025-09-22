import 'package:cardinal_quotes/themes/theme.dart';
import 'package:flutter/material.dart';

// Grid of categories
class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: const [
          CategoryCard(title: "Cardinal/nSounds", imagePath: "assets/images/CategoryGrid/Cardinal Sounds.png"),
          CategoryCard(title: "Wallpaper", imagePath: "assets/images/CategoryGrid/wallpaper.png"),
          CategoryCard(title: "Nature/nSounds", imagePath: "assets/images/CategoryGrid/nature sounds.png"),
          CategoryCard(title: "Sleeping/nSounds", imagePath: "assets/images/CategoryGrid/sleeping sounds.png"),
          CategoryCard(title: "Meditation", imagePath: "assets/images/CategoryGrid/mdi_meditation.png"),
          CategoryCard(title: "Breathing/nExercises", imagePath: "assets/images/CategoryGrid/breathing exercises.png"),
          CategoryCard(title: "Short/nMeditations", imagePath: "assets/images/CategoryGrid/short mediations.png"),
          CategoryCard(title: "Meditational/nAudios", imagePath: "assets/images/CategoryGrid/meditational audios.png"),
          CategoryCard(title: "Top/nQuotes", imagePath: "assets/images/CategoryGrid/top quotes.png"),
          CategoryCard(title: "Soul/nCheck-In", imagePath: "assets/images/CategoryGrid/soul check-in.png"),
          CategoryCard(title: "Sacred/nJournals", imagePath: "assets/images/CategoryGrid/Sacred journals.png"),
          CategoryCard(title: "Medicine/nNotes", imagePath: "assets/images/CategoryGrid/medicine notes.png"),
          CategoryCard(title: "Memorial/nCards", imagePath: "assets/images/CategoryGrid/memorial cards.png"),
          CategoryCard(title: "Save", imagePath: "assets/images/CategoryGrid/save.png"),
          CategoryCard(title: "Cardinal/nQuotes", imagePath: "assets/images/CategoryGrid/cardinal quotes.png"),
        ],
      ),
    );
  }
}

//Category Card design
class CategoryCard extends StatelessWidget {
  final String title;
  final String imagePath; 

  const CategoryCard({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: 30, height: 30),
          const SizedBox(height: 3),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
