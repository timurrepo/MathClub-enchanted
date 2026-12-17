# Praxis Legacy 0.1.1, Build 11
Отдельный офлайн-проект на базе материалов Praxis Lab Build 10. Исходный Build 10 не изменён.
Внутри 15 сценариев с подготовленными репликами, 12 уроков, три блока вопросов с проверкой и объяснениями, самопроверка и локальная история с планом действий. Нет серверного чата, облачного AI, входа и голосовой транскрипции.
Открывай Praxis.xcodeproj именно в Xcode 13. Цель проекта iOS 9.0, архитектуры устройства armv7 и arm64, без Swift runtime или внешних зависимостей. Для установки выбери свою команду в Signing & Capabilities. Если идентификатор занят, замени его в настройках приложения.
Проверены структура проекта и данные. На Linux нет Xcode и UIKit: компиляция, подпись и запуск на устройстве не подтверждены. Это исходники, не IPA.
На Mac из каталога проекта: 
`xcodebuild -project Praxis.xcodeproj -scheme Praxis -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO -derivedDataPath ./build build`
Проверь архитектуры собранного приложения: `lipo -archs build/Build/Products/Release-iphoneos/Praxis.app/Praxis`. Ожидаются armv7 и arm64. Для проверки установки отдельно собери с подписью и попробуй на устройстве с iOS 9/10 и на 64-битном iPhone.
