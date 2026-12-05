import Algorithms
import Utils

public final class AoC_2019_Day7 {
    private let program: [Int]

    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    package func signal(phases: [Int]) -> Int {
        var amplifiers = phases.map { IntcodeComputer(program, input: [$0]) }
        amplifiers[0].input.append(0)
        var finalOutput = 0
        while true {
            for index in amplifiers.indices {
                switch amplifiers[index].nextEvent() {
                case .output(let signal):
                    amplifiers[(index + 1) % amplifiers.count].input.append(signal)
                    if index == amplifiers.count - 1 { finalOutput = signal }
                case .halted where index == amplifiers.count - 1: return finalOutput
                case .needsInput, .halted: break
                }
            }
        }
    }

    public func solvePart1() -> Int { (0...4).permutations().maxValue(of: signal) ?? 0 }
    public func solvePart2() -> Int { (5...9).permutations().maxValue(of: signal) ?? 0 }
}
