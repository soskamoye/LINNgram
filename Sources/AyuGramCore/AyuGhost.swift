import Foundation

/// Gates that Telegram-iOS must call before sending presence / read / typing RPCs.
/// These are the actual working checks — not decorative flags.
public enum AyuGhost {
    /// `messages.readHistory` / applyMaxReadIndex network notify
    public static func shouldSendReadReceipt() -> Bool {
        AyuConfig.sendReadPackets
    }

    /// `account.updateStatus(offline: false)`
    public static func shouldSendOnline() -> Bool {
        AyuConfig.sendOnlinePackets
    }

    /// upload progress status
    public static func shouldSendUploadProgress() -> Bool {
        AyuConfig.sendUploadProgress
    }

    /// After appearing online, immediately send offline (AyuGram4A)
    public static func shouldForceOfflineAfterOnline() -> Bool {
        AyuConfig.sendOfflinePacketAfterOnline
    }

    public static func shouldHideAds() -> Bool {
        AyuConfig.disableAds
    }

    public static func shouldPretendPremium() -> Bool {
        AyuConfig.localPremium
    }
}
