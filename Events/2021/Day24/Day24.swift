import Algorithms
import Utils

public final class AoC_2021_Day24 {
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
        let rules = collectRules()
        let digits = rules.sorted(by: \.key).map { rule -> Int in
            if rule.value.offset > 0 {
                return 9
            } else {
                return 9 + rule.value.offset
            }
        }
        return validate(digits)
    }

    public func solvePart2() -> Int {
        let rules = collectRules()
        let digits = rules.sorted(by: \.key).map { rule -> Int in
            if rule.value.offset > 0 {
                return 1 + rule.value.offset
            } else {
                return 1
            }
        }
        return validate(digits)
    }

    private func validate(_ digits: [Int]) -> Int {
        let outputs = run(inputDigits: digits)
        if outputs["z"] == 0, let result = Int(digits.map(String.init).joined(separator: "")) {
            return result
        }
        return 0
    }

    /// Explanation: https://github.com/dphilipson/advent-of-code-2021/blob/master/src/days/day24.rs
    private func collectRules() -> [Int: (index: Int, offset: Int)] {
        var rules: [Int: (index: Int, offset: Int)] = [:]
        var stack: [(index: Int, offset: Int)] = []
        for (index, block) in instructions.chunks(ofCount: instructions.count / 14).enumerated() {
            let check = Int(block[block.startIndex + 5][2])!
            let offset = Int(block[block.startIndex + 15][2])!
            if check > 0 {
                stack.append((index, offset))
            } else if let last = stack.popLast() {
                let offset = last.offset + check
                rules[index] = (last.index, offset)
                rules[last.index] = (index, -offset)
            }
        }
        return rules
    }

    func run(inputDigits: [Int]) -> [String: Int] {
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
