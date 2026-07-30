# 🥗 Food Decider — Team 4 (Fall 2025)

A Flutter **Web** app that helps indecisive humans quickly decide **what to eat**. Users sign up, add foods to a personal list stored in **Cloud Firestore**, and tap **Randomize** to get a suggestion. The app uses **Firebase Authentication**, **Firestore**, **Firebase Hosting**, and **IntelliToggle** feature flags to safely roll out UI capabilities.

> **Live Demo:** https://group4-fall-2025.web.app
> **Firebase Project ID:** `group4-fall-2025`

---

## 📖 Overview
**Food Decider** tackles the everyday question: _"What should I eat today?"_  
Users save a list of foods and the app randomly selects one to help them decide. The experience is tuned for the web and secured by Firebase.

**Target User:** Students and busy folks who want a quick, playful way to choose a meal.

**MVP:**
- Email/password auth  
- Add/delete foods (per user) in Firestore  
- Randomize button shows a suggestion  
- Feature flags (via IntelliToggle) to enable/disable UI safely  

---

## ✅ Features
| Area | Description |
|---|---|
| Authentication | Email/password sign up & login with **Firebase Auth** |
| Data | Per-user food list stored in **Cloud Firestore** |
| Randomizer | **Randomize** button suggests one food from the user list |
| Delete | Remove items from the list with a trash action |
| Feature Flags | **IntelliToggle** controls UI features without redeploys |
| Responsive UI | Works on desktop & mobile browsers |
| Hosting | Deployed to **Firebase Hosting** with a public URL |

---

## 🧠 Tech Stack
- **Frontend:** Flutter (Web)
- **Platform:** Dart
- **Cloud:** Firebase (Auth, Firestore, Hosting)
- **Feature Management:** IntelliToggle

---

## 🖼️ Screens
- **Login:** Email + Password with links for account creation and reset.  
- **Food Decider:** Gradient background, **Add Food** & **Randomize** actions; list of foods with delete icons; a result card displays “You should eat: _X_”.

---

## 🖼️ Screenshots

### 🔐 Register Page
![Register Screen](assets/images/register.png)

### 🔐 Login Page
![Login Screen](assets/images/signin.png)

### 🍽️ Home Page
![Home Screen](assets/images/homepage.png)

### 🎲 Randomizer in Action
![Randomizer Working](assets/images/working.png)



---

## 🧱 Architecture
- `lib/main.dart` — App bootstrap, Firebase initialization  
- `lib/services/` — Firebase services (Auth, Firestore)  
- `lib/screens/` — UI screens: Login/Register/Food Decider  
- `lib/widgets/` — Reusable widgets  
- `lib/feature_flags.dart` — IntelliToggle flag accessors  
- `web/` — Flutter web entry files  

---

## 🛠 Local Setup
### Prerequisites
- Flutter SDK installed (`flutter --version`)  
- Firebase CLI (`firebase --version`)  
- Dart 3.x  

### Install dependencies
```bash
flutter pub get

## 🖼️ Screens
- **Login:** Email + Password with links for account creation and reset.
- **Food Decider:** Gradient background, **Add Food** & **Randomize** actions; list of foods with delete icons; a result card displays “You should eat: _X_”.

> _Screenshots are available in the project images folder or assignment submission portal._

---

## 🧱 Architecture
- `lib/main.dart` — App bootstrap, Firebase initialization.  
- `lib/services/` — Firebase services (Auth, Firestore).  
- `lib/screens/` — UI screens: Login/Register/Food Decider.  
- `lib/widgets/` — Reusable widgets (e.g., inputs, layouts).  
- `lib/feature_flags.dart` — Accessors for IntelliToggle flags.  
- `web/` — Flutter web entry files.

**State & Data Flow**  
UI widgets listen to Firestore streams (user-scoped collection) and respond to feature flags to show/hide actions (e.g., Randomize, Delete).

---

