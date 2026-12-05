import Utils

public final class AoC_2016_Day12 {
    private let computer: Assembunny

    public init(_ input: Input) throws { computer = try Assembunny(input) }

    public func solvePart1() -> Int { computer.runToHalt() }
    public func solvePart2() -> Int { computer.runToHalt(c: 1) }
}

struct Assembunny: Hashable {
    enum Operand: Hashable {
        case literal(Int), register(Int)

        init(_ text: Substring) throws {
            if let value = Int(text) { self = .literal(value) }
            else if text.count == 1, let byte = text.utf8.first, (97...100).contains(byte) { self = .register(Int(byte - 97)) }
            else { throw ParseError(String(text)) }
        }
    }

    enum Instruction: Hashable {
        case copy(Operand, Operand), jump(Operand, Operand), increment(Operand), decrement(Operand), toggle(Operand), output(Operand)

        init(_ line: String) throws {
            let words = line.split(separator: " ")
            let operands = try words.dropFirst().map(Operand.init)
            switch (words.first, operands.count) {
            case ("cpy", 2): self = .copy(operands[0], operands[1])
            case ("jnz", 2): self = .jump(operands[0], operands[1])
            case ("inc", 1): self = .increment(operands[0])
            case ("dec", 1): self = .decrement(operands[0])
            case ("tgl", 1): self = .toggle(operands[0])
            case ("out", 1): self = .output(operands[0])
            default: throw ParseError(line)
            }
        }

        var toggled: Self {
            switch self {
            case let .copy(a, b): .jump(a, b)
            case let .jump(a, b): .copy(a, b)
            case let .increment(a): .decrement(a)
            case let .decrement(a), let .toggle(a), let .output(a): .increment(a)
            }
        }
    }

    private var instructions: [Instruction]
    private var registers = [0, 0, 0, 0], pointer = 0

    init(_ input: Input) throws { instructions = try input.wholeInput.lines.map(Instruction.init) }

    var halted: Bool { !instructions.indices.contains(pointer) }

    func starting(a: Int = 0, c: Int = 0) -> Self {
        var machine = self
        machine.registers = [a, 0, c, 0]
        return machine
    }

    func runToHalt(a: Int = 0, c: Int = 0) -> Int {
        var machine = starting(a: a, c: c)
        while !machine.halted { _ = machine.step() }
        return machine.registers[0]
    }

    private func value(_ operand: Operand) -> Int {
        switch operand { case let .literal(value): value; case let .register(index): registers[index] }
    }

    mutating func step() -> Int? {
        let instruction = instructions[pointer]
        if case .copy = instruction, multiplyLoop() { return nil }
        if case .increment = instruction, additionLoop() { return nil }
        let current = pointer
        pointer += 1
        switch instruction {
        case let .copy(source, .register(target)): registers[target] = value(source)
        case let .increment(.register(r)): registers[r] += 1
        case let .decrement(.register(r)): registers[r] -= 1
        case let .jump(condition, offset) where value(condition) != 0: pointer = current + value(offset)
        case let .toggle(offset):
            let target = current + value(offset)
            if instructions.indices.contains(target) { instructions[target] = instructions[target].toggled }
        case let .output(source): return value(source)
        default: break // Toggling can produce invalid destinations.
        }
        return nil
    }

    private mutating func additionLoop() -> Bool {
        guard pointer + 2 < instructions.count,
              case let .increment(.register(target)) = instructions[pointer],
              case let .decrement(.register(counter)) = instructions[pointer + 1],
              instructions[pointer + 2] == .jump(.register(counter), .literal(-2)),
              target != counter, registers[counter] > 0 else { return false }
        registers[target] += registers[counter]
        registers[counter] = 0
        pointer += 3
        return true
    }

    private mutating func multiplyLoop() -> Bool {
        guard pointer + 5 < instructions.count,
              case let .copy(source, .register(inner)) = instructions[pointer],
              case let .increment(.register(target)) = instructions[pointer + 1],
              instructions[pointer + 2] == .decrement(.register(inner)),
              instructions[pointer + 3] == .jump(.register(inner), .literal(-2)),
              case let .decrement(.register(outer)) = instructions[pointer + 4],
              instructions[pointer + 5] == .jump(.register(outer), .literal(-5)),
              inner != target, inner != outer, target != outer,
              source != .register(inner), source != .register(outer), source != .register(target),
              value(source) > 0, registers[outer] > 0 else { return false }
        registers[target] += value(source) * registers[outer]
        registers[inner] = 0
        registers[outer] = 0
        pointer += 6
        return true
    }
}
