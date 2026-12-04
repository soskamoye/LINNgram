import Foundation

public struct AyuSavedMessage: Codable, Equatable, Identifiable {
    public var id: String
    public var peerId: Int64
    public var messageId: Int32
    public var date: Int32
    public var text: String
    public var kind: Kind
    public var savedAt: Date

    public enum Kind: String, Codable {
        case deleted
        case edited
    }

    public init(id: String = UUID().uuidString, peerId: Int64, messageId: Int32, date: Int32, text: String, kind: Kind, savedAt: Date = Date()) {
        self.id = id
        self.peerId = peerId
        self.messageId = messageId
        self.date = date
        self.text = text
        self.kind = kind
        self.savedAt = savedAt
    }
}

/// Local history — AyuGram4A saves, it does not only cache.
public final class AyuHistoryStore {
    public static let shared = AyuHistoryStore()
    private let url: URL
    private let lock = NSLock()
    private var items: [AyuSavedMessage]

    public init(fileName: String = "ayu-data.json") {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        url = dir.appendingPathComponent(fileName)
        if let data = try? Data(contentsOf: url),
           let decoded = try? JSONDecoder().decode([AyuSavedMessage].self, from: data) {
            items = decoded
        } else {
            items = []
        }
    }

    public func all() -> [AyuSavedMessage] {
        lock.lock(); defer { lock.unlock() }
        return items
    }

    @discardableResult
    public func recordDeleted(peerId: Int64, messageId: Int32, date: Int32, text: String) -> Bool {
        guard AyuConfig.saveDeletedMessages else { return false }
        return append(AyuSavedMessage(peerId: peerId, messageId: messageId, date: date, text: text, kind: .deleted))
    }

    @discardableResult
    public func recordEdited(peerId: Int64, messageId: Int32, date: Int32, text: String) -> Bool {
        guard AyuConfig.saveMessagesHistory else { return false }
        return append(AyuSavedMessage(peerId: peerId, messageId: messageId, date: date, text: text, kind: .edited))
    }

    public func history(peerId: Int64) -> [AyuSavedMessage] {
        all().filter { $0.peerId == peerId }.sorted { $0.savedAt > $1.savedAt }
    }

    private func append(_ item: AyuSavedMessage) -> Bool {
        lock.lock()
        items.append(item)
        let snapshot = items
        lock.unlock()
        guard let data = try? JSONEncoder().encode(snapshot) else { return false }
        try? data.write(to: url, options: .atomic)
        return true
    }
}
