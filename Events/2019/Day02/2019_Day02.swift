import Utils

public final class AoC_2019_Day2 {
    private let program: [Int]

    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    public func solvePart1(noun: Int, verb: Int) -> Int {
        var computer = IntcodeComputer(program)
        computer[1] = noun
        computer[2] = verb
        _ = computer.run()
        return computer[0]
    }

    package func memoryAfterExecution() -> [Int] {
        var computer = IntcodeComputer(program)
        _ = computer.run()
        return computer.memory
    }

    public func solvePart2(target: Int) -> Int {
        for noun in 0...99 {
            for verb in 0...99 where solvePart1(noun: noun, verb: verb) == target {
                return 100 * noun + verb
            }
        }
        return 0
    }
}
