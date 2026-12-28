import XCTest
import SwiftTreeSitter
import TreeSitterCSV
import TreeSitterPSV
import TreeSitterTSV

final class TreeSitterCSVTests: XCTestCase {
    func testCanLoadCSVGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_csv())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading CSV grammar")
    }

    func testCanLoadPSVGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_psv())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading PSV grammar")
    }

    func testCanLoadTSVGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_tsv())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading TSV grammar")
    }
}
