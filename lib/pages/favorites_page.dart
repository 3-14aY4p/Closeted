import 'package:closeted/components/garment_tile.dart';
import 'package:closeted/components/label_tag.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/pages/garment_details_page.dart';
import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // NAVIGATE TO DETAIL PAGE
  void viewGarmentDetails(int index) {
    final wardrobe = context.read<Wardrobe>();
    final List<Garment> catalog = wardrobe.favorites;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: ((context) => GarmentDetailsPage(garment: catalog[index])),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wardrobe = context.read<Wardrobe>();
    wardrobe.updateWardrobe();

    return Consumer<Wardrobe>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 88,
          elevation: 0,
          title: Text(
            "Favorites",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
          ),
          centerTitle: true,
          actions: [
            // TOTAL CLOTHES COUNT
            Padding(
              padding: const .symmetric(horizontal: 16),
              child: LabelTag(
                text: value.totalFavorites.toString(),
                fontSize: 12,
                borderRadius: 100,
              ),
            ),
          ],
        ),

        body: Padding(
          padding: const .only(right: 24, left: 24, bottom: 24),
          child: GridView.builder(
            padding: const .all(4),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              mainAxisExtent: 160,
            ),
            itemCount: value.totalFavorites,
            itemBuilder: (context, index) => GarmentTile(
              garment: value.favorites[index],
              onTap: () => viewGarmentDetails(index),
            ),
          ),
        ),
      ),
    );
  }
}
