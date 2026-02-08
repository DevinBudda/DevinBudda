# iOS VPNApp — быстрый запуск в Xcode

Этот репозиторий содержит исходники SwiftUI (папка `ios/VPNApp`), но не включает готовый `.xcodeproj`. Ниже — быстрый способ создать проект в Xcode и подключить файлы.

## Шаги

1. Откройте Xcode → **File → New → Project…**
2. Выберите шаблон **iOS → App**
3. Заполните параметры:
   - Product Name: `VPNApp`
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Minimum iOS: `16.0` (или выше)
4. Создайте проект в папке `ios/` этого репозитория.
5. В навигаторе проекта удалите автоматически созданные файлы `ContentView.swift` и `VPNAppApp.swift` (если есть).
6. Перетащите папку `ios/VPNApp` в Xcode (с галочкой **Copy items if needed**).
7. В **Signing & Capabilities**:
   - выберите ваш Team
   - задайте уникальный Bundle Identifier

## Что должно появиться в проекте

- `VPNApp.swift`
- `Models/Plan.swift`
- `ViewModels/SettingsViewModel.swift`
- `ViewModels/VPNViewModel.swift`
- `Views/ContentView.swift`
- `Views/HomeView.swift`
- `Views/LocationListView.swift`
- `Views/SettingsView.swift`
- `Views/PaymentInstructionView.swift`
- `Views/ConnectButtonView.swift`
- `Views/PlanCardView.swift`

## Запуск

Выберите симулятор (например, iPhone 15) и нажмите **Run (▶)**.
