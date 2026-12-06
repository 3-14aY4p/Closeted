import 'package:closeted/components/sec_button.dart';
import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("lib/assets/images/image_1.jpg"),
            fit: .cover,
            opacity: 0.30,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const .all(32),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                // APP LOGO
                SizedBox(
                  height: 100,
                  width: 100,
                  child: Image.asset(
                    "lib/assets/icons/button.png",
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 16),

                // APP NAME
                Text(
                  "Closeted",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 64,
                    fontWeight: FontWeight(500),
                  ),
                ),

                // APP DESC
                Text(
                  "Play with fashion, not feelings.",
                  style: TextStyle(
                    color: textAltColor,
                    fontFamily: "Lora",
                    fontSize: 16,
                    fontWeight: FontWeight(500),
                  ),
                ),

                const SizedBox(height: 64),

                // PROCEED BUTTON
                SecondaryButton(
                  onPressed: () {
                    // navigates to home page
                    Navigator.pushNamed(context, '/homepage');
                  },
                  size: Size(280, 64),
                  radius: 44,
                  child: Row(
                    mainAxisAlignment: .center,
                    spacing: 16,
                    children: [
                      Text("Get Started", style: TextStyle(fontSize: 16)),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
