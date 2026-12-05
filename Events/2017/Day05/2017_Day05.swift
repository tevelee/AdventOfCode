import Utils

public final class AoC_2017_Day5 {
    private let offsets: [Int]

    public init(_ input: Input) throws { offsets = try input.wholeInput.integers }

    public func solvePart1() -> Int { jumpsToExit { _ in 1 } }
    public func solvePart2() -> Int { jumpsToExit { $0 >= 3 ? -1 : 1 } }

    private func jumpsToExit(adjustment: (Int) -> Int) -> Int {
        var offsets = offsets, pointer = 0, jumps = 0
        while offsets.indices.contains(pointer) {
            let jump = offsets[pointer]
            offsets[pointer] += adjustment(jump)
            pointer += jump
            jumps += 1
        }
        return jumps
    }
}
