import 'package:closeted/components/label_tag.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/themes/colors.dart';
import 'package:flutter/material.dart';

class GarmentTile extends StatelessWidget {
  final Garment garment;
  final void Function()? onTap;
  const GarmentTile({super.key, required this.garment, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: .antiAlias,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: .circular(12),
          boxShadow: [
            BoxShadow(color: secondaryColor.withAlpha(160), spreadRadius: 1),
          ],
        ),
        child: Flex(
          direction: .vertical,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            // GARMENT PICTURE
            Stack(
              alignment: .topRight,
              children: [
                Image.asset(
                  garment.imgPath.isNotEmpty
                      ? garment.imgPath
                      : "lib/assets/images/blank.png",
                  fit: .cover,
                  height: 100,
                  width: double.maxFinite,
                ),
                garment.isFavourite
                    ? Positioned(
                        top: 4,
                        right: 4,
                        child: Container(
                          height: 32,
                          width: 32,
                          decoration: BoxDecoration(
                            color: backgroundAltColor.withAlpha(200),
                            shape: .circle,
                          ),
                          child: Icon(
                            Icons.favorite,
                            size: 18,
                            color: secondaryColor.withAlpha(185),
                          ),
                        ),
                      )
                    : Container(),
              ],
            ),
            // idk just stuffs
            Expanded(
              child: Container(
                padding: const .symmetric(vertical: 8, horizontal: 12),
                alignment: .topStart,
                child: Row(
                  children: [
                    // GARMENT DETAILS
                    Column(
                      mainAxisAlignment: .start,
                      crossAxisAlignment: .start,
                      spacing: 4,
                      children: [
                        // GARMENT NAME
                        Text(
                          garment.name,
                          style: TextStyle(
                            color: secondaryColor,
                            fontFamily: "Lora",
                            fontSize: 12,
                            fontWeight: FontWeight(700),
                          ),
                        ),
                        // GARMENT MATERIAL
                        LabelTag(
                          text: garment.category,
                          fontSize: 8,
                          padding: const .symmetric(
                            vertical: 4,
                            horizontal: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
