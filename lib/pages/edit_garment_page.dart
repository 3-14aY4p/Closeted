import 'dart:io';

import 'package:closeted/components/label_tag.dart';
import 'package:closeted/components/pri_textfield.dart';
import 'package:closeted/components/sec_button.dart';
import 'package:closeted/components/ter_button.dart';
import 'package:closeted/models/garment.dart';
import 'package:closeted/models/wardrobe.dart';
import 'package:closeted/pages/garment_details_page.dart';
import 'package:closeted/themes/colors.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';

class EditGarmentPage extends StatefulWidget {
  final Garment garment;
  const EditGarmentPage({super.key, required this.garment});

  @override
  State<EditGarmentPage> createState() => _EditGarmentPageState();
}

class _EditGarmentPageState extends State<EditGarmentPage> {
  // CONTROLLERS
  TextEditingController nameController = TextEditingController();
  TextEditingController colorController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController sizeController = TextEditingController();
  TextEditingController materialsController = TextEditingController();
  TextEditingController brandController = TextEditingController();

  String? imagePath;
  File? imageFile;
  final picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Edit Image',
            backgroundColor: backgroundColor,
            activeControlsWidgetColor: secondaryColor,
            toolbarColor: backgroundColor,
            toolbarWidgetColor: secondaryColor,
            aspectRatioPresets: [CropAspectRatioPreset.square],
          ),
        ],
      );

      final dirPath = (await getApplicationDocumentsDirectory()).path;
      if (croppedFile != null) {
        setState(() async {
          final String fileName = basename(croppedFile.path);
          await XFile(croppedFile.path).saveTo('$dirPath/$fileName');

          imageFile = File('$dirPath/$fileName');
        });
      } else {
        setState(() async {
          final String fileName = basename(pickedFile.path);
          await XFile(pickedFile.path).saveTo('$dirPath/$fileName');

          imageFile = File('$dirPath/$fileName');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    imageFile = File(widget.garment.imgPath);

    nameController.text = widget.garment.name;
    colorController.text = widget.garment.color;
    categoryController.text = widget.garment.category;
    sizeController.text = widget.garment.size;
    materialsController.text = widget.garment.materials;
    brandController.text = widget.garment.brand;

    final wardrobe = context.read<Wardrobe>();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 88,
        elevation: 0,
        leading: Icon(Icons.spa, color: secondaryColor, size: 28),
        title: Text(
          "Edit Garment",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const .only(right: 24, left: 24, bottom: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  // IMAGE
                  Container(
                    clipBehavior: .antiAlias,
                    height: 300,
                    width: .maxFinite,
                    decoration: BoxDecoration(
                      border: Border.all(color: secondaryColor.withAlpha(120)),
                      borderRadius: .circular(16),
                    ),
                    child: imageFile != null
                        ? Image.file(imageFile!, fit: .cover)
                        : Center(
                            child: Text(
                              "No image selected",
                              style: TextStyle(color: secondaryColor),
                            ),
                          ),
                  ),
                  const SizedBox(height: 8),
                  Flex(
                    direction: .horizontal,
                    children: [
                      IconButton(
                        onPressed: () => pickImage(ImageSource.camera),
                        icon: Icon(
                          Icons.camera_alt_outlined,
                          color: secondaryColor,
                        ),
                      ),
                      Expanded(
                        child: LabelTag(text: "Pick an image.", fontSize: 12),
                      ),
                      IconButton(
                        onPressed: () => pickImage(ImageSource.gallery),
                        icon: Icon(Icons.image_outlined, color: secondaryColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownMenu(
                    initialSelection: categoryController.text,

                    textStyle: TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight(500),
                    ),
                    menuStyle: MenuStyle(
                      maximumSize: WidgetStatePropertyAll(Size.fromWidth(160)),
                      shadowColor: WidgetStatePropertyAll(Colors.transparent),
                      backgroundColor: WidgetStatePropertyAll(backgroundColor),
                      side: WidgetStatePropertyAll(
                        BorderSide(color: secondaryColor.withAlpha(175)),
                      ),
                    ),
                    width: .maxFinite,
                    label: Text(
                      "Category",
                      style: TextStyle(color: secondaryColor, fontSize: 12),
                    ),
                    controller: categoryController,
                    inputDecorationTheme: InputDecorationTheme(
                      suffixIconColor: tertiaryColor,

                      fillColor: Colors.white,
                      filled: true,

                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: tertiaryColor, width: 1),
                        borderRadius: .circular(16),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: secondaryColor, width: 1),
                        borderRadius: .circular(16),
                      ),
                    ),
                    dropdownMenuEntries: [
                      DropdownMenuEntry(
                        value: "Tops",
                        label: "Tops",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                      DropdownMenuEntry(
                        value: "Bottoms",
                        label: "Bottoms",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                      DropdownMenuEntry(
                        value: "Footwear",
                        label: "Footwear",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                      DropdownMenuEntry(
                        value: "Headwear",
                        label: "Headwear",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                      DropdownMenuEntry(
                        value: "Innerwear",
                        label: "Innerwear",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                      DropdownMenuEntry(
                        value: "Accessory",
                        label: "Accessory",
                        style: ButtonStyle(
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            secondaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  PrimaryTextField(
                    controller: nameController,
                    hintText: "School T-shirt",
                    labelText: "Name",
                  ),
                  const SizedBox(height: 8),
                  PrimaryTextField(
                    controller: colorController,
                    hintText: "Purple",
                    labelText: "Color",
                  ),
                  const SizedBox(height: 8),
                  PrimaryTextField(
                    controller: sizeController,
                    hintText: "XL",
                    labelText: "Size",
                  ),
                  const SizedBox(height: 8),
                  PrimaryTextField(
                    controller: materialsController,
                    hintText: "Cotton, Active Dry",
                    labelText: "Materials",
                  ),
                  const SizedBox(height: 8),
                  PrimaryTextField(
                    controller: brandController,
                    hintText: "A+",
                    labelText: "Brand",
                  ),
                  const SizedBox(height: 8),
                ],
              ),
              const SizedBox(height: 12),
              Flex(
                direction: .horizontal,
                mainAxisSize: .min,
                spacing: 12,
                children: [
                  Flexible(
                    flex: 1,
                    child: SecondaryButton(
                      onPressed: () async {
                        if (imageFile == null ||
                            nameController.text.isEmpty ||
                            colorController.text.isEmpty ||
                            categoryController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("ERROR: Don't leave fields empty."),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                          return;
                        }

                        Garment newGarment = Garment(
                          imgPath: imageFile!.path,
                          name: nameController.text.trim(),
                          color: colorController.text.trim(),
                          category: categoryController.text.trim(),
                          size: sizeController.text.trim().isNotEmpty
                              ? sizeController.text.trim()
                              : "(Unknown)",
                          materials: materialsController.text.trim().isNotEmpty
                              ? materialsController.text.trim()
                              : "(Unknown)",
                          brand: brandController.text.trim().isNotEmpty
                              ? brandController.text.trim()
                              : "(Unknown)",
                          isFavourite: widget.garment.isFavourite,
                        );
                        wardrobe.editGarment(widget.garment, newGarment);

                        Navigator.pop(context);
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: ((context) =>
                                GarmentDetailsPage(garment: newGarment)),
                          ),
                        );
                      },
                      size: Size.fromWidth(.maxFinite),
                      child: Text("Save"),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: TertiaryButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      size: Size.fromWidth(.maxFinite),
                      child: Text("Cancel"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
