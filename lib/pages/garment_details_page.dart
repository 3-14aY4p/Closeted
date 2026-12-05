import 'dart:async';

import 'package:closeted/components/pri_button.dart';
import 'package:closeted/components/sec_button.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GarmentDetailsPage extends StatefulWidget {
  final Garment garment;

  const GarmentDetailsPage({super.key, required this.garment});

  @override
  State<GarmentDetailsPage> createState() => _GarmentDetailsPageState();
}

class _GarmentDetailsPageState extends State<GarmentDetailsPage> {
  IconData favoriteIcon = Icons.favorite_border;

  void deleteGarment() {
    final wardrobe = context.read<Wardrobe>();

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: ((context) => AlertDialog(
        actionsAlignment: .spaceBetween,
        content: Text(
          "Delete from wardrobe?",
          style: TextStyle(
            color: primaryColor,
            fontSize: 16,
            fontWeight: FontWeight(500),
          ),
        ),
        actions: [
          PrimaryButton(
            onPressed: () {
              wardrobe.removeFromWardrobe(widget.garment);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            size: Size.fromWidth(.maxFinite),
            child: Text("Yes"),
          ),
          SecondaryButton(
            onPressed: () {
              Navigator.pop(context);
            },
            size: Size.fromWidth(.maxFinite),
            child: Text("No"),
          ),
        ],
      )),
    );
  }

  void toggleFavorite() {
    final wardrobe = context.read<Wardrobe>();
    final List<Garment> favorites = wardrobe.favorites;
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
        title: Text(
          "Garment Details",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => deleteGarment(),
            icon: Icon(Icons.delete_outline, color: errorColor),
          ),
        ],
      ),

      floatingActionButton: IconButton(
        onPressed: () {}, // TODO: onEditPressed
        icon: Container(
          height: 54,
          width: 54,
          decoration: BoxDecoration(
            color: backgroundAltColor,
            shape: .circle,
            border: Border.all(color: secondaryColor.withAlpha(160)),
          ),
          child: Icon(Icons.edit_outlined, color: secondaryColor),
        ),
      ),

      body: Padding(
        padding: const .only(right: 24, left: 24, bottom: 24),
        child: ListView(
          children: [
            // IMAGE
            Container(
              clipBehavior: .antiAlias,
              decoration: BoxDecoration(borderRadius: .circular(16)),
              child: Image.asset(widget.garment.imgPath, fit: .cover),
            ),

            const SizedBox(height: 12),

            // NAME
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  widget.garment.name,
                  style: TextStyle(
                    fontFamily: "Lora",
                    fontSize: 20,
                    fontWeight: FontWeight(600),
                  ),
                ),
                IconButton(
                  onPressed: () => toggleFavorite(),
                  icon: Icon(favoriteIcon, color: secondaryColor),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Divider(color: accentColor.withAlpha(120)),

            const SizedBox(height: 8),

            // COLOR
            Text(
              "Color:",
              style: TextStyle(
                color: secondaryColor,
                fontFamily: "Lora",
                fontSize: 12,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const .only(left: 12),
              child: Text(
                widget.garment.color,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
              ),
            ),

            const SizedBox(height: 16),

            // TYPE
            Text(
              "Type:",
              style: TextStyle(
                color: secondaryColor,
                fontFamily: "Lora",
                fontSize: 12,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const .only(left: 12),
              child: Text(
                widget.garment.type,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
              ),
            ),

            const SizedBox(height: 16),

            // SIZE
            Text(
              "Size:",
              style: TextStyle(
                color: secondaryColor,
                fontFamily: "Lora",
                fontSize: 12,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const .only(left: 12),
              child: Text(
                widget.garment.size,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
              ),
            ),

            const SizedBox(height: 16),

            // MATERIAL
            Text(
              "Materials:",
              style: TextStyle(
                color: secondaryColor,
                fontFamily: "Lora",
                fontSize: 12,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const .only(left: 12),
              child: Text(
                widget.garment.materials.isNotEmpty
                    ? widget.garment.materials.toString().replaceAll(
                        RegExp("\\[|\\]"),
                        "",
                      )
                    : "(unknown)",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
              ),
            ),

            const SizedBox(height: 16),

            // BRAND
            Text(
              "Brand:",
              style: TextStyle(
                color: secondaryColor,
                fontFamily: "Lora",
                fontSize: 12,
                fontWeight: FontWeight(500),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const .only(left: 12),
              child: Text(
                widget.garment.brand,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
