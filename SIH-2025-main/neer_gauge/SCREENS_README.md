# NeerGauge - Groundwater Monitoring App

## New Screens Added

This document describes the three main screens that have been created for the NeerGauge groundwater monitoring application.

### 1. SignUpPage (`lib/screens/signup_page.dart`)

**Features:**
- Modern card-based layout with rounded corners and shadow
- App logo (water drop icon) and branding
- Form validation for all fields
- Username, Password, and Confirm Password fields
- Occupation dropdown (Farmer/Researcher)
- Automatic permission requests (Location & Notifications)
- Loading states and error handling
- Navigation to LoginPage

**Design Elements:**
- Clean white card with elevation
- Blue accent colors
- Rounded input fields
- Full-width signup button
- "Already have an account?" link

### 2. LoginPage (`lib/screens/login_page.dart`)

**Features:**
- Minimal, clean design with lots of white space
- App logo and branding at the top
- Username and Password fields
- Password visibility toggle
- Loading states during authentication
- Navigation to HomePage
- "Forgot Password?" link

**Design Elements:**
- Centered layout
- Blue accent colors
- Rounded input fields
- Clean typography hierarchy

### 3. HomePage (`lib/screens/home_page.dart`)

**Features:**
- AppBar with logo, app name, and action buttons (Profile, Settings, Alerts)
- Search functionality for filtering stations by district/state
- List of water monitoring cards
- "Load More" functionality to show additional cards
- Empty state handling for search results

**Design Elements:**
- Clean AppBar with blue accent
- Search bar with rounded corners
- Card-based layout for monitoring data

### 4. WaterMonitoringCard (`lib/widgets/water_monitoring_card.dart`)

**Reusable Widget Features:**
- Location name and status badge (color-coded: Green=Low, Orange=Medium, Red=High)
- Large water level display with trend indicators (Up/Down/Flat)
- Linear progress bar showing water level range (0m-18m)
- Recharge rate information
- Last updated timestamp
- Active/Inactive status indicator
- "Click to view analytics" button

**Design Elements:**
- Card with elevation and rounded corners
- Color-coded status indicators
- Trend icons with appropriate colors
- Clean typography hierarchy
- Interactive tap handling

## Design System

**Colors:**
- Primary: Blue (#1976D2)
- Background: Light Grey (#F5F7FA)
- Cards: White (#FFFFFF)
- Status Colors: Green (Low), Orange (Medium), Red (High)

**Typography:**
- Clean, modern font hierarchy
- Bold headings, regular body text
- Muted colors for secondary information

**Components:**
- Rounded corners (12-16px radius)
- Subtle shadows and elevations
- Consistent spacing and padding
- Material Design 3 principles

## Navigation Flow

1. **SignUpPage** → LoginPage (after successful signup)
2. **LoginPage** → HomePage (after successful login)
3. **HomePage** → Analytics (when tapping monitoring cards)

## Sample Data

The HomePage includes sample monitoring station data for:
- Karnataka - Bangalore North
- Tamil Nadu - Chennai Central
- Maharashtra - Mumbai West
- Gujarat - Ahmedabad
- Rajasthan - Jaipur
- Kerala - Kochi

Each station includes realistic water level data, recharge rates, and status information.

## Dependencies Used

- `permission_handler`: For location and notification permissions
- Standard Flutter Material widgets
- Custom theme configuration

## Usage

To run the app:
1. Navigate to the project directory
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the application

The app will start with the SignUpPage as the initial screen.
