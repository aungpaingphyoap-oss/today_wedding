# Today Wedding 💍

A premium, minimalist Wedding Service Marketplace web application built with Flutter and designed for Firebase integration.

## Features

### Public Access (No Login Required)
- Browse all wedding services across three categories
- View detailed service information, features, and pricing
- Use the Custom Package Builder as a guest
- Fully responsive design for mobile, tablet, and desktop

### Service Categories
- **Makeup & Hair** — Bridal glam, hair styling, bridesmaid makeup, groom grooming
- **Wedding Costumes** — Bridal gowns, groom suits, reception outfits, couple packages
- **Photo & Video** — Photography, cinematic films, pre-wedding shoots, photo booths

### Custom Package Builder
- Toggle individual services on/off
- Real-time cumulative price calculation
- Visual summary of selected services
- One-click proceed to booking

### Deferred Authentication
- No account required to browse or build packages
- Contact details (Name, Phone) collected only at the final booking step
- Minimal friction for users

### Admin Panel
- Secure login (email: `admin@todaywedding.com`, password: `admin123`)
- Dashboard with overview stats (services, bookings, revenue)
- Service management with inline price editing
- Booking management with status updates (Pending → Confirmed → Completed)

## Tech Stack

- **Framework:** Flutter 3.x (Web)
- **State Management:** Riverpod
- **Routing:** go_router
- **Architecture:** Clean Architecture (Data / Domain / Presentation layers)
- **Typography:** Google Fonts (Cormorant Garamond + Inter)
- **Backend Ready:** Firebase Firestore security rules included

## Project Structure

```
lib/
├── core/
│   ├── constants/       # App-wide constants
│   ├── router/          # GoRouter configuration
│   └── theme/           # Colors, typography, theme data
├── data/
│   ├── datasources/     # Mock data (swap with Firebase)
│   ├── models/          # Data models with serialization
│   └── repositories/    # Data access layer
├── presentation/
│   ├── providers/       # Riverpod state providers
│   ├── screens/         # Feature screens
│   │   ├── admin/       # Admin login & dashboard
│   │   ├── booking/     # Booking form (deferred auth)
│   │   ├── catalog/     # Service catalog & detail
│   │   ├── home/        # Landing page
│   │   └── package_builder/  # Custom package builder
│   └── widgets/         # Shared UI components
├── app.dart             # App widget with MaterialApp.router
└── main.dart            # Entry point
```

## Getting Started

### Prerequisites
- Flutter SDK 3.12+ installed
- Chrome browser for web development

### Run the App

```bash
# Get dependencies
flutter pub get

# Run in Chrome
flutter run -d chrome

# Build for production
flutter build web
```

### Firebase Setup (Optional)

1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add a web app and copy the config
3. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
4. Run `flutterfire configure` in the project root
5. Deploy Firestore rules: `firebase deploy --only firestore:rules`
6. Swap the mock data source with Firestore calls in the repositories

## Firestore Security Rules

The included `firestore.rules` file configures:
- **Public reads** for the service catalog (no authentication required)
- **Restricted writes** for services (admin-only)
- **Public creates** for bookings (anyone can book)
- **Admin-only** read/update/delete for bookings

## Design Philosophy

- **Minimalist & Elegant:** Warm neutral palette with gold accents
- **Premium Typography:** Cormorant Garamond for headings, Inter for body text
- **Responsive:** Adapts seamlessly from mobile to desktop
- **Micro-interactions:** Hover effects, smooth transitions, animated containers

## License

This project is proprietary. All rights reserved.
