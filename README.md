# Location Tracker (Flutter | GetX )

A Flutter-based location tracking module built using GetX (MVVM architecture).  
Fetches, displays, and tracks the user's location in real-time using Google Maps and Geocoding API.  
Includes location history, map view, and dark/light theme toggle.

Submitted to:- Pick My Task

## 🚀 Features

### Core Features
- Handles location permissions (coarse & fine)
- Fetch current latitude & longitude
- Display city, state, pincode, and full formatted address
- Real-time location tracking with instant UI updates
- Stores location history in app state (with timestamps)

### Technical Features
- MVVM architecture using GetX
- Google Geocoding API integration
- Google Maps integration with markers & polylines
- Clean, structured, responsive UI

### Bonus Features
- Map view showing current location and history markers
- Draws polyline for visited locations
- Dark/Light theme toggle
- Smooth reactive animations using GetX

---

## 📂 Folder Structure
```
lib/
│
├── main.dart
├── core/
│ ├── constants/
│ └── utils/
├── data/
│ ├── models/
│ └── services/
├── modules/
│ ├── home/
│ ├── history/
│ └── map_view/
├── routes/
└── widgets/

**Structure follows MVVM pattern:**
- **View → Screens**
- **Controller (ViewModel) → Business logic**
- **Model → Data structures**
- **Service → API, permissions, geolocation**

---

## 📦 Dependencies

| Dependency             | Purpose                                 |
|------------------------|-----------------------------------------|
| get                    | State management, routing (MVVM)        |
| geolocator             | Fetch current location, live tracking   |
| permission_handler     | Manage location permissions             |
| google_maps_flutter    | Map view, markers, polylines            |
| http                   | Geocoding API calls                     |
| intl                   | Date/time formatting                    |

**pubspec.yaml snippet:**
```yaml
dependencies:
  flutter:
    sdk: flutter

  get: ^4.6.5
  geolocator: ^9.0.2
  permission_handler: ^10.2.0
  google_maps_flutter: ^2.3.0
  http: ^0.13.5
  intl: ^0.18.0
```

---

## 🔑 Setup Instructions

### 1. Add Google Maps API Key
Edit `lib/core/constants/api_keys.dart`:
```dart
const String GOOGLE_MAPS_API_KEY = "YOUR_API_KEY_HERE";
```

Enable the following APIs in Google Cloud Console:
- Maps SDK for Android
- Maps SDK for iOS
- Geocoding API

### 2. Android Setup

Add permissions in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.INTERNET"/>
```

Add Google Maps API key inside the `<application>` tag:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY_HERE"/>
```

Update `android/app/build.gradle`:
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

### 3. iOS Setup

Inside `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location to track your movement.</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>We need your location while using the app.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>This app needs your location to track your movement.</string>
```

Add Google Maps API key in `ios/Runner/AppDelegate.swift`:
```swift
import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

Update `ios/Podfile`:
```ruby
platform :ios, '12.0'
```

### 4. Install Packages
```bash
flutter pub get
```

### 5. Run the App
```bash
flutter run
```

---

## 🧠 Project Workflow

1. **PermissionService**: Handles coarse/fine location permissions
2. **LocationService**: Fetches current coordinates, provides real-time location stream
3. **GeocodingService**: Converts coordinates to city/state/pincode via Google Geocoding API
4. **HomeController (ViewModel)**: Coordinates services, maintains current location, address, history, and starts/stops tracking
5. **History Module**: Displays full location history (in-memory)
6. **Map Module**: Renders markers & polylines for tracking path

All UI updates are reactive thanks to GetX, providing smooth and instant updates.
