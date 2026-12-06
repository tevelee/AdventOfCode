import Algorithms
import Utils

public final class AoC_2021_Day24: Puzzle {
    private let instructions: [[String]]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        instructions = input.lines.map(\.words)
    }

    public func solvePart1() -> Int {
        modelNumber(choosing: \.upperBound)
    }

    public func solvePart2() -> Int {
        modelNumber(choosing: \.lowerBound)
    }

    private func modelNumber(choosing limit: KeyPath<ClosedRange<Int>, Int>) -> Int {
        guard instructions.first == ["inp", "w"] else { return 0 }
        let blocks = instructions.dropFirst().split(omittingEmptySubsequences: false) { $0.first == "inp" }
        guard let constraints = digitConstraints(in: blocks) else { return 0 }
        var digits = Array(repeating: 0, count: blocks.count)
        for pair in constraints {
            guard let allowed = pair.allowedEarlierDigits else { return 0 }
            digits[pair.earlier] = allowed[keyPath: limit]
            digits[pair.later] = digits[pair.earlier] + pair.offset
        }
        guard run(inputDigits: digits)["z"] == 0 else { return 0 }
        return Int(digits.map(String.init).joined()) ?? 0
    }

    /// The MONAD program uses z as a base-26 stack.
    /// https://github.com/dphilipson/advent-of-code-2021/blob/master/src/days/day24.rs
    private func digitConstraints(in blocks: [ArraySlice<[String]>]) -> [DigitConstraint]? {
        var stack: [(index: Int, offset: Int)] = []
        var pairs: [DigitConstraint] = []
        for (index, instructions) in blocks.enumerated() {
            guard let block = DigitBlock(instructions) else { return nil }
            switch block {
            case .push(let offset):
                stack.append((index, offset))
            case .pop(let check):
                guard let earlier = stack.popLast() else { return nil }
                pairs.append(DigitConstraint(earlier: earlier.index, later: index, offset: earlier.offset + check))
            }
        }
        return stack.isEmpty ? pairs : nil
    }

    package func run(inputDigits: [Int]) -> [String: Int] {
        var registers: [String: Int] = [:]
        var inputIndex = 0
        for components in instructions {
            let instruction = components[0]
            let registerName = components[1]
            if instruction == "inp" {
                registers[registerName] = inputDigits[inputIndex]
                inputIndex += 1
            } else {
                let parameter = components[2]
                let registerValue = registers[registerName, default: 0]
                let parameterValue = parameter.first!.isLetter ? registers[parameter, default: 0] : Int(parameter)!
                switch instruction {
                    case "add":
                        registers[registerName] = registerValue + parameterValue
                    case "mul":
                        registers[registerName] = registerValue * parameterValue
                    case "div":
                        registers[registerName] = Int(registerValue / parameterValue)
                    case "mod":
                        registers[registerName] = registerValue % parameterValue
                    case "eql":
                        registers[registerName] = registerValue == parameterValue ? 1 : 0
                    default:
                        fatalError()
                }
            }
        }
        return registers
    }
}

private struct DigitConstraint {
    let earlier, later: Int
    // The later digit equals the earlier digit plus this offset. Both must be in 1...9.
    let offset: Int

    var allowedEarlierDigits: ClosedRange<Int>? {
        let lowest = max(1, 1 - offset)
        let highest = min(9, 9 - offset)
        return lowest <= highest ? lowest...highest : nil
    }
}

private enum DigitBlock {
    case push(offset: Int)
    case pop(check: Int)

    init?(_ instructions: ArraySlice<[String]>) {
        func addend(to register: String, after preceding: [String]) -> Int? {
            for (previous, current) in instructions.adjacentPairs() where previous == preceding {
                if current.starts(with: ["add", register]), let operand = current.last {
                    return Int(operand)
                }
            }
            return nil
        }

        if instructions.contains(["div", "z", "1"]), let offset = addend(to: "y", after: ["add", "y", "w"]) {
            self = .push(offset: offset)
        } else if let check = addend(to: "x", after: ["div", "z", "26"]) {
            self = .pop(check: check)
        } else {
            return nil
        }
    }
}
