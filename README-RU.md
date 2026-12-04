# LINNgram — Swiftgram + AyuGram

[ [English](README.md) | Русский ]

LINNgram основан на [Swiftgram/Telegram-iOS](https://github.com/Swiftgram/Telegram-iOS) с настройками и базовым слоем AyuGram из [stillemptyNOW/AyuGram-iOS](https://github.com/stillemptyNOW/AyuGram-iOS).

Минимальная версия — **iOS 15.0**; это подходит для iPhone 7 с iOS 15.8.8. iOS 14 текущая upstream-ветка не поддерживает.

Экран AyuGram открывается ссылкой `tg://sg/ayu`. Переключатели уведомлений о прочтении и online подключены к TelegramCore. Управление прогрессом загрузки, история удалённых/изменённых сообщений, скрытие рекламы и regex-фильтры пока являются только настройками и не подключены к живым чатам. Замеров производительности на iPhone 7 не проводилось; клиент Telegram остаётся большим приложением.

Это неофициальный клиент. Вводи данные аккаунта только в сборках, которым доверяешь. Для сборки нужны собственные API-данные с [my.telegram.org](https://my.telegram.org/apps).

Для сборки через GitHub Actions добавь `TELEGRAM_API_ID` и `TELEGRAM_API_HASH` в секреты репозитория, затем запусти **Build LINNgram IPA** во вкладке Actions. Workflow создаёт unsigned artifact и не публикует релиз.

Swiftgram использует Bazel и Xcode; инструкции по сборке: [README.md](README.md). В проекте остаются исходные компоненты и условия их лицензий.
