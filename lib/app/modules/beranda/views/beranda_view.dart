import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resepku/app/data/models/resep.dart';
import 'package:resepku/app/routes/app_pages.dart';
import '../controllers/beranda_controller.dart';

class BerandaView extends GetView<BerandaController> {
  final BerandaController controller = Get.put(BerandaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/logo1.png', height: 30),
            SizedBox(width: 10),
            Text(
              'Food Recipes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Roboto',
              ),
            ),
          ],
        ),
        actions: <Widget>[
          PopupMenuButton<int>(
            onSelected: (value) {
              if (value == 0) Get.toNamed(Routes.HTTP); // ganti sesuai route
            },
            itemBuilder:
                (context) => [
                  const PopupMenuItem(value: 0, child: Text("NEWS")),
                ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(
              () => TextField(
                onChanged: controller.updateSearchText,
                controller: controller.searchController,
                decoration: InputDecoration(
                  hintText: 'Search recipes...',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isListening.value ? Icons.mic : Icons.mic_none,
                    ),
                    onPressed: () {
                      if (controller.isListening.value) {
                        controller.stopListening();
                      } else {
                        controller.startListening();
                      }
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 10),
          Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:
                    controller.categories.map((category) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ChoiceChip(
                          label: Text(category),
                          selected:
                              controller.selectedCategory.value == category,
                          onSelected:
                              (_) => controller.selectCategory(category),
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Obx(() {
              var resepList = controller.filteredResep;
              return GridView.builder(
                padding: const EdgeInsets.all(16.0),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: resepList.length,
                itemBuilder: (context, index) {
                  Resep resep = resepList[index];
                  bool isFav = controller.isFavorite(resep.imagePath);

                  return GestureDetector(
                    onTap: () {
                      Get.to(() => RecipeDetailPage(resep: resep));
                    },
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            resep.imagePath,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : Colors.white,
                            ),
                            onPressed: () {
                              controller.toggleFavorite(resep.imagePath);
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class RecipeDetailPage extends StatelessWidget {
  final Resep resep;

  const RecipeDetailPage({required this.resep});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(resep.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              resep.imagePath,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resep.name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    resep.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 16),
                  Text('Bahan-bahan:', style: _sectionTitleStyle()),
                  ...resep.ingredients.map(
                    (item) => Text('- $item', style: _itemStyle()),
                  ),
                  SizedBox(height: 16),
                  Text('Bumbu halus:', style: _sectionTitleStyle()),
                  ...resep.bumbu.map(
                    (item) => Text('- $item', style: _itemStyle()),
                  ),
                  SizedBox(height: 16),
                  Text('Pelengkap:', style: _sectionTitleStyle()),
                  ...resep.pelengkap.map(
                    (item) => Text('- $item', style: _itemStyle()),
                  ),
                  SizedBox(height: 16),
                  Text('Cara Pembuatan:', style: _sectionTitleStyle()),
                  ...resep.steps.map(
                    (item) => Text('- $item', style: _itemStyle()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _sectionTitleStyle() =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

  TextStyle _itemStyle() => TextStyle(fontSize: 16);
}
