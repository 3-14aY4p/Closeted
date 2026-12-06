THE APP IDEA!!
    - A digital wardrobe: a way to track/record pieces of clothing and
      accessories that you own
    - This is for those that love to plan and coordinate their outfits
    - This can also just be for someone that loves organizing/tracking

    MORE THINGS I WANTED TO ADD (but didn't have enough 12AMs to):
    - search/filter function: searching for clothing by name, category,
      color, brand, etc.
    - outfit randomizer: just a simple randomizer; would've probably
      ran on simple probability logic (no algorithms)

THE DATA MODELS:
    - Garment class
        - main class for the item models; all information regarding the
          object is stored here

    - Wardrobe class
        - the storage model; the "single source of truth"

THE SCREENS:
    - intro_page.dart
        - just a simple intro page displaying the logo, app name, and
          the motto(?)

    - home_page.dart
        - where the "wardrobe" contents are shown; it also shows the
          current count of the saved contents
        - you can add to your "wardrobe" by clicking on the floating
          action button with the plus sign on the bottom right

          - new_garment_page.dart
            - where the FA button leads to; you input and add in new
              records here

    - favorites_page.dart
        - where the "favorites" contents are shown; just like the home
          screen it also shows the current count of the saved contents

    - garment_details_page.dart
        - opens upon clicking a "garment tile"; you can also edit your
          records through here (as well as deleting and adding them to
          your favorites)

        - edit_garment_page.dart
            - where the edit button leads to; everything is editable
