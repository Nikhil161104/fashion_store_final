# Fashion Store App

A modern Flutter e-commerce app for fashion products with a beautiful UI design.

## Features

- **Splash Screen**: Animated splash screen with orange gradient background
- **Onboarding**: Three-screen onboarding flow with image carousel
- **Home Screen**: Product categories, featured products, and new arrivals
- **Bottom Navigation**: Easy navigation between Home, Search, Cart, and Profile
- **Modern UI**: Professional design with orange color scheme and smooth animations

## Screenshots

The app includes:
1. Splash screen with shopping bag icon and "FASHION STORE" branding
2. Onboarding screens with product images and navigation dots
3. Home screen with categories, search bar, and product grid
4. Bottom navigation for easy access to all sections

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Dependencies

- `get`: State management and navigation
- `get_storage`: Local storage
- `google_fonts`: Custom typography

## Project Structure

```
lib/
├── controllers/
│   └── theme_controller.dart
├── utils/
│   ├── app_themes.dart
│   └── app_textstyles.dart
├── view/
│   ├── splash_screen.dart
│   └── home_screen.dart
└── main.dart
```

## Design

The app follows Material Design principles with a custom orange color scheme:
- Primary Orange: #FF6B35
- Dark Orange: #E55A2B
- Dark Gray: #2C3E50
- Light Gray: #7F8C8D
