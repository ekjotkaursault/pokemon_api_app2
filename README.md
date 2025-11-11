# Pokémon Galaxy Battle

### Author: Ekjot Kaur  
**Course:** Mobile Web Development (CSD228)  
**Instructor:** Stephen Perelgut  
**Semester:** Fall 2025  

----

After cloning the repo, click on the "battle" icon at the top of the web page, to navigate towards the battle web-page (which is lab 5 work).

---

##  Project Overview

I have used lab4 as base code because it was mentioned in instructions. I have further extend the lab4 here, by adding lab5 required work. 

**Pokémon Galaxy Battle** is a Flutter-based web application developed as **Lab 5**, building upon **Lab 4** as the base code.  
It connects with the **Pokémon TCG API** to display Pokémon cards dynamically, allowing users to view Pokémon details and simulate battles between two random Pokémon cards.  
The project demonstrates **API integration, UI design, navigation, and logical programming** skills in Flutter.

---

##  Features

- **Lab 4:** Displays a scrollable list of Pokémon cards using data from the Pokémon TCG API.  
  - Each card shows a name and image.  
  - Cards are clickable and open an enlarged detailed view.  

- **Lab 5:** Introduces an interactive “Battle Mode.”  
  - Fetches two random Pokémon cards.  
  - Compares their HP values.  
  - Declares the winner based on the higher HP.  
  - Includes a “Battle Again” button to reload two new random cards instantly.  

- **Design & UI:**
  - Gradient backgrounds with smooth color transitions.  
  - Rounded cards with shadows for depth.  
  - Fully responsive layout for both desktop and mobile browsers.  
  - Custom navigation between pages (Pokémon List → Battle Mode).  

---

## Technical Stack

- **Language:** Dart  
- **Framework:** Flutter  
- **API:** [Pokémon TCG API](https://pokemontcg.io/)  
- **IDE:** Visual Studio Code  
- **Version Control:** Git & GitHub  

---

##  Resources Used

- [Pokémon TCG API Documentation](https://pokemontcg.io/)  
- Flutter Official Documentation: [flutter.dev](https://flutter.dev/docs)  
- Stack Overflow discussions for handling CORS issues and HTTP requests.  
- ChatGPT (for debugging guidance, code structuring, and UI optimization).  

---

##  My Work Contribution

- Implemented **Lab 4 base layout**: fetching and displaying Pokémon list using API.  
- Created **Lab 5 Battle Mode** logic: fetching two random Pokémon cards, HP comparison, and result announcement.  
- Designed and implemented **modern UI** with gradients, icons, and smooth layout.  
- Added **navigation bar and interactivity** between list view and battle view.  
- Debugged CORS and HTTP loading issues and optimized app performance.  

---

##  How to Run the App

### Clone this repository:
```bash
git clone https://github.com/ekjotkaursault/pokemon_api_app2.git
cd pokemon_api_app2

### Install dependencies:
flutter pub get

### Run on web:
flutter run -d chrome

**Acknowledgements**

Special thanks to Professor Stephen Perelgut for providing continuous guidance and feedback throughout the semester.
This project helped me strengthen my knowledge of Flutter widgets, API integration, and UI design principles.
