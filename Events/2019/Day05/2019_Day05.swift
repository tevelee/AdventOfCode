import Utils

public final class AoC_2019_Day5 {
    private let program: [Int]

    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    public func solvePart1() -> Int { solvePart2(input: 1) }

    package func memoryAfterExecution() -> [Int] {
        var computer = IntcodeComputer(program)
        _ = computer.run()
        return computer.memory
    }

    public func solvePart2(input: Int) -> Int {
        var computer = IntcodeComputer(program, input: [input])
        return computer.run().last ?? 0
    }
}
