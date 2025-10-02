# Flutter Quotes 🐱💬

Flutter приложение для отображения цитат из аниме с милыми котиками.

## Описание

Приложение предоставляет:
- 📱 Главную страницу с цитатами из аниме
- 🐱 Страницу любителя котиков
- 🎨 Современный дизайн с темной темой
- 📋 Возможность копирования цитат
- 🔄 Получение новых цитат с API

## Требования

- Flutter SDK (версия 3.0 или выше)
- Dart SDK
- Android Studio / VS Code
- Для Android: Android SDK
- Для iOS: Xcode (только на macOS)
- Для Windows: Visual Studio с C++ компонентами

## Установка и запуск

### 1. Клонирование проекта
```bash
git clone <ваш-репозиторий>
cd flutter_quotes
```

### 2. Установка зависимостей
```bash
flutter pub get
```

### 3. Проверка окружения
```bash
flutter doctor
```

### 4. Запуск приложения

#### На Android:
```bash
flutter run
```

#### На iOS (только macOS):
```bash
flutter run -d ios
```

#### На Windows:
```bash
flutter run -d windows
```

#### На Web:
```bash
flutter run -d chrome
```

## Сборка для релиза

### Android APK:
```bash
flutter build apk --release
```

### Android App Bundle:
```bash
flutter build appbundle --release
```

### iOS (только macOS):
```bash
flutter build ios --release
```

### Windows:
```bash
flutter build windows --release
```

### Web:
```bash
flutter build web --release
```

## Структура проекта

```
lib/
├── main.dart              # Точка входа приложения
├── models/                # Модели данных
├── pages/                 # Страницы приложения
│   ├── anime_quotes_page.dart
│   ├── cat_lover_page.dart
│   ├── quote_page.dart
│   └── test_cats_page.dart
├── services/              # Сервисы (API, и т.д.)
└── theme/                 # Темы оформления

assets/
└── cat.svg               # SVG иконка котика
```

## Зависимости

- `cupertino_icons`: Иконки в стиле iOS
- `flutter_svg`: Поддержка SVG изображений
- `http`: HTTP клиент для API запросов

## Особенности

- 🎨 Современный Material Design
- 🌙 Темная тема
- 📱 Адаптивный дизайн
- 🐱 Милые котики в дизайне
- 💬 Цитаты из аниме
- 📋 Копирование в буфер обмена

## Разработка

Для разработки рекомендуется:
1. VS Code с расширением Flutter
2. Android Studio с Flutter плагином
3. Включить hot reload для быстрой разработки

## Лицензия

Этот проект создан в образовательных целях.
