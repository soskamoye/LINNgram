# Telegram-iOS hook points

These patches are applied on `stillemptyNOW/Telegram-iOS`.

## Ghost — do not send read receipts

`submodules/TelegramCore/Sources/TelegramEngine/Messages/ApplyMaxReadIndexInteractively.swift`

Before `stateManager.notifyAppliedIncomingReadMessages`:

```swift
if AyuGate.sendReadPackets {
    stateManager.notifyAppliedIncomingReadMessages([index.id])
}
```

Local unread state still updates. Only the RPC to Telegram is skipped.

## Ghost — do not send online

`submodules/TelegramCore/Sources/State/ManagedAccountPresence.swift`

In `updatePresence`:

```swift
if isOnline && !AyuGate.sendOnlinePackets {
    if AyuGate.sendOfflinePacketAfterOnline {
        request = self.network.request(Api.functions.account.updateStatus(offline: .boolTrue))
    } else {
        return
    }
}
```

## Settings button

`submodules/SettingsUI/Sources/AyuGram/AyuGramSettingsController.swift`

Open from Privacy & Security or search. Function:

```swift
public func ayuGramSettingsController(context: AccountContext) -> ViewController
```
