# VPN Service App Starter

Базовая основа для приложения VPN (iOS SwiftUI) и backend (Node.js/Express). Включает экраны подключения, выбор локации, тарифы, настройки темы и раздел с инструкциями оплаты.

## Структура

```
backend/            # Express API (планы, платежи, подписки)
ios/VPNApp/         # SwiftUI iOS UI
```

## Backend

### Быстрый старт

```bash
cd backend
npm install
npm run start
```

### Переменные окружения

- `PORT` — порт сервера (по умолчанию 4000)
- `STRIPE_SECRET_KEY` — ключ Stripe (опционально)
- `STRIPE_WEBHOOK_SECRET` — секрет для вебхуков Stripe (опционально)

### Эндпоинты

- `GET /health`
- `GET /plans`
- `POST /payments/intent`
- `POST /subscriptions`
- `POST /webhooks/stripe`

## iOS (SwiftUI)

Основные экраны:
- Home — кнопка подключения, статус, тарифы, CTA
- Locations — список локаций
- Settings — тема (светлая/темная/системная), оплата, инструкции

Открывайте `ios/VPNApp` в Xcode и запускайте на симуляторе.

## Следующие шаги

- Подключить NetworkExtension для реального VPN.
- Реализовать StoreKit/Stripe SDK на клиенте.
- Добавить авторизацию и учет пользователя.
