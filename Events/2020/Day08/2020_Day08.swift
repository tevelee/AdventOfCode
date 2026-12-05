public final class AoC_2020_Day8 {
    private enum Instruction {
        case accumulate(Int), jump(Int), noOperation(Int)

        var swapped: Self? {
            switch self {
            case .accumulate: nil
            case let .jump(offset): .noOperation(offset)
            case let .noOperation(offset): .jump(offset)
            }
        }

        init(_ line: String) throws {
            let (operation, argument) = try line.split(separator: " ").elements()
            guard let value = Int(argument) else { throw ParseError(line) }
            switch operation {
            case "acc": self = .accumulate(value)
            case "jmp": self = .jump(value)
            case "nop": self = .noOperation(value)
            default: throw ParseError(line)
            }
        }
    }

    private let program: [Instruction]

    public init(_ input: Input) throws {
        program = try input.wholeInput.lines.map(Instruction.init)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    private func run(swapping index: Int? = nil) -> (accumulator: Int, terminated: Bool) {
        var visited: Set<Int> = []
        var address = 0, accumulator = 0
        while program.indices.contains(address), visited.insert(address).inserted {
            let instruction = program[address]
            switch address == index ? instruction.swapped ?? instruction : instruction {
            case let .accumulate(value):
                accumulator += value
                address += 1
            case let .jump(offset): address += offset
            case .noOperation: address += 1
            }
        }
        return (accumulator, address == program.endIndex)
    }

    public func solvePart1() -> Int { run().accumulator }

    public func solvePart2() -> Int {
        for index in program.indices where program[index].swapped != nil {
            let result = run(swapping: index)
            if result.terminated { return result.accumulator }
        }
        return 0
    }
}
