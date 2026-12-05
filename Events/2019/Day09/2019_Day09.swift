import Utils

public final class AoC_2019_Day9 {
    private let program: [Int]

    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    private func boost(input: [Int]) -> [Int] {
        var computer = IntcodeComputer(program, input: input)
        return computer.run()
    }

    package func output() -> [Int] { boost(input: []) }
    public func solvePart1() -> Int { boost(input: [1]).last ?? 0 }
    public func solvePart2() -> Int { boost(input: [2]).last ?? 0 }
}
