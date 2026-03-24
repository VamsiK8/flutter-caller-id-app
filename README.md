# Caller ID Flutter App

## Overview

This project is a Flutter mobile application that detects **incoming phone calls** and displays **caller information (name and profile image)** using a custom banner UI.

If the incoming number is not saved in the device contacts, the app checks a **locally defined contact list** and shows the corresponding details. Otherwise, it displays "Unknown".

---

# Features

• Detect incoming calls
• Fetch incoming phone number
• Match number with local contact data
• Display caller name and profile image
• Show custom banner instead of default "Unknown"
• Handle unknown numbers gracefully
• Overlay-style notification banner
• Contacts displayed on Home Screen

---

# Project Structure

```id="hxw7mn"
lib/

presentation/
   screens/
      home_screen.dart

main.dart
```

---

# How It Works

1. The app listens for **incoming call events** using the `phone_state` package
2. When a call is received, it extracts the **phone number**
3. The number is matched against a **local contacts map**
4. If found:

   * Displays **name + image**
5. If not found:

   * Displays **"Unknown"**
6. A **custom banner UI** is shown using overlay support

---

# Local Contact Data

Contacts are stored locally for testing purposes:

```id="6qg4fr"
Map<String, Map<String, String>> contacts = {
  "9876543210": {
    "name": "John Doe",
    "image": "https://i.pravatar.cc/150?img=3"
  }
};
```

---

# Packages Used

```id="1e0b7e"
phone_state        → Detect incoming calls
permission_handler → Handle runtime permissions
overlay_support    → Show banner notifications
```

---

# Permissions (Android)

The following permissions are required:

```xml id="6xiduh"
READ_PHONE_STATE
READ_CALL_LOG
SYSTEM_ALERT_WINDOW
```

---

# UI Implementation

* Home screen displays available contacts
* Custom banner is shown on incoming call
* Banner includes:

  * Profile image
  * Caller name
  * Phone number

## Error Handling

• Handles null or empty phone numbers  
• Handles unknown contacts gracefully  
• Uses try-catch for call state listening  
• Prevents app crashes during runtime events    

---

# Limitations

• Cannot replace the default Android incoming call screen
• Works as an overlay/banner only
• Full functionality depends on Android permissions

---

# Running the Project

### 1 Install dependencies

```id="iyx8ax"
flutter pub get
```

### 2 Run the app

```id="y2g75d"
flutter run
```

---

# Build APK

```id="f28o8q"
flutter build apk
```

APK location:

```id="7htj1j"
build/app/outputs/flutter-apk/app-release.apk
```

---

# Test Scenarios

• Known number → Show name + image ✅
• Unknown number → Show "Unknown" ✅
• App running → Banner visible ✅

---

# Deliverables

* Source code (GitHub repository)
* APK file
* Documentation (README)

---

# Author

Flutter Caller ID App
Incoming Call Detection + Custom Banner UI
