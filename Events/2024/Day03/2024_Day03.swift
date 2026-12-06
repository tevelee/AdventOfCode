import Utils
import RegexBuilder

public final class AoC_2024_Day3: Puzzle {
    private let instructions: String

    private lazy var operand = TryCapture {
        Repeat(1...3) {
            One(.digit)
        }
    } transform: {
        Int($0)
    }

    private lazy var multiplication = Regex {
        "mul("
        operand
        ","
        operand
        ")"
    }

    public init(_ input: Input) throws {
        instructions = try input.wholeInput
    }

    public func solvePart1() -> Int {
        instructions.matches(of: multiplication).sum { match in
            match.1 * match.2
        }
    }

    public func solvePart2() -> Int {
        let recognizedInstruction = Regex {
            ChoiceOf {
                "do()"
                "don't()"
                multiplication
            }
        }

        var enabled = true
        return instructions.matches(of: recognizedInstruction).sum { match in
            switch match.output {
                case ("do()", _, _):
                    enabled = true
                case ("don't()", _, _):
                    enabled = false
                case (_, let lhs?, let rhs?) where enabled:
                    return lhs * rhs
                default:
                    break
            }
            return 0
        }
    }
}
