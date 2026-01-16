# facebook

A new Flutter project.

## Getting Started

# Facebook Clone

A complete Facebook clone built with Flutter that replicates the core features and UI of Facebook.

## Features

### ✅ Implemented
- **Splash Screen** - Animated Facebook logo with smooth transitions
- **Login/Registration** - Complete authentication flow with form validation
- **Home Feed** - News feed with posts, stories, and interactions
- **Friends Page** - Friend requests, friend list, and suggestions with tabs
- **Notifications** - Real-time style notifications with different types
- **Watch Tab** - Video content browsing interface
- **Marketplace Tab** - Product browsing with categories

### 🎨 UI Features
- Authentic Facebook blue color scheme (#1877F2)
- Smooth animations and transitions
- Responsive design
- Material Design 3 components
- Custom styled components matching Facebook's design

### 📱 Screens
1. **Splash Screen** - Animated logo with auto-navigation
2. **Login Page** - Email/password login with validation
3. **Registration Page** - Complete signup form with validation
4. **Home Page** - Main feed with bottom navigation
5. **Friends Page** - Tabbed interface for friend management
6. **Notifications Page** - Categorized notifications with actions
7. **Watch Page** - Video content grid
8. **Marketplace Page** - Product listings with categories

## Getting Started

### Prerequisites
- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation
1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure
```
lib/
├── main.dart                 # App entry point
└── screens/
    ├── splash_screen.dart    # Animated splash screen
    ├── login_page.dart       # Login interface
    ├── registration_page.dart # User registration
    ├── home_page.dart        # Main feed + navigation
    ├── friends_page.dart     # Friends management
    └── notifications_page.dart # Notifications center
```

## Dependencies
- `flutter` - Core framework
- `cupertino_icons` - iOS style icons
- `cached_network_image` - Image caching
- `shimmer` - Loading animations

## Features in Detail

### Authentication Flow
- Splash screen with 3-second delay
- Login with email/password validation
- Registration with comprehensive form validation
- Password visibility toggle
- Form validation with error messages

### Home Feed
- Create post interface
- Stories carousel with add story option
- News feed with posts, likes, comments, shares
- Bottom navigation with 5 tabs
- Search and messaging icons

### Friends Management
- Three tabs: Requests, Your Friends, Suggestions
- Friend request handling (accept/decline)
- Online status indicators
- Mutual friends count
- Search functionality

### Notifications
- Multiple notification types (likes, comments, friend requests, etc.)
- Read/unread status
- Interactive friend request responses
- Time stamps and user avatars
- Mark all as read functionality

### Additional Tabs
- **Watch**: Video content with thumbnails and metadata
- **Marketplace**: Product grid with categories and pricing

## Customization
The app uses Facebook's signature blue color (#1877F2) throughout. You can customize colors in the theme configuration in `main.dart`.

## Contributing
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License
This project is for educational purposes only. Facebook and its design are trademarks of Meta Platforms, Inc.
