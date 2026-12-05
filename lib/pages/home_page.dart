import 'package:flutter/material.dart';
import 'package:closeted/components/garment_tile.dart';
import 'package:closeted/components/pri_button.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/pages/garment_details_page.dart';
import 'package:closeted/themes/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // WARDROBE LIST
  List<Garment> garmentCatalog = [
    Garment(
      name: "Black Shirt",
      type: "Top",
      material: "Cotton",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/shirt_1.jpg",
    ),
    Garment(
      name: "White Shirt",
      type: "Top",
      material: "Cotton",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/shirt_2.jpg",
    ),
    Garment(
      name: "Pink Shirt",
      type: "Top",
      material: "Cotton",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/shirt_3.jpg",
    ),
    Garment(
      name: "Beige Pants",
      type: "Bottom",
      material: "Hemp",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/pants_1.jpg",
    ),
    Garment(
      name: "Orange Pants",
      type: "ToBottomp",
      material: "Twill",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/pants_2.jpg",
    ),
    Garment(
      name: "Black Pants",
      type: "Bottom",
      material: "Leather",
      season: "Hot Season",
      imgPath: "lib/assets/images/samples/pants_3.jpg",
    ),
  ];

  // NAVIGATE TO DETAIL PAGE
  void viewGarmentDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: ((context) =>
            GarmentDetailsPage(garment: garmentCatalog[index])),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 88,
        elevation: 0,
        leading: Icon(Icons.menu, color: textAltColor, size: 28),
        title: Text(
          "Closeted",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight(600)),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const .only(right: 24, left: 24, bottom: 24),
        child: ListView(
          children: [
            // HEADER BANNER
            Container(
              padding: const .all(20),
              height: 180,
              width: .maxFinite,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("lib/assets/images/image_3.jpg"),
                  fit: .cover,
                  opacity: 0.60,
                ),
                borderRadius: .circular(24),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  // HEADING
                  Text(
                    "Discover your style",
                    style: TextStyle(
                      color: textColor,
                      fontSize: 28,
                      fontWeight: FontWeight(500),
                    ),
                  ),
                  // SUBHEADING
                  Text(
                    "Leave your comfort zone",
                    style: TextStyle(
                      color: textColor,
                      fontFamily: "Lora",
                      fontSize: 16,
                      fontWeight: FontWeight(500),
                    ),
                  ),

                  Spacer(),

                  // TODO: CTA BUTTON (or something)
                  PrimaryButton(
                    onPressed: () {},
                    size: Size.fromHeight(44),
                    radius: 24,
                    child: Row(
                      mainAxisAlignment: .center,
                      spacing: 16,
                      children: [
                        Text("Try new styles"),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // WARDROBE
            Text(
              "WARDROBE",
              style: TextStyle(
                color: textAltColor,
                fontSize: 20,
                fontWeight: FontWeight(700),
              ),
            ),

            const SizedBox(height: 10),

            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: const .all(4),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                mainAxisExtent: 160,
              ),
              itemCount: garmentCatalog.length,
              itemBuilder: (context, index) => GarmentTile(
                garment: garmentCatalog[index],
                onTap: () => viewGarmentDetails(index),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
