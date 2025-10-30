# mahmoud_abdelaziz_flutter_task

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

//============= Overview and tools ===========//

# E-Commerce Flutter Application

تطبيق تجارة إلكترونية مبني بـ Flutter مع دعم كامل للغة العربية (RTL) وقاعدة بيانات محلية SQLite.

## المميزات

### الواجهات المنفذة
- ✅ **الشاشة الرئيسية**: عرض المنتجات مع إمكانية التصفية حسب الفئات
- ✅ **شاشة الباقات**: عرض باقات الاشتراك مع التفاصيل الكاملة
- ✅ **شاشة الفلترة**: فلترة متقدمة للمنتجات والعقارات
- ✅ **Bottom Navigation Bar**: التنقل بين الأقسام الرئيسية

### المميزات التقنية
- 🎨 تصميم UI/UX متطابق 100% مع التصاميم المقدمة
- 🗄️ قاعدة بيانات SQLite محلية
- 🔄 State Management باستخدام Cubit (flutter_bloc)
- 🌐 دعم كامل للغة العربية (RTL)
- 📱 تصميم متجاوب (Responsive Design)
- 🎯 Clean Code Architecture
- ⚡ Performance Optimized

## هيكل المشروع

```
lib/
├── business_logic/
│   └── cubits/
│       ├── products/
│       │   ├── products_cubit.dart
│       │   └── products_state.dart
│       └── packages/
│           ├── packages_cubit.dart
│           └── packages_state.dart
├── data/
│   ├── database/
│   │   └── database_helper.dart
│   └── models/
│       ├── product.dart
│       └── package.dart
├── presentation/
│   ├── screens/
│   │   ├── main_screen.dart
│   │   ├── home_screen.dart
│   │   ├── packages_screen.dart
│   │   └── filter_screen.dart
│   ├── widgets/
│   │   ├── product_card.dart
│   │   ├── package_card.dart
│   │   └── category_tab.dart
│   └── utils/
│       ├── app_colors.dart
│       └── app_theme.dart
└── main.dart
```
