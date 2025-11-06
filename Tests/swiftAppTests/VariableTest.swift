import XCTest
@testable import swiftapp

final class VariableTests: XCTestCase {
    func testMultilineStringVariable() {
        let multilineString = """
        This is a test
        of multiline
        string variable.
        """
        let expectedString = "This is a test\nof multiline\nstring variable."
        XCTAssertEqual(multilineString, expectedString)
    }
}