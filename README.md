# mody WebView App

تم تجهيز مشروع تطبيق Flutter باسم **mody** لموقعي Android و iOS.

## بيانات التطبيق

- اسم التطبيق: `mody`
- رابط الموقع الذي يفتح تلقائياً: `https://4mody.com/`
- نوع التطبيق: WebView App
- الأيقونة: مضافة من الصورة التي أرسلتها

## ما الموجود داخل التطبيق؟

- يفتح موقع `https://4mody.com/` مباشرة عند تشغيل التطبيق.
- يعمل على Android و iOS.
- يدعم JavaScript داخل الموقع.
- يعرض شريط تحميل بسيط عند فتح الصفحات.
- زر الرجوع في Android يرجع داخل صفحات الموقع قبل إغلاق التطبيق.
- الروابط الخارجية تفتح خارج التطبيق في المتصفح/التطبيق المناسب.

## طريقة التشغيل

> تحتاج تثبيت Flutter SDK على جهازك.

بعد فك الضغط:

```bash
cd mody_app
flutter pub get
flutter run
```

إذا ظهرت رسالة أن ملفات Android أو iOS غير مكتملة، شغّل:

```bash
bash setup_flutter_project.sh
flutter run
```

## بناء Android

```bash
flutter build apk --release
```

أو للنشر على Google Play:

```bash
flutter build appbundle --release
```

سيظهر ملف AAB عادةً في:

```text
build/app/outputs/bundle/release/app-release.aab
```

## بناء iOS

يجب استخدام جهاز Mac عليه Xcode:

```bash
flutter build ios --release
```

ثم افتح المشروع من Xcode لإعداد Bundle ID والتوقيع والنشر على App Store.

## ملاحظة مهمة

لم يتم إنشاء APK أو IPA داخل هذه المحادثة لأن بيئة العمل هنا لا تحتوي على Flutter/Xcode، لكن ملفات المشروع والكود والأيقونة والإعدادات جاهزة للبناء على جهازك أو على خدمة بناء خارجية.
