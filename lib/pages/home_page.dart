import 'package:closeted/components/garment_tile.dart';
import 'package:closeted/components/label_tag.dart';
import 'package:closeted/components/pri_button.dart';
import 'package:closeted/components/pri_textfield.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/pages/garment_details_page.dart';
import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // CONTROLLERS
  TextEditingController searchFieldController = TextEditingController();

  void viewFavorites() {
    Navigator.pushNamed(context, '/favoritespage');
  }

  // NAVIGATE TO DETAIL PAGE
  void viewGarmentDetails(int index) {
    final wardrobe = context.read<Wardrobe>();
    final List<Garment> catalog = wardrobe.wardrobe;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: ((context) => GarmentDetailsPage(garment: catalog[index])),
      ),
    );
  }

  void addNewGarment() {
    Navigator.pushNamed(context, '/newgarmentpage');
  }

  @override
  void initState() {
    super.initState();

    final wardrobe = context.read<Wardrobe>();
    wardrobe.updateWardrobe();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Wardrobe>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 88,
          elevation: 0,
          leading: Icon(Icons.spa, color: secondaryColor, size: 28),
          title: Text(
            "Closeted",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight(600)),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: viewFavorites,
              icon: Icon(Icons.favorite_border, color: secondaryColor),
            ),
          ],
        ),

        floatingActionButton: IconButton(
          onPressed: addNewGarment,
          icon: Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: backgroundAltColor,
              shape: .circle,
              border: Border.all(color: secondaryColor.withAlpha(160)),
            ),
            child: Icon(Icons.add, color: primaryColor),
          ),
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

              // SEARCHBAR
              PrimaryTextField(
                controller: searchFieldController,
                hintText: "T-Shirt, Trousers, Sneakers, etc.",
                suffix: GestureDetector(
                  child: Icon(Icons.search, color: tertiaryColor),
                ),
              ),

              const SizedBox(height: 20),

              // WARDROBE
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  // TITLE
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "WARDROBE",
                        style: TextStyle(
                          color: textAltColor,
                          fontSize: 16,
                          fontWeight: FontWeight(700),
                        ),
                      ),

                      Text(
                        "All your clothes in one place",
                        style: TextStyle(
                          color: textAltColor,
                          fontSize: 12,
                          fontWeight: FontWeight(500),
                        ),
                      ),
                    ],
                  ),

                  // TOTAL CLOTHES COUNT
                  LabelTag(
                    text: value.totalGarments.toString(),
                    fontSize: 12,
                    borderRadius: 100,
                  ),
                ],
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
                itemCount: value.totalGarments,
                itemBuilder: (context, index) => GarmentTile(
                  garment: value.wardrobe[index],
                  onTap: () => viewGarmentDetails(index),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
