//
//  RegexDeadlineTests.swift
//  KeystoneTests
//

import XCTest
@testable import Keystone

@MainActor
final class RegexDeadlineTests: XCTestCase {
    func testCatastrophicPatternIsCutOffAtTheDeadline() {
        // (a+)+$ against "aaaa…b" backtracks exponentially.
        let subject = (String(repeating: "a", count: 45) + "b") as NSString
        let query = SearchQuery(text: "(a+)+$", matchMethod: .regularExpression)
        let start = Date()
        _ = query.matches(in: subject)
        XCTAssertLessThan(Date().timeIntervalSince(start), SearchQuery.regexTimeBudget + 3)
    }

    func testOrdinaryRegexStillFindsAllMatches() {
        let subject = "foo1 foo22 foo333" as NSString
        let query = SearchQuery(text: "foo\\d+", matchMethod: .regularExpression)
        XCTAssertEqual(query.matches(in: subject).count, 3)
    }

    func testFindReplaceManagerIsCutOffToo() async {
        let manager = FindReplaceManager()
        manager.searchQuery = "(a+)+$"
        manager.options.useRegex = true
        let start = Date()
        manager.search(in: String(repeating: "a", count: 45) + "b")
        let deadline = Date().addingTimeInterval(10)
        while manager.isSearching && Date() < deadline {
            try? await Task.sleep(nanoseconds: 20_000_000)
        }
        XCTAssertFalse(manager.isSearching)
        XCTAssertLessThan(Date().timeIntervalSince(start), SearchQuery.regexTimeBudget + 5)
    }
}
