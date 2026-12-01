import Advent
import Year2026
import XCTest

final class Day01Tests: XCTestCase {

  func testPart1Examples() throws {
    XCTAssertEqual(try Day01.part1([
      "57",
      "57",
      "55",
      "57",
      "76",
      "78",
      "57",
      "45",
      "43",
      "78",
      "43",
      "76",
      "43",
      "78",
      "57",
      "45",
      "57",
      "76",
      "43",
      "43",
      "76",
    ]), 186276)
  }

  func testPart1Puzzle() throws {
    let input = try Bundle.module.input(named: "Day01")
    XCTAssertEqual(try Day01.part1(input), 122120325)
  }

  func testPart2Examples() throws {
    XCTAssertEqual(try Day01.part2([
      "57",
      "57",
      "55",
      "57",
      "76",
      "78",
      "57",
      "45",
      "43",
      "78",
      "43",
      "76",
      "43",
      "78",
      "57",
      "45",
      "57",
      "76",
      "43",
      "43",
      "76",
    ]), 193050)
  }

  func testPart2Puzzle() throws {
    let input = try Bundle.module.input(named: "Day01")
    XCTAssertEqual(try Day01.part2(input), 0134809948)
  }
}
