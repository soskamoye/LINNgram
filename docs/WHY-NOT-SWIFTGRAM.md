# Why this is not Swiftgram + Lead

Swiftgram is a polished Telegram-iOS fork. Lead is a tweak that patches someone else's binary.

AyuGram on Android/Desktop is its own settings model (`AyuConfig`) and its own saved history (not a cache). This repo ports **that** model.

- Same UserDefaults keys as AyuGram4A
- Ghost = four flags, same as Android
- Deleted messages are **saved**, not only kept in RAM
- We do not rebrand Swiftgram UI

The messenger engine is still Telegram-iOS, because that is the only legal open-source iOS Telegram client. The Ayu layer on top is ours.
