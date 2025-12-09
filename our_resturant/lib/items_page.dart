import 'package:flutter/material.dart';
import 'details_page.dart';

class ItemsPage extends StatelessWidget {
  final String? category;
  const ItemsPage({super.key, this.category});

  // الاصناف ككلها
  final List<Map<String, String>> allItems = const [

    {'name': 'بيتزا ببروني','image': 'assets/images/PepperoniPizza.jpg','price': '3700 ريال','cat': 'بيتزا'},
    {'name': 'بيتزا مارغريتا','image': 'assets/images/Marghrita.jpg','price': '3500 ريال','cat': 'بيتزا'},
    {'name': 'بيتزا جبن','image': 'assets/images/Cheese.jpg','price': '3200 ريال','cat': 'بيتزا'},
    {'name': 'بيتزا فطر','image': 'assets/images/Mashroom.jpg','price': '3300 ريال','cat': 'بيتزا'},

    {'name': 'برجر دجاج','image': 'assets/images/Burger.jpg','price': '2500 ريال','cat': 'فاست فود'},
    {'name': 'بطاطس','image': 'assets/images/french-fries.jpg','price': '1000 ريال','cat': 'فاست فود'},
    {'name': 'بروست','image': 'assets/images/Prosted.jpg','price': '3000 ريال','cat': 'فاست فود'},
    {'name': 'ويدجز','image': 'assets/images/Widges.jpg','price': '1800 ريال','cat': 'فاست فود'},
    {'name': 'أصابع دجاج','image': 'assets/images/chicken-fries.jpg','price': '2600 ريال','cat': 'فاست فود'},

    {'name': 'نودلز','image': 'assets/images/ChowMein.jpg','price': '2900 ريال','cat': 'أكل صيني'},
    {'name': 'دمبلنغ','image': 'assets/images/Dumplings.jpg','price': '3800 ريال','cat': 'أكل صيني'},
    {'name': 'مابو توفو','image': 'assets/images/MapoTofu.jpg','price': '4000 ريال','cat': 'أكل صيني'},
    {'name': 'قطع دجاج بالصوص','image': 'assets/images/istock.jpg','price': '3400 ريال','cat': 'أكل صيني'},


    {'name': 'سندويتش أفوكادو','image': 'assets/images/AvocadoSandwich.png','price': '2500 ريال','cat': 'سندويتشات'},
    {'name': 'سندويتش ستيك','image': 'assets/images/Steak-Sandwich.jpg','price': '3200 ريال','cat': 'سندويتشات'},
    {'name': 'دبل جبن','image': 'assets/images/chopped-cheese.jpg','price': '2000 ريال','cat': 'سندويتشات'},
    {'name': 'سندويتش خضار وأجبان','image': 'assets/images/Flavorful-Caprese-Sandwich.jpg','price': '2300 ريال','cat': 'سندويتشات'},
  ];

  @override
  Widget build(BuildContext context) {

    final items = category == null
        ? allItems
        : allItems.where((i) => i['cat'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category ?? "المنيو"),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      backgroundColor: const Color(0xFFFFF4EA),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Image.asset(item['image']!, width: 60, fit: BoxFit.cover),
              title: Text(item['name']!),
              subtitle: Text(item['price']!),
              trailing: const Icon(Icons.arrow_forward),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsPage(
                      name: item['name']!,
                      image: item['image']!,
                      price: item['price']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
