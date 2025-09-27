# Laza E-commerce

A modern, feature-rich e-commerce mobile application built with Flutter, designed to provide a seamless shopping experience. Laza allows users to browse products, manage their cart, place orders, and track their purchases with Firebase authentication and real-time data synchronization.

## Features

- **User Authentication**: Secure login and signup using Firebase Authentication
- **Product Browsing**: Explore products by categories with a clean, intuitive interface
- **Product Details**: View detailed information, ratings, and images for each product
- **Shopping Cart**: Add, remove, and manage items in your cart
- **Order Management**: Place orders and view completed orders history
- **User Profile**: Manage personal information and settings
- **Responsive Design**: Optimized for both Android and iOS devices
- **Real-time Updates**: Firebase integration for live data synchronization
- **Offline Support**: Basic offline functionality for cart and profile

## Screenshots

*(Add screenshots here once available)*

## Tech Stack

- **Framework**: Flutter
- **State Management**: Flutter Bloc (Cubit)
- **Backend**: Firebase (Authentication, Firestore, Storage)
- **API Client**: Dio with Retrofit for REST API calls
- **Dependency Injection**: GetIt
- **Serialization**: JSON Serializable
- **Icons**: Font Awesome Flutter
- **UI Components**: Material Design with custom widgets

## Prerequisites

Before running this project, make sure you have the following installed:

- Flutter SDK (^3.8.1)
- Dart SDK
- Android Studio or VS Code with Flutter extensions
- Firebase CLI (for Firebase setup)

## Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/your-username/laza_ecommerce.git
   cd laza_ecommerce
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication, Firestore, and Storage
   - Download `google-services.json` for Android and place it in `android/app/`
   - Configure Firebase options in `lib/firebase_options.dart`

4. **Generate code** (for JSON serialization and Retrofit):
   ```bash
   flutter pub run build_runner build
   ```

5. **Run the app**:
   ```bash
   flutter run
   ```

## API Integration

The app integrates with a REST API for product data. The API client is configured in `lib/DB/firebase/api/api_client.dart` using Dio and Retrofit.

- Base URL: Configured in the API client
- Endpoints: Products, Categories

## Project Structure

```
lib/
├── core/                 # Core utilities and constants
├── DB/
│   ├── firebase/         # Firebase repositories and models
│   └── firebase/api/     # API client and services
├── features/
│   └── cubit/            # Bloc cubits for state management
├── screens/              # UI screens
├── widgets/              # Reusable widgets
└── main.dart             # App entry point
```

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Fake Store API for product data (used in development)
- Font Awesome for icons

## Contact

For questions or support, please open an issue on GitHub.
