# AyuGram iOS

[ English | [Русский](README-RU.md) ]

**Our native AyuGram client for iPhone.** Not Swiftgram. Not Lead. Not a re-skin.

Official AyuGram exists for [Desktop](https://github.com/AyuGram/AyuGramDesktop) and [Android](https://github.com/AyuGram/AyuGram4A). There is **no official iOS build**. This repository is our own fork: Telegram-iOS + the Ayu layer (Ghost mode, deleted-message history, filters) ported from AyuGram4A.

Source tree of official Telegram for iOS (forked on this account): [stillemptyNOW/Telegram-iOS](https://github.com/stillemptyNOW/Telegram-iOS)

Linux desktop packages: [AyuGram-For-Linux](https://github.com/stillemptyNOW/AyuGram-For-Linux)

## Status

| Piece | State |
| --- | --- |
| Ayu settings model (`AyuConfig`) | **ported from Android** |
| Ghost mode rules | **ported** |
| Local deleted / edited history store | **ported (Swift)** |
| Regex filters | **ported** |
| Telegram-iOS source fork | [stillemptyNOW/Telegram-iOS](https://github.com/stillemptyNOW/Telegram-iOS) |
| Wired into the live Telegram UI | next — needs a Mac + Xcode |
| Signed `.ipa` you can tap-install | **not possible from this repo alone** |

A real `.ipa` is an Xcode product. It needs a Mac, the official Telegram-iOS Bazel/Xcode tree, and **your** Apple ID (or a paid Developer account). I will not upload a dummy `.ipa` and call it AyuGram.

How to build when you have a Mac: [docs/BUILD-IPA.md](docs/BUILD-IPA.md)

Why not just rename Swiftgram: [docs/WHY-NOT-SWIFTGRAM.md](docs/WHY-NOT-SWIFTGRAM.md)

## What we are cloning from Android

Ghost mode is on when **all** of these match AyuGram4A:

- do not send read receipts
- do not send online status
- do not send upload progress
- send an offline packet after you were shown as online

Plus:

- save deleted messages (not just a cache — same idea as AyuGram4A)
- save edit history
- per-chat media save rules
- regex filters
- local premium flag
- hide ads
- custom deleted / edited marks (`🧹` by default)

See `Sources/AyuGramCore/`.

## Layout

```
Sources/AyuGramCore/     Swift package — the Ayu brain
Tests/                   unit tests for ghost / history / filters
docs/                    IPA build, Telegram-iOS hook points
```

## Credits

- [AyuGram4A](https://github.com/AyuGram/AyuGram4A) — settings and feature semantics
- [AyuGram Desktop](https://github.com/AyuGram/AyuGramDesktop)
- [Telegram-iOS](https://github.com/TelegramMessenger/Telegram-iOS)

This project is **not affiliated** with Radolyn Labs or Telegram FZ-LLC. Mentioning AyuGram in the README is required by their fork note.

## License

GPL-3.0, same family as Telegram-iOS / AyuGram.
