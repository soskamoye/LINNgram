import AccountContext
import Display
import AsyncDisplayKit
import SwiftUI
import TelegramPresentationData
import UIKit

/// Hosts the AyuGram controls inside the native Telegram navigation stack.
public final class AyuSettingsController: ViewController {
    private let context: AccountContext
    private let controller: UIHostingController<AyuSettingsView>

    public init(context: AccountContext) {
        self.context = context
        let presentationData = context.sharedContext.currentPresentationData.with { $0 }
        self.controller = UIHostingController(rootView: AyuSettingsView())
        super.init(navigationBarPresentationData: NavigationBarPresentationData(theme: NavigationBarTheme(rootControllerTheme: presentationData.theme), strings: NavigationBarStrings(presentationStrings: presentationData.strings)))
        self.title = "AyuGram"
    }

    public required init?(coder: NSCoder) {
        fatalError("init(coder:) is unsupported")
    }

    public override func loadDisplayNode() {
        self.displayNode = ASDisplayNode()
        self.displayNodeDidLoad()
        self.addChild(self.controller)
        self.displayNode.view.addSubview(self.controller.view)
        self.controller.view.frame = self.displayNode.bounds
        self.controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.controller.didMove(toParent: self)
    }
}
