import Advent
import Algorithms
import Foundation

public enum Day01: Day {

  public static let title = "Dusty Shed"

  public static func part1(_ input: Input) throws -> Int {
    input.integers
      .group(by: \.self)
      .sorted(by: \.value.count)
      .removeLast(3)
      .map(\.key)
      .reduce(1, *)
  }

  public static func part2(_ input: Input) throws -> Int {
    input.integers
      .group(by: \.self)
      .sorted(by: \.value.count)
      .removeFirst(3)
      .map(\.key)
      .reduce(1, *)
  }
}
