# UrbanWear Fashion Marketplace

<div align="center">
  
## 🛍️ Modern Fashion Shopping App

![App Screenshot](https://via.placeholder.com/800x400?text=UrbanWear+Fashion+App)

**A Cross-Platform E-commerce Solution for Fashion Retail**

</div>

---

## 📱 App Features

### 🎨 **User Experience**
- **Onboarding Flow** - 3 beautiful introduction screens
- **Dual Theme** - Automatic light/dark mode switching
- **Responsive Design** - Works perfectly on all devices
- **Smooth Animations** - Page transitions and micro-interactions

### 🛒 **Shopping Features**
- **Product Catalog** - Browse fashion items by categories
- **Product Details** - Complete information with size/color selection
- **Shopping Cart** - Add, remove, and manage items
- **Wishlist** - Save favorite products

### 👤 **User Management**
- **Secure Login/Signup** - Email authentication with validation
- **Profile Management** - Upload photos, edit personal info
- **Order Tracking** - View purchase history
- **Settings** - Account preferences and security

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (version 3.0 or higher)
- Dart (version 2.17 or higher)
- IDE (Android Studio or VS Code)
- Emulator or physical device

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/urbanwear.git
   cd urbanwear
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add assets**
   - Place images in `assets/` folder
   - Update `pubspec.yaml` with correct paths

4. **Run the application**
   ```bash
   flutter run
   ```

---

## 📁 Project Structure

```
urbanwear/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── screens/                  # All screen components
│   │   ├── auth/                 # Authentication screens
│   │   ├── home/                 # Main shopping screens
│   │   ├── onboarding/           # Introduction screens
│   │   └── profile/              # User profile screens
│   ├── services/                 # Business logic
│   ├── models/                   # Data models
│   └── widgets/                  # Reusable components
├── assets/                       # Images and fonts
│   ├── images/                   # App images
│   └── fonts/                    # Custom fonts
├── pubspec.yaml                  # Dependencies
└── README.md                     # Documentation
```

---

## 🔧 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI & Design
  google_fonts: ^6.1.0
  curved_navigation_bar: ^1.0.3
  iconsax: ^0.0.8
  
  # Functionality
  shared_preferences: ^2.2.2
  image_picker: ^1.0.4
  intl_phone_field: ^4.3.0
  
  # Future Integration
  firebase_core: ^2.24.0
  firebase_auth: ^4.10.0
  cloud_firestore: ^4.14.0
```

---

## 🎯 Screen Details

### **Onboarding Screens**
- Introduction to app features
- Skip option available
- Progress indicators
- Only shows on first launch

### **Authentication**
- Email validation
- Password strength check
- Phone number input
- Form validation

### **Home Screen**
- Product grid layout
- Search functionality
- Category filtering
- User greeting

### **Product Details**
- High-quality images
- Size selection
- Color options
- Add to cart functionality

### **Shopping Cart**
- Item quantity controls
- Price calculation
- Checkout process
- Empty state handling

### **User Profile**
- Photo upload (camera/gallery)
- Personal information
- Statistics display
- Settings management

---

## 🎨 Design Philosophy

- **Minimalist Aesthetic** - Clean and uncluttered interface
- **Consistent Typography** - Poppins and Montserrat fonts
- **Color Palette** - Green accent with neutral backgrounds
- **Spacing** - Consistent padding and margins
- **Accessibility** - High contrast ratios

---

## 🔒 Security Features

- **Form Validation** - Input sanitization and validation
- **Password Protection** - Secure credential handling
- **Data Persistence** - Local storage with encryption
- **Image Security** - Safe image upload handling

---

## 📊 Performance

- **Fast Loading** - Optimized asset loading
- **Smooth Scrolling** - Efficient list rendering
- **Memory Management** - Proper widget disposal
- **Error Handling** - Graceful error recovery

---

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👨‍💻 Developer

**Muhammad Hassan Ajmal**
- Student ID: S22BSEEN1E02079
- Department: Software Engineering
- University: The Islamia University of Bahawalpur
- Session: 2022-2026
- Supervisor: Mam Alisha Fida

---

## 🏆 Acknowledgments

- Flutter team for the amazing framework
- Google Fonts for typography
- Open-source community for packages
- University faculty for guidance

---

<div align="center">

### 🌟 Star this repo if you find it useful!

**Built with ❤️ using Flutter**

</div>
