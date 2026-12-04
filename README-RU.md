# AyuGram iOS

[ [English](README.md) | Русский ]

**Наш родной клиент AyuGram для iPhone.** Это не Swiftgram, не Lead и не перекраска чужого мода.

Официальный AyuGram есть для [Desktop](https://github.com/AyuGram/AyuGramDesktop) и [Android](https://github.com/AyuGram/AyuGram4A). **Публичного iOS нет.** Этот репозиторий — наш форк: Telegram-iOS + слой Ayu (Ghost mode, история удалённых, фильтры), перенесённый с AyuGram4A.

Исходники официального Telegram для iOS: [stillemptyNOW/Telegram-iOS](https://github.com/stillemptyNOW/Telegram-iOS)

Linux: [AyuGram-For-Linux](https://github.com/stillemptyNOW/AyuGram-For-Linux)

## Статус

| Часть | Состояние |
| --- | --- |
| Модель настроек (`AyuConfig`) | **перенесена с Android** |
| Правила Ghost mode | **перенесены** |
| Локальная история удалённых / правок | **перенесена (Swift)** |
| Regex-фильтры | **перенесены** |
| Форк исходников Telegram-iOS | [здесь](https://github.com/stillemptyNOW/Telegram-iOS) |
| Вшивка в живой UI Telegram | дальше — нужен Mac + Xcode |
| Подписанный `.ipa` | **отсюда одним кликом не появляется** |

`.ipa` собирает Xcode на Mac. Нужны дерево Telegram-iOS и **твой** Apple ID. Пустышку в Releases я не выложу.

Сборка: [docs/BUILD-IPA.md](docs/BUILD-IPA.md)

Почему не Swiftgram: [docs/WHY-NOT-SWIFTGRAM.md](docs/WHY-NOT-SWIFTGRAM.md)

## Лицензия

GPL-3.0.
