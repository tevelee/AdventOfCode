import Utils

public final class AoC_2015_Day23 {
    private let program: [Instruction]

    public init(_ input: Input) throws { program = try input.wholeInput.lines.map(Instruction.init) }

    private enum Instruction {
        case halve(String), triple(String), increment(String), jump(Int)
        case jumpIfEven(String, Int), jumpIfOne(String, Int)

        init(_ line: String) throws {
            let words = line.split { $0 == " " || $0 == "," }.map(String.init)
            guard words.count >= 2 else { throw ParseError(line) }
            switch words[0] {
            case "hlf": self = .halve(words[1])
            case "tpl": self = .triple(words[1])
            case "inc": self = .increment(words[1])
            case "jmp": guard let offset = Int(words[1]) else { throw ParseError(line) }; self = .jump(offset)
            case "jie", "jio":
                guard words.count == 3, let offset = Int(words[2]) else { throw ParseError(line) }
                self = words[0] == "jie" ? .jumpIfEven(words[1], offset) : .jumpIfOne(words[1], offset)
            default: throw ParseError(line)
            }
        }
    }

    private func run(a: Int = 0, steps: Int = .max) -> (pointer: Int, registers: [String: Int]) {
        var registers = ["a": a, "b": 0], pointer = 0, executed = 0
        while program.indices.contains(pointer), executed < steps {
            var offset = 1
            switch program[pointer] {
            case let .halve(r): registers[r, default: 0] /= 2
            case let .triple(r): registers[r, default: 0] *= 3
            case let .increment(r): registers[r, default: 0] += 1
            case let .jump(n): offset = n
            case let .jumpIfEven(r, n): if registers[r, default: 0].isMultiple(of: 2) { offset = n }
            case let .jumpIfOne(r, n): if registers[r] == 1 { offset = n }
            }
            pointer += offset
            executed += 1
        }
        return (pointer, registers)
    }

    package func instructionPointer(after steps: Int) -> Int { run(steps: steps).pointer }
    public func solvePart1(register: String) -> Int { run().registers[register, default: 0] }
    public func solvePart2() -> Int { run(a: 1).registers["b", default: 0] }
}
