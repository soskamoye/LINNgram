load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

filegroup(
    name = "SGTelegramUIExtensions",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    visibility = [
        "//visibility:public",
    ],
)

swift_library(
    name = "SGTelegramUIExtensionsLib",
    module_name = "SGTelegramUIExtensions",
    srcs = glob(["Sources/**/*.swift"]),
    deps = [
        "//Sources/AyuGramCore:AyuGramCore",
        "//Swiftgram/SGDebugUI:SGDebugUI",
        "//Swiftgram/SGSettingsUI:SGSettingsUI",
        "//Swiftgram/SGStrings:SGStrings",
        "//submodules/AccountContext:AccountContext",
        "//submodules/TelegramUI/Components/ChatControllerInteraction:ChatControllerInteraction",
        "//submodules/ChatPresentationInterfaceState:ChatPresentationInterfaceState",
        "//submodules/ContactListUI:ContactListUI",
        "//submodules/ContextUI:ContextUI",
        "//submodules/Display:Display",
        "//submodules/OverlayStatusController:OverlayStatusController",
        "//submodules/Postbox:Postbox",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/TelegramCore:TelegramCore",
        "//submodules/TelegramPresentationData:TelegramPresentationData",
        "//submodules/UndoUI:UndoUI",
    ],
    visibility = ["//visibility:public"],
)
