import Foundation

/// Port of AyuGram4A `AyuConfig.java`.
/// Same UserDefaults keys so Telegram-iOS hooks (`AyuGate`) stay in sync.
public final class AyuConfig {
    public static let suiteName = "ayuconfig"
    public static let defaults = UserDefaults(suiteName: suiteName) ?? .standard
    public static let deletedMarkDefault = "🧹"

    public enum Key {
        public static let sendReadPackets = "sendReadPackets"
        public static let sendOnlinePackets = "sendOnlinePackets"
        public static let sendUploadProgress = "sendUploadProgress"
        public static let sendOfflinePacketAfterOnline = "sendOfflinePacketAfterOnline"
        public static let markReadAfterSend = "markReadAfterSend"
        public static let useScheduledMessages = "useScheduledMessages"
        public static let saveDeletedMessages = "saveDeletedMessages"
        public static let saveMessagesHistory = "saveMessagesHistory"
        public static let saveMedia = "saveMedia"
        public static let saveMediaInPrivateChats = "saveMediaInPrivateChats"
        public static let saveMediaInPublicChannels = "saveMediaInPublicChannels"
        public static let saveMediaInPrivateChannels = "saveMediaInPrivateChannels"
        public static let saveMediaInPublicGroups = "saveMediaInPublicGroups"
        public static let saveMediaInPrivateGroups = "saveMediaInPrivateGroups"
        public static let saveForBots = "saveForBots"
        public static let saveFormatting = "saveFormatting"
        public static let saveReactions = "saveReactions"
        public static let disableAds = "disableAds"
        public static let localPremium = "localPremium"
        public static let regexFiltersEnabled = "regexFiltersEnabled"
        public static let regexFiltersInChats = "regexFiltersInChats"
        public static let regexFiltersCaseInsensitive = "regexFiltersCaseInsensitive"
        public static let regexFilters = "regexFilters"
        public static let showGhostToggleInDrawer = "showGhostToggleInDrawer"
        public static let deletedMarkText = "deletedMarkText"
        public static let editedMarkText = "editedMarkText"
    }

    private static let defaultsMap: [String: Any] = [
        Key.sendReadPackets: true,
        Key.sendOnlinePackets: true,
        Key.sendUploadProgress: true,
        Key.sendOfflinePacketAfterOnline: false,
        Key.markReadAfterSend: true,
        Key.useScheduledMessages: false,
        Key.saveDeletedMessages: true,
        Key.saveMessagesHistory: true,
        Key.saveMedia: true,
        Key.saveMediaInPrivateChats: true,
        Key.saveMediaInPublicChannels: false,
        Key.saveMediaInPrivateChannels: true,
        Key.saveMediaInPublicGroups: false,
        Key.saveMediaInPrivateGroups: true,
        Key.saveForBots: true,
        Key.saveFormatting: true,
        Key.saveReactions: true,
        Key.disableAds: true,
        Key.localPremium: false,
        Key.regexFiltersEnabled: false,
        Key.regexFiltersInChats: false,
        Key.regexFiltersCaseInsensitive: true,
        Key.showGhostToggleInDrawer: true,
        Key.deletedMarkText: deletedMarkDefault,
        Key.editedMarkText: "edited",
    ]

    public static func registerDefaults() {
        defaults.register(defaults: defaultsMap)
    }

    public static func bool(_ key: String) -> Bool {
        registerDefaults()
        if defaults.object(forKey: key) == nil {
            return (defaultsMap[key] as? Bool) ?? false
        }
        return defaults.bool(forKey: key)
    }

    public static func set(_ key: String, _ value: Bool) {
        defaults.set(value, forKey: key)
        defaults.synchronize()
        NotificationCenter.default.post(name: .ayuConfigDidChange, object: key)
    }

    public static func string(_ key: String, fallback: String) -> String {
        registerDefaults()
        return defaults.string(forKey: key) ?? fallback
    }

    public static func setString(_ key: String, _ value: String) {
        defaults.set(value, forKey: key)
        defaults.synchronize()
        NotificationCenter.default.post(name: .ayuConfigDidChange, object: key)
    }

    public static var sendReadPackets: Bool {
        get { bool(Key.sendReadPackets) }
        set { set(Key.sendReadPackets, newValue) }
    }
    public static var sendOnlinePackets: Bool {
        get { bool(Key.sendOnlinePackets) }
        set { set(Key.sendOnlinePackets, newValue) }
    }
    public static var sendUploadProgress: Bool {
        get { bool(Key.sendUploadProgress) }
        set { set(Key.sendUploadProgress, newValue) }
    }
    public static var sendOfflinePacketAfterOnline: Bool {
        get { bool(Key.sendOfflinePacketAfterOnline) }
        set { set(Key.sendOfflinePacketAfterOnline, newValue) }
    }
    public static var saveDeletedMessages: Bool {
        get { bool(Key.saveDeletedMessages) }
        set { set(Key.saveDeletedMessages, newValue) }
    }
    public static var saveMessagesHistory: Bool {
        get { bool(Key.saveMessagesHistory) }
        set { set(Key.saveMessagesHistory, newValue) }
    }
    public static var disableAds: Bool {
        get { bool(Key.disableAds) }
        set { set(Key.disableAds, newValue) }
    }
    public static var localPremium: Bool {
        get { bool(Key.localPremium) }
        set { set(Key.localPremium, newValue) }
    }
    public static var regexFiltersEnabled: Bool {
        get { bool(Key.regexFiltersEnabled) }
        set { set(Key.regexFiltersEnabled, newValue) }
    }
    public static var regexFiltersCaseInsensitive: Bool {
        get { bool(Key.regexFiltersCaseInsensitive) }
        set { set(Key.regexFiltersCaseInsensitive, newValue) }
    }

    public static var deletedMark: String {
        get { string(Key.deletedMarkText, fallback: deletedMarkDefault) }
        set { setString(Key.deletedMarkText, newValue) }
    }

    /// Same rule as AyuGram4A.isGhostModeActive()
    public static var isGhostModeActive: Bool {
        !sendReadPackets && !sendOnlinePackets && !sendUploadProgress && sendOfflinePacketAfterOnline
    }

    public static func setGhostMode(_ enabled: Bool) {
        sendReadPackets = !enabled
        sendOnlinePackets = !enabled
        sendUploadProgress = !enabled
        sendOfflinePacketAfterOnline = enabled
    }

    public static func toggleGhostMode() {
        setGhostMode(!isGhostModeActive)
    }

    public static func regexFilters() -> [String] {
        registerDefaults()
        guard let data = defaults.data(forKey: Key.regexFilters),
              let list = try? JSONDecoder().decode([String].self, from: data) else {
            return []
        }
        return list
    }

    public static func setRegexFilters(_ list: [String]) {
        let data = (try? JSONEncoder().encode(list)) ?? Data("[]".utf8)
        defaults.set(data, forKey: Key.regexFilters)
        defaults.synchronize()
        NotificationCenter.default.post(name: .ayuConfigDidChange, object: Key.regexFilters)
    }
}

extension Notification.Name {
    public static let ayuConfigDidChange = Notification.Name("ayuConfigDidChange")
}
