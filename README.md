# 🐼 Foodpanda Clone

A professional food delivery application clone built with Flutter, inspired by Foodpanda's design and user experience. This project demonstrates modern mobile app development practices with a clean architecture, state management, and a polished UI.

---

## 📋 Project Overview

This application replicates core functionalities of a food delivery platform, including restaurant discovery, menu browsing, cart management, and user profile handling. Built with Flutter for cross-platform compatibility, it offers a native-like experience on Android, iOS, and Web.

**Development Approach:** This project was developed with the assistance of AI-powered tools (Cursor AI / Codex) for architecture design, boilerplate generation, UI implementation, and iterative refinement—enabling rapid prototyping while maintaining code quality and best practices.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| **Home Screen** | Bento-style layout with Food Delivery, Pick-up, and Shops tiles; category filters; restaurant listings |
| **Restaurant Menu** | Full menu display with images, pricing, bestseller badges, and ratings |
| **Add to Cart** | In-line quantity controls, add/remove items, real-time cart updates |
| **Search** | Search restaurants and dishes with live filtering |
| **Cart & Checkout** | Subtotal, delivery fee, Delivery/Pick-up toggle, address selection |
| **Profile** | User profile, addresses, orders, payment methods, offers, settings |

---

## 🛠 Tech Stack

- **Framework:** Flutter 3.x
- **Language:** Dart 3.x
- **State Management:** Provider
- **Networking & Images:** `cached_network_image`
- **Fonts:** Google Fonts (Nunito)
- **Architecture:** Clean separation of models, providers, screens, and widgets

---

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point, theme & providers
├── core/
│   └── theme.dart            # App theme, colors, typography
├── models/
│   └── restaurant.dart       # Restaurant, FoodItem, CartItem models
├── providers/
│   ├── restaurant_provider.dart
│   └── cart_provider.dart
├── screens/
│   ├── main_screen.dart      # Bottom navigation shell
│   ├── home_screen.dart
│   ├── restaurant_screen.dart
│   ├── search_screen.dart
│   ├── cart_screen.dart
│   └── profile_screen.dart
└── widgets/
    └── restaurant_card.dart
```

---

## 🎨 Design

- **Theme:** Foodpanda-inspired color palette (Pink `#D70F64`, Orange `#FC8019`)
- **UI:** Material Design 3, clean layout, subtle shadows, rounded corners
- **Images:** High-quality food and restaurant images from Unsplash
- **Typography:** Nunito font family

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.2.0 or higher
- Dart 3.x
- Internet connection (for loading images)

### Installation

1. Clone or navigate to the project directory:
   ```bash
   cd d:\Foodpanda
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   # Default (first available device)
   flutter run

   # Chrome
   flutter run -d chrome

   # Android Emulator
   flutter run -d android

   # Windows
   flutter run -d windows
   ```

### Create Flutter Platform Files (if needed)

If `android/` or `ios/` folders are missing:

```bash
flutter create . --project-name foodpanda_clone
```

---

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web (Chrome)
- ✅ Windows

---

## 🤖 AI-Assisted Development

This project utilized AI tools (including Cursor and similar assistants) for:

- **Project scaffolding** — Flutter structure, `pubspec.yaml`, theme setup
- **UI/UX implementation** — Screens, widgets, layouts, responsive design
- **State management** — Provider setup, cart and restaurant logic
- **Bug fixes & refinements** — Linting, type safety, performance tweaks
- **Documentation** — README, inline comments

Human oversight was maintained throughout for architectural decisions, UX polish, and quality assurance.

---

## 📄 License

This project is for educational and portfolio purposes. Foodpanda is a trademark of its respective owner. No affiliation intended.

---

## 👤 Author

**Hammad Saleem**

---

*Built with Flutter & ❤️*

