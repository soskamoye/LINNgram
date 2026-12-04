import Foundation

public enum AyuFilter {
    public static func shouldHide(text: String) -> Bool {
        guard AyuConfig.regexFiltersEnabled else { return false }
        let options: NSRegularExpression.Options = AyuConfig.regexFiltersCaseInsensitive ? [.caseInsensitive] : []
        let range = NSRange(text.startIndex..<text.endIndex, in: text)
        for pattern in AyuConfig.regexFilters() {
            guard let regex = try? NSRegularExpression(pattern: pattern, options: options) else { continue }
            if regex.firstMatch(in: text, options: [], range: range) != nil {
                return true
            }
        }
        return false
    }
}
