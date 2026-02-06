import XCTest
import SwiftTreeSitter
import TreeSitterCsf

final class TreeSitterCsfTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_csf())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading CSF Tree Sitter parser grammar")
    }
}
