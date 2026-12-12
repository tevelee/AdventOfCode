import Algorithms
import Utils

public final class AoC_2021_Day24: Puzzle {
    private let instructions: [Instruction]?

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        instructions = try? input.lines.map(Instruction.init)
    }

    public func solvePart1() -> Int {
        modelNumber(choosing: \.upperBound)
    }

    public func solvePart2() -> Int {
        modelNumber(choosing: \.lowerBound)
    }

    private func modelNumber(choosing limit: KeyPath<ClosedRange<Int>, Int>) -> Int {
        guard let instructions, instructions.first == .input(.w) else { return 0 }
        let blocks = instructions.dropFirst().split(omittingEmptySubsequences: false, whereSeparator: \.readsInput)
        guard let constraints = digitConstraints(in: blocks) else { return 0 }
        var digits = Array(repeating: 0, count: blocks.count)
        for pair in constraints {
            guard let allowed = pair.allowedEarlierDigits else { return 0 }
            digits[pair.earlier] = allowed[keyPath: limit]
            digits[pair.later] = digits[pair.earlier] + pair.offset
        }
        guard execute(instructions, inputDigits: digits)[.z] == 0 else { return 0 }
        return Int(digits.map(String.init).joined()) ?? 0
    }

    /// The MONAD program uses z as a base-26 stack.
    /// https://github.com/dphilipson/advent-of-code-2021/blob/master/src/days/day24.rs
    private func digitConstraints(in blocks: [ArraySlice<Instruction>]) -> [DigitConstraint]? {
        var stack: [(index: Int, offset: Int)] = []
        var pairs: [DigitConstraint] = []
        for (index, instructions) in blocks.enumerated() {
            guard let block = DigitBlock(instructions) else { return nil }
            switch block {
                case let .push(offset):
                    stack.append((index, offset))
                case let .pop(check):
                    guard let earlier = stack.popLast() else { return nil }
                    pairs.append(DigitConstraint(earlier: earlier.index, later: index, offset: earlier.offset + check))
            }
        }
        return stack.isEmpty ? pairs : nil
    }

    package func run(inputDigits: [Int]) -> [String: Int] {
        guard let instructions else { preconditionFailure("Cannot execute an invalid ALU program") }
        return execute(instructions, inputDigits: inputDigits).mapKeys(\.rawValue)
    }

    private func execute(_ instructions: [Instruction], inputDigits: [Int]) -> [Register: Int] {
        var registers: [Register: Int] = [:]
        var digits = inputDigits.makeIterator()
        for instruction in instructions {
            switch instruction {
                case let .input(destination):
                    registers[destination] = digits.next()!
                case let .binary(operation, destination, operand):
                    let lhs = registers[destination, default: 0]
                    registers[destination] = operation.apply(lhs, operand.value(in: registers))
            }
        }
        return registers
    }
}

private enum Register: String { case w, x, y, z }

private enum Operand: Equatable {
    case register(Register)
    case literal(Int)

    init?(_ token: String) {
        if let register = Register(rawValue: token) { self = .register(register) }
        else if let value = Int(token) { self = .literal(value) }
        else { return nil }
    }

    func value(in registers: [Register: Int]) -> Int {
        switch self {
            case let .register(register): registers[register, default: 0]
            case let .literal(value): value
        }
    }
}

private enum BinaryOperation: String {
    case add, mul, div, mod, eql

    func apply(_ lhs: Int, _ rhs: Int) -> Int {
        switch self {
            case .add: lhs + rhs
            case .mul: lhs * rhs
            case .div: lhs / rhs
            case .mod: lhs % rhs
            case .eql: lhs == rhs ? 1 : 0
        }
    }
}

private enum Instruction: Equatable {
    case input(Register)
    case binary(BinaryOperation, Register, Operand)

    init(_ line: String) throws {
        let words = line.words
        guard words.count >= 2, let destination = Register(rawValue: words[1]) else {
            throw ParseError("Invalid ALU instruction: \(line)")
        }
        if words[0] == "inp", words.count == 2 {
            self = .input(destination)
        } else if words.count == 3, let operation = BinaryOperation(rawValue: words[0]), let operand = Operand(words[2]) {
            self = .binary(operation, destination, operand)
        } else {
            throw ParseError("Invalid ALU instruction: \(line)")
        }
    }

    var readsInput: Bool {
        if case .input = self { true } else { false }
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

    init?(_ instructions: ArraySlice<Instruction>) {
        func addend(to register: Register, after preceding: Instruction) -> Int? {
            for (previous, current) in instructions.adjacentPairs() where previous == preceding {
                guard case .binary(.add, register, let operand) = current else { continue }
                guard case let .literal(offset) = operand else { return nil }
                return offset
            }
            return nil
        }

        if instructions.contains(.binary(.div, .z, .literal(1))),
           let offset = addend(to: .y, after: .binary(.add, .y, .register(.w))) {
            self = .push(offset: offset)
        } else if let check = addend(to: .x, after: .binary(.div, .z, .literal(26))) {
            self = .pop(check: check)
        } else {
            return nil
        }
    }
}
