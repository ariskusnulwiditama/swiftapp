import XCTest

struct Point {
    var x: Int
    var y: Int
}


final class StructTests: XCTestCase {
    func testPointInitialization() {
        let point = Point(x: 10, y: 20)
        XCTAssertEqual(point.x, 10)
        XCTAssertEqual(point.y, 20)
    }
}