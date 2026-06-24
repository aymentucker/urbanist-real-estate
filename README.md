# Urbanist Estate Flutter UI

A premium real estate finder Flutter UI built with a clean design system, reusable widgets, smooth page transitions, provider-based state management, saved favorites, advanced filter bottom sheets, list/map experiences, and a floating bottom navigation.

This project is designed as a polished portfolio-ready Flutter application that demonstrates strong UI implementation, state management, navigation structure, and scalable project organization.

---

## Preview

> Add your app screenshots here after uploading them to the repository.

```md
![App Preview](screenshots/preview.png)
```

---

## Overview

**Urbanist Estate Flutter UI** is a modern real estate marketplace interface inspired by premium property search applications.
The app focuses on delivering a high-quality mobile experience with elegant cards, soft shadows, rounded layouts, smooth slider-based navigation, and interactive filter flows.

The current version uses mock property data and a custom-painted mock map view, making it lightweight and easy to run without requiring external map SDK configuration.

---

## Key Features

- Premium real estate mobile UI
- Smooth slider navigation between bottom tabs
- Swipe gesture support between main sections
- Floating custom bottom navigation bar
- Discover / latest property updates screen
- Search results list view
- Mock map search view with price markers
- Saved homes screen
- Property details screen
- Settings placeholder screen
- Advanced filter bottom sheets
- Sort filter
- Rooms filter
- Price range filter
- Property type filter
- Saved homes filter
- Favorite homes using local persistence
- Reusable property cards
- Clean design system
- Provider-based state management
- GoRouter navigation setup
- Google Fonts integration
- Font Awesome icons
- SVG asset support
- Ready to connect with a real API later

---

## Screens Included

- Discover / Latest Updates
- Search Results
- Map Search View
- Saved Homes
- Property Details
- Settings
- Sort Bottom Sheet
- Rooms Filter Bottom Sheet
- Price Range Bottom Sheet
- Property Type Bottom Sheet
- Saved Homes Filter Bottom Sheet

---

## Tech Stack

The project uses the following Flutter packages:

| Package                | Purpose                                   |
| ---------------------- | ----------------------------------------- |
| `provider`             | State management                          |
| `shared_preferences`   | Local storage for favorites and app state |
| `font_awesome_flutter` | Icons                                     |
| `go_router`            | App routing and navigation                |
| `google_fonts`         | Custom typography                         |
| `flutter_svg`          | SVG asset rendering                       |

---

## Design System

The app is built around a consistent visual system:

- Modern rounded cards
- Soft shadows
- White and light neutral surfaces
- Dark primary actions
- Premium accent gradients
- Floating navigation
- Smooth bottom sheets
- Large property imagery
- Clean real estate data presentation

Typography is based on **Urbanist**, giving the app a modern and premium visual feel.

---

## Project Structure

```text
lib/
  app/
    app.dart
    router.dart

  core/
    constants/
      app_colors.dart
      app_assets.dart
      app_spacing.dart
    theme/
      app_theme.dart
      app_text_styles.dart
    utils/
      formatters.dart

  models/
    property_model.dart
    filter_model.dart
    recent_search_model.dart

  providers/
    property_provider.dart
    favorite_provider.dart
    navigation_provider.dart

  features/
    discover/
      screens/
      widgets/

    search/
      screens/
      widgets/

    map/
      screens/
      widgets/

    saved/
      screens/
      widgets/

    filters/
      widgets/

    property/
      screens/

    settings/
      screens/

    shared/
      widgets/

assets/
  svg/
```

---

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/your-username/urbanist-estate-flutter-ui.git
cd urbanist-estate-flutter-ui
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

---

## Running Inside a Fresh Flutter Workspace

When copying this project into an empty Flutter workspace without platform folders, run:

```bash
flutter create .
flutter pub get
flutter run
```

---

## Main App Flow

The application uses a slider-based main layout for the bottom navigation sections.

Users can move between main screens in two ways:

1. Tap the floating bottom navigation item.
2. Swipe left or right between sections.

This creates a smoother and more native mobile experience compared to traditional page switching.

Main tabs include:

- Discover
- Search
- Map
- Saved
- Settings

The property details screen is opened separately through routing, keeping the main tab flow clean and focused.

---

## State Management

The app uses `provider` to manage:

- Property listing data
- Active filters
- Selected sort option
- Favorite properties
- Saved homes filters
- Current navigation tab

This makes the app simple, scalable, and easy to connect to a backend API in the future.

---

## Local Storage

`shared_preferences` is used to persist selected favorite properties locally.

This allows saved homes to remain available after closing and reopening the app.

---

## Map View

The current map screen is implemented as a custom mock map UI with price markers.

This keeps the project lightweight and easy to run without requiring API keys or native map SDK setup.

For production, the mock map can be replaced with:

- `google_maps_flutter`
- `flutter_map`
- Mapbox

The existing markers, filters, and property preview structure can be reused with a real map provider.

---

## Future Improvements

Planned improvements that can be added later:

- Real backend API integration
- Authentication flow
- Agent contact form
- Property inquiry system
- Real map SDK integration
- Search autocomplete
- Location-based search
- Image gallery on property details
- Property comparison
- Dark mode
- Multi-language support
- Unit and widget tests

---

## Why This Project

This project was created to showcase:

- Flutter UI implementation quality
- Clean widget composition
- Reusable component design
- Smooth mobile interactions
- Provider state management
- Scalable folder structure
- Professional app presentation
- GitHub portfolio readiness

It can be used as a strong portfolio project for Flutter, mobile UI development, and real estate marketplace app concepts.

---

## Screenshots

Create a `screenshots/` folder and add your app screenshots.

Example:

```text
screenshots/
  discover.png
  search.png
  map.png
  saved.png
  details.png
  filters.png
```

Then update this section:

```md
| Discover                              | Search                            | Map                         |
| ------------------------------------- | --------------------------------- | --------------------------- |
| ![Discover](screenshots/discover.png) | ![Search](screenshots/search.png) | ![Map](screenshots/map.png) |

| Saved Homes                     | Property Details                    | Filters                             |
| ------------------------------- | ----------------------------------- | ----------------------------------- |
| ![Saved](screenshots/saved.png) | ![Details](screenshots/details.png) | ![Filters](screenshots/filters.png) |
```

---

## Author

**AYMEN ALI**
Flutter Developer / Mobile App Developer

- GitHub: [@aymentucker](https://github.com/aymentucker)
- Youtube: [Your LinkedIn](https://youtube.com/@aymentucker)
- Portfolio: [Your Portfolio](https://designercastle.com)

---

## License

This project is available for educational and portfolio purposes.

You can customize the license based on your preferred usage terms.
