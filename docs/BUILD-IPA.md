# How an IPA is produced

## What GitHub Actions can ship today

Workflow **Build AyuGram IPA** builds an **unsigned** `AyuGram.ipa` with the real AyuGram settings panel (Ghost, history, filters). Those toggles persist and drive `AyuGhost` / `AyuHistoryStore` / `AyuFilter`.

Install via AltStore or Sideloadly with **your** Apple ID. Apple will not let a random unsigned IPA onto a stock iPhone without that.

## Full Telegram messenger IPA

That is `stillemptyNOW/Telegram-iOS` (official Telegram-iOS + AyuGate hooks). Official compile path:

https://github.com/TelegramMessenger/Telegram-iOS#ipa

You need:

- a Mac + matching Xcode (`versions.json`)
- `api_id` / `api_hash` from https://my.telegram.org
- your Apple Development certificate

GitHub-hosted runners do not have enough disk to Bazel-build Telegram-iOS (~30 GB cache).

After cloning the fork:

```bash
git clone --recursive https://github.com/stillemptyNOW/Telegram-iOS.git
cd Telegram-iOS
# AyuGate.swift and AyuGramSettingsController.swift are already in the tree
python3 build-system/Make/Make.py --cacheDir="$HOME/telegram-bazel-cache" generateProject \
  --configurationPath=build-system/template_minimal_development_configuration.json \
  --xcodeManagedCodesigning
```

Then open the generated project and archive.
