import Utils

public final class AoC_2015_Day20 {
    private let target: Int
    public init(_ input: Input) throws {
        guard let target = try input.wholeInput.integers.first, target > 0 else { throw ParseError() }
        self.target = target
    }

    package func presents(at house: Int) -> Int {
        guard house > 0 else { return 0 }
        var total = 0
        for elf in 1...Int(Double(house).squareRoot()) where house.isMultiple(of: elf) {
            let partner = house / elf
            total += elf + (partner == elf ? 0 : partner)
        }
        return 10 * total
    }

    private func firstHouse(presentsPerElf: Int, visitLimit: Int? = nil) -> Int {
        let last = (target - 1) / presentsPerElf + 1
        var presents = [Int](repeating: 0, count: last + 1)
        for elf in 1...last {
            let finalVisit = visitLimit.map { min(last / elf, $0) * elf } ?? last
            for house in stride(from: elf, through: finalVisit, by: elf) { presents[house] += presentsPerElf * elf }
            // Larger elves cannot visit this house.
            if presents[elf] >= target { return elf }
        }
        return last
    }

    public func solvePart1() -> Int { firstHouse(presentsPerElf: 10) }
    public func solvePart2() -> Int { firstHouse(presentsPerElf: 11, visitLimit: 50) }
}
