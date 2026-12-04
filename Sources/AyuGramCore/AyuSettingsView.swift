import SwiftUI

/// All AyuGram toggles. Every switch writes UserDefaults and is what Telegram-iOS reads.
public struct AyuSettingsView: View {
    @State private var ghost: Bool = AyuConfig.isGhostModeActive
    @State private var sendRead: Bool = AyuConfig.sendReadPackets
    @State private var sendOnline: Bool = AyuConfig.sendOnlinePackets
    @State private var sendUpload: Bool = AyuConfig.sendUploadProgress
    @State private var forceOffline: Bool = AyuConfig.sendOfflinePacketAfterOnline
    @State private var saveDeleted: Bool = AyuConfig.saveDeletedMessages
    @State private var saveEdits: Bool = AyuConfig.saveMessagesHistory
    @State private var hideAds: Bool = AyuConfig.disableAds
    @State private var localPremium: Bool = AyuConfig.localPremium
    @State private var filtersOn: Bool = AyuConfig.regexFiltersEnabled
    @State private var filtersCI: Bool = AyuConfig.regexFiltersCaseInsensitive
    @State private var deletedMark: String = AyuConfig.deletedMark
    @State private var newFilter: String = ""
    @State private var filters: [String] = AyuConfig.regexFilters()

    public init() {}

    public var body: some View {
        List {
            Section(header: Text("AyuGram"), footer: Text(ghost
                ? "Read receipts and online status are disabled. Upload progress control is saved for future integration."
                : "You appear as a normal Telegram client.")) {
                Toggle("Ghost mode", isOn: ghostBinding)
            }

            Section(header: Text("Ghost details")) {
                Toggle("Send read receipts", isOn: $sendRead)
                Toggle("Send online status", isOn: $sendOnline)
                Toggle("Send upload progress", isOn: $sendUpload)
                Toggle("Go offline after online", isOn: $forceOffline)
            }

            Section(header: Text("Message history")) {
                Toggle("Save deleted messages (not connected yet)", isOn: $saveDeleted)
                Toggle("Save edit history (not connected yet)", isOn: $saveEdits)
                TextField("Deleted mark", text: $deletedMark)
            }

            Section(header: Text("Extra")) {
                Toggle("Hide ads (not connected yet)", isOn: $hideAds)
                Toggle("Local Premium display (local setting)", isOn: $localPremium)
            }

            Section(header: Text("Filters")) {
                Toggle("Regex filters (not connected to chat list yet)", isOn: $filtersOn)
                Toggle("Case insensitive", isOn: $filtersCI)
                HStack {
                    TextField("pattern", text: $newFilter)
                    Button("Add") { addFilter() }
                }
                ForEach(filters, id: \.self) { item in
                    Text(item).font(.system(.body, design: .monospaced))
                }
                .onDelete(perform: deleteFilters)
            }
        }
        .navigationTitle("AyuGram")
        .onAppear(perform: refreshGhost)
        .onChange(of: sendRead) { value in AyuConfig.sendReadPackets = value; refreshGhost() }
        .onChange(of: sendOnline) { value in AyuConfig.sendOnlinePackets = value; refreshGhost() }
        .onChange(of: sendUpload) { value in AyuConfig.sendUploadProgress = value; refreshGhost() }
        .onChange(of: forceOffline) { value in AyuConfig.sendOfflinePacketAfterOnline = value; refreshGhost() }
        .onChange(of: saveDeleted) { value in AyuConfig.saveDeletedMessages = value }
        .onChange(of: saveEdits) { value in AyuConfig.saveMessagesHistory = value }
        .onChange(of: hideAds) { value in AyuConfig.disableAds = value }
        .onChange(of: localPremium) { value in AyuConfig.localPremium = value }
        .onChange(of: filtersOn) { value in AyuConfig.regexFiltersEnabled = value }
        .onChange(of: filtersCI) { value in AyuConfig.regexFiltersCaseInsensitive = value }
        .onChange(of: deletedMark) { value in AyuConfig.deletedMark = value }
    }

    private var ghostBinding: Binding<Bool> {
        Binding(
            get: { ghost },
            set: { value in
                AyuConfig.setGhostMode(value)
                refreshGhost()
            }
        )
    }

    private func addFilter() {
        let trimmed = newFilter.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        filters.insert(trimmed, at: 0)
        AyuConfig.setRegexFilters(filters)
        newFilter = ""
    }

    private func deleteFilters(at offsets: IndexSet) {
        filters.remove(atOffsets: offsets)
        AyuConfig.setRegexFilters(filters)
    }

    private func refreshGhost() {
        ghost = AyuConfig.isGhostModeActive
        sendRead = AyuConfig.sendReadPackets
        sendOnline = AyuConfig.sendOnlinePackets
        sendUpload = AyuConfig.sendUploadProgress
        forceOffline = AyuConfig.sendOfflinePacketAfterOnline
    }
}
