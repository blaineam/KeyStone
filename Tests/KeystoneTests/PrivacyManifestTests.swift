import Foundation
import XCTest

/// Each target says in its privacy manifest which of the system APIs on Apple's list it uses, and why.
/// A change that starts to use another one adds it to the manifest and here.
final class PrivacyManifestTests: XCTestCase {
    private static let reasons: [String: [String: Set<String>]] = [
        "Sources/Keystone/PrivacyInfo.xcprivacy": ["UserDefaults": ["CA92.1"], "FileTimestamp": ["C617.1", "3B52.1"]],
    ]
    /// What leaves the device and is kept by someone else.
    private static let collected: [String: [String]] = [:]

    func testEveryManifestDeclaresTheAPIsItsTargetUses() throws {
        var root = URL(fileURLWithPath: #filePath)
        for _ in 0..<3 { root.deleteLastPathComponent() }
        for (name, reasons) in Self.reasons {
            let data = try Data(contentsOf: root.appendingPathComponent(name))
            let plist = try XCTUnwrap(PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any], name)
            let types = plist["NSPrivacyAccessedAPITypes"] as? [[String: Any]] ?? []
            var declared: [String: Set<String>] = [:]
            for type in types {
                let name = (type["NSPrivacyAccessedAPIType"] as? String ?? "").replacingOccurrences(of: "NSPrivacyAccessedAPICategory", with: "")
                declared[name] = Set(type["NSPrivacyAccessedAPITypeReasons"] as? [String] ?? [])
            }
            let collected = (plist["NSPrivacyCollectedDataTypes"] as? [[String: Any]])?.map {
                ($0["NSPrivacyCollectedDataType"] as? String ?? "").replacingOccurrences(of: "NSPrivacyCollectedDataType", with: "")
            }
            XCTAssertEqual(declared, reasons, name)
            XCTAssertEqual(collected, Self.collected[name] ?? [], name)
            XCTAssertEqual(plist["NSPrivacyTracking"] as? Bool, false, name)
        }
    }
}
