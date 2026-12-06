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

    // final wardrobe = context.read<Wardrobe>();

    // imageFile = null;
    // nameController.clear();
    // colorController.clear();
    // categoryController.clear();
    // sizeController.clear();
    // materialsController.clear();
    // brandController.clear();

    // showDialog(
    //   barrierDismissible: false,
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text(
    //       "Add new garment",
    //       style: TextStyle(
    //         color: secondaryColor,
    //         fontSize: 16,
    //         fontWeight: FontWeight(600),
    //       ),
    //     ),
    //     content: ListView(
    //       shrinkWrap: true,
    //       children: [
    //         Flex(
    //           direction: .horizontal,
    //           children: [
    //             IconButton(
    //               onPressed: () => pickImage(ImageSource.camera),
    //               icon: Icon(Icons.camera_alt_outlined, color: secondaryColor),
    //             ),
    //             Expanded(child: LabelTag(text: "Pick an image.", fontSize: 12)),
    //             IconButton(
    //               onPressed: () => pickImage(ImageSource.gallery),
    //               icon: Icon(Icons.image_outlined, color: secondaryColor),
    //             ),
    //           ],
    //         ),
    //         const SizedBox(height: 8),
    //         DropdownMenu(
    //           initialSelection: "Tops",

    //           textStyle: TextStyle(
    //             color: primaryColor,
    //             fontSize: 12,
    //             fontWeight: FontWeight(500),
    //           ),
    //           menuStyle: MenuStyle(
    //             maximumSize: WidgetStatePropertyAll(Size.fromWidth(160)),
    //             shadowColor: WidgetStatePropertyAll(Colors.transparent),
    //             backgroundColor: WidgetStatePropertyAll(backgroundColor),
    //             side: WidgetStatePropertyAll(
    //               BorderSide(color: secondaryColor.withAlpha(175)),
    //             ),
    //           ),
    //           width: .maxFinite,
    //           label: Text(
    //             "Category",
    //             style: TextStyle(color: secondaryColor, fontSize: 12),
    //           ),
    //           controller: categoryController,
    //           inputDecorationTheme: InputDecorationTheme(
    //             suffixIconColor: tertiaryColor,

    //             fillColor: Colors.white,
    //             filled: true,

    //             enabledBorder: OutlineInputBorder(
    //               borderSide: BorderSide(color: tertiaryColor, width: 1),
    //               borderRadius: .circular(16),
    //             ),
    //             focusedBorder: OutlineInputBorder(
    //               borderSide: BorderSide(color: secondaryColor, width: 1),
    //               borderRadius: .circular(16),
    //             ),
    //           ),
    //           dropdownMenuEntries: [
    //             DropdownMenuEntry(
    //               value: "Tops",
    //               label: "Tops",
    //               style: ButtonStyle(
    //                 textStyle: WidgetStatePropertyAll(
    //                   TextStyle(
    //                     fontFamily: "Poppins",
    //                     fontSize: 12,
    //                     fontWeight: FontWeight(500),
    //                   ),
    //                 ),
    //                 foregroundColor: WidgetStatePropertyAll(secondaryColor),
    //               ),
    //             ),
    //             DropdownMenuEntry(
    //               value: "Bottoms",
    //               label: "Bottoms",
    //               style: ButtonStyle(
    //                 textStyle: WidgetStatePropertyAll(
    //                   TextStyle(
    //                     fontFamily: "Poppins",
    //                     fontSize: 12,
    //                     fontWeight: FontWeight(500),
    //                   ),
    //                 ),
    //                 foregroundColor: WidgetStatePropertyAll(secondaryColor),
    //               ),
    //             ),
    //             DropdownMenuEntry(
    //               value: "Footwear",
    //               label: "Footwear",
    //               style: ButtonStyle(
    //                 textStyle: WidgetStatePropertyAll(
    //                   TextStyle(
    //                     fontFamily: "Poppins",
    //                     fontSize: 12,
    //                     fontWeight: FontWeight(500),
    //                   ),
    //                 ),
    //                 foregroundColor: WidgetStatePropertyAll(secondaryColor),
    //               ),
    //             ),
    //             DropdownMenuEntry(
    //               value: "Innerwear",
    //               label: "Innerwear",
    //               style: ButtonStyle(
    //                 textStyle: WidgetStatePropertyAll(
    //                   TextStyle(
    //                     fontFamily: "Poppins",
    //                     fontSize: 12,
    //                     fontWeight: FontWeight(500),
    //                   ),
    //                 ),
    //                 foregroundColor: WidgetStatePropertyAll(secondaryColor),
    //               ),
    //             ),
    //             DropdownMenuEntry(
    //               value: "Accessory",
    //               label: "Accessory",
    //               style: ButtonStyle(
    //                 textStyle: WidgetStatePropertyAll(
    //                   TextStyle(
    //                     fontFamily: "Poppins",
    //                     fontSize: 12,
    //                     fontWeight: FontWeight(500),
    //                   ),
    //                 ),
    //                 foregroundColor: WidgetStatePropertyAll(secondaryColor),
    //               ),
    //             ),
    //           ],
    //         ),
    //         const SizedBox(height: 8),
    //         PrimaryTextField(
    //           controller: nameController,
    //           hintText: "School T-shirt",
    //           labelText: "Name",
    //         ),
    //         const SizedBox(height: 8),
    //         PrimaryTextField(
    //           controller: colorController,
    //           hintText: "Purple",
    //           labelText: "Color",
    //         ),
    //         const SizedBox(height: 8),
    //         PrimaryTextField(
    //           controller: sizeController,
    //           hintText: "XL",
    //           labelText: "Size",
    //         ),
    //         const SizedBox(height: 8),
    //         PrimaryTextField(
    //           controller: materialsController,
    //           hintText: "Cotton, Active Dry",
    //           labelText: "Materials",
    //         ),
    //         const SizedBox(height: 8),
    //         PrimaryTextField(
    //           controller: brandController,
    //           hintText: "A+",
    //           labelText: "Brand",
    //         ),
    //         const SizedBox(height: 8),
    //       ],
    //     ),
    //     actions: [
    //       SecondaryButton(
    //         onPressed: () {
    //           if (nameController.text.isEmpty ||
    //               colorController.text.isEmpty ||
    //               categoryController.text.isEmpty ||
    //               sizeController.text.isEmpty) {
    //             ScaffoldMessenger.of(context).showSnackBar(
    //               SnackBar(
    //                 content: Text("ERROR: Don't leave fields empty."),
    //                 duration: const Duration(seconds: 1),
    //               ),
    //             );
    //             return;
    //           }

    //           Garment newGarment = Garment(
    //             imgFile: imageFile != null
    //                 ? imageFile!
    //                 : File("lib/assets/images/blank.png"),
    //             name: nameController.text.trim(),
    //             color: colorController.text.trim(),
    //             category: categoryController.text.trim(),
    //             size: sizeController.text.trim(),
    //             materials: materialsController.text.trim().isNotEmpty
    //                 ? materialsController.text.split("\\s*,\\s*")
    //                 : [],
    //             brand: brandController.text.trim().isNotEmpty
    //                 ? brandController.text.trim()
    //                 : "(Unknown)",
    //           );
    //           wardrobe.addToWardrobe(newGarment);

    //           Navigator.pop(context);
    //         },
    //         size: Size.fromWidth(.maxFinite),
    //         child: Text("Yes"),
    //       ),
    //       TertiaryButton(
    //         onPressed: () {
    //           Navigator.pop(context);
    //         },
    //         size: Size.fromWidth(.maxFinite),
    //         child: Text("No"),
    //       ),
    //     ],
    //   ),
    // );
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
