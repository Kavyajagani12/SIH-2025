# AquaMonitor - Groundwater Monitoring App

A modern Flutter-based groundwater monitoring application with clean design patterns, responsive layout, and intuitive user interface.

## 🌊 Features

### 🔐 Authentication Flow
- **Sign Up Page** with form validation and permission requests
- **Login Page** with clean, minimal design
- **Permission handling** for location and notifications

### 🏠 Home Dashboard
- **Search functionality** by district or state
- **Water Monitoring Cards** with real-time data
- **Load More** functionality for additional stations
- **Status indicators** (Low/Medium/High) with color coding

### 📊 Water Monitoring Cards
- **Location name** and status badge
- **Water level display** with trend indicators
- **Progress bar** showing water level range (0m → 18m)
- **Recharge rate** information
- **Last updated** timestamp
- **Active/Inactive** status indicator
- **Analytics button** for detailed views

## 🛠 Technology Stack

- **Flutter 3.9.2** with Dart
- **Material Design 3** with custom theming
- **Permission Handler** for location and notification permissions
- **Responsive design** for all screen sizes

## 📱 App Structure

```
lib/
├── main.dart                    # App entry point with theme configuration
├── screens/
│   ├── signup_page.dart        # User registration with permissions
│   ├── login_page.dart         # User authentication
│   └── home_page.dart          # Main dashboard with monitoring cards
└── widgets/
    └── water_monitoring_card.dart # Reusable monitoring card component
```

## 🎨 Design System

### Colors
- **Primary:** Blue (#2196F3)
- **Status Colors:**
  - Low: Green
  - Medium: Orange  
  - High: Red
- **Background:** Light grey (#FAFAFA)
- **Cards:** White with subtle shadows

### Typography
- **Headings:** Bold, 18-24px
- **Body:** Regular, 14-16px
- **Captions:** Muted, 12px

### Components
- **Cards:** Rounded corners (16px), elevation 4
- **Buttons:** Rounded corners (12px), blue accent
- **Inputs:** Rounded borders (12px), blue focus state

## 🚀 Installation & Setup

1. **Prerequisites:**
   - Flutter SDK 3.9.2 or higher
   - Dart SDK
   - Android Studio / VS Code with Flutter extensions

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 📋 User Flow

1. **Sign Up:** User creates account with username, password, and occupation
2. **Permissions:** App requests location and notification permissions
3. **Login:** User authenticates with credentials
4. **Home:** User views monitoring stations and can search/filter
5. **Analytics:** User can view detailed analytics for each station

## 🔧 Key Components

### SignUpPage
- Form validation for all fields
- Password confirmation matching
- Occupation dropdown (Farmer/Researcher)
- Automatic permission requests
- Loading states and error handling

### LoginPage
- Clean, minimal design
- Username and password fields
- Password visibility toggle
- Loading states

### HomePage
- App bar with logo and action buttons
- Search functionality
- List of monitoring cards
- Load more functionality
- Responsive layout

### WaterMonitoringCard
- Status-based color coding
- Progress indicators
- Real-time data display
- Interactive analytics button
- Active/inactive status

## 📊 Sample Data

The app includes sample monitoring stations with:
- **Location names** (Delhi Central, Mumbai Coastal, etc.)
- **Water levels** (6.2m - 15.8m)
- **Recharge rates** (0.95 - 3.20 mm/day)
- **Status indicators** (Low/Medium/High)
- **Last updated** timestamps
- **Active/Inactive** states

## 🎯 Features Implemented

✅ **Sign Up Page** with form validation and permissions  
✅ **Login Page** with clean design  
✅ **Home Page** with search and monitoring cards  
✅ **Water Monitoring Cards** with all required elements  
✅ **Responsive design** for all screen sizes  
✅ **Modern Material Design 3** theming  
✅ **Permission handling** for location and notifications  
✅ **Load more functionality** for additional stations  
✅ **Status indicators** with color coding  
✅ **Progress bars** for water level visualization  

## 🔮 Future Enhancements

- Real-time data integration with APIs
- Push notifications for critical alerts
- Offline data caching
- Advanced filtering and search
- Export functionality
- Multi-language support
- Dark mode theme
- Advanced analytics and predictions

## 📱 Screenshots

The app features:
- Clean signup form with validation
- Minimal login interface
- Comprehensive home dashboard
- Detailed monitoring cards with progress indicators
- Responsive design for all devices

## 🤝 Contributing

This is a production-ready Flutter application demonstrating modern design patterns and clean architecture.

## 📄 License

This project is part of Smart India Hackathon 2025 submission.

---

*Built with ❤️ using Flutter*