import 'package:flutter/material.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/themes/colors.dart';

class GarmentDetailsPage extends StatefulWidget {
  final Garment garment;

  const GarmentDetailsPage({super.key, required this.garment});

  @override
  State<GarmentDetailsPage> createState() => _GarmentDetailsPageState();
}

class _GarmentDetailsPageState extends State<GarmentDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 88,
        elevation: 0,
      ),
      body: Column(
        children: [
          // SCROLLABLE GARMENT DETAILS
          Expanded(
            child: ListView(
              children: [
                // IMAGE
                Image.asset(widget.garment.imgPath),
                // NAME

                // MATERIAL

                //
              ],
            ),
          ),
          // ACTION BUTTONS
        ],
      ),
    );
  }
}
