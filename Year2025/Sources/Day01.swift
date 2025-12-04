import Advent
import Algorithms
import Foundation

public enum Day01: Day {

  public static let title = "Secret Entrance"

  public static func part1(_ input: Input) throws -> Int {
    try input.lines
      .map(Rotation.init)
      .reductions(Dial(modulo: 100, value: 50)) { $0.rotate($1) }
      .count { $0.value == 0 }
  }

  public static func part2(_ input: Input) throws -> Int {
    try input.lines
      .map(Rotation.init)
      .reductions([Dial(modulo: 100, value: 50)]) { dials, rotation in
        try rotation.steps.reductions(dials.last.unwrapped) { $0.rotate($1) }
          .dropFirst()
      }
      .flatMap(\.self)
      .count { $0.value == 0 }
  }
}

private enum Direction: Character, RawRepresentable {
  case left = "L"
  case right = "R"
}

private struct Rotation {
  let direction: Direction
  let amount: Int

  var steps: [Rotation] {
    (1...amount).map { _ in Rotation(direction: direction, amount: 1) }
  }
}

extension Rotation {
  init(string: String) throws {
    var string = string
    self.direction = try Direction(string.removeFirst())
    self.amount = try Int(string)
  }
}

private struct Dial {
  let modulo: Int
  let value: Int

  func rotate(_ rotation: Rotation) -> Dial {
    switch rotation.direction {
    case .left: Dial(modulo: modulo, value: (value - rotation.amount + modulo) % modulo)
    case .right: Dial(modulo: modulo, value: (value + rotation.amount + modulo) % modulo)
    }
  }
}
