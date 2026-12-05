import Utils

public final class AoC_2016_Day23 {
    private let computer: Assembunny
    public init(_ input: Input) throws { computer = try Assembunny(input) }

    public func solvePart1() -> Int { computer.runToHalt(a: 7) }
    public func solvePart2() -> Int { computer.runToHalt(a: 12) }
}
