import XCTest
@testable import AyuGramCore

final class AyuGramCoreTests: XCTestCase {
    override func setUp() {
        super.setUp()
        AyuConfig.defaults.removePersistentDomain(forName: AyuConfig.suiteName)
        AyuConfig.registerDefaults()
    }

    func testGhostModeMatchesAndroid() {
        XCTAssertFalse(AyuConfig.isGhostModeActive)
        AyuConfig.setGhostMode(true)
        XCTAssertTrue(AyuConfig.isGhostModeActive)
        XCTAssertFalse(AyuGhost.shouldSendReadReceipt())
        XCTAssertFalse(AyuGhost.shouldSendOnline())
        XCTAssertFalse(AyuGhost.shouldSendUploadProgress())
        XCTAssertTrue(AyuGhost.shouldForceOfflineAfterOnline())
        AyuConfig.setGhostMode(false)
        XCTAssertTrue(AyuGhost.shouldSendReadReceipt())
        XCTAssertTrue(AyuGhost.shouldSendOnline())
    }

    func testHistoryRespectsToggle() {
        let store = AyuHistoryStore(fileName: "test-ayu-\(UUID().uuidString).json")
        AyuConfig.saveDeletedMessages = false
        XCTAssertFalse(store.recordDeleted(peerId: 1, messageId: 2, date: 3, text: "nope"))
        AyuConfig.saveDeletedMessages = true
        XCTAssertTrue(store.recordDeleted(peerId: 1, messageId: 2, date: 3, text: "gone"))
        XCTAssertEqual(store.history(peerId: 1).first?.text, "gone")
    }

    func testFilterHidesMatchingText() {
        AyuConfig.regexFiltersEnabled = true
        AyuConfig.regexFiltersCaseInsensitive = true
        AyuConfig.setRegexFilters(["spam"])
        XCTAssertTrue(AyuFilter.shouldHide(text: "this is SPAM yes"))
        XCTAssertFalse(AyuFilter.shouldHide(text: "hello"))
        AyuConfig.regexFiltersEnabled = false
        XCTAssertFalse(AyuFilter.shouldHide(text: "this is SPAM yes"))
    }
}
