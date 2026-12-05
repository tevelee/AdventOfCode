import Utils

public final class AoC_2017_Day6 {
    private let initial: [Int]

    public init(_ input: Input) throws {
        initial = try input.wholeInput.integers
        guard !initial.isEmpty else { throw ParseError() }
    }

    private func redistribute(_ banks: inout [Int]) {
        let blocks = banks.max()!
        let source = banks.firstIndex(of: blocks)!
        banks[source] = 0
        for offset in 0..<banks.count {
            let bank = (source + 1 + offset) % banks.count
            banks[bank] += blocks / banks.count + (offset < blocks % banks.count ? 1 : 0)
        }
    }

    package func banks(after cycles: Int) -> [Int] {
        var banks = initial
        for _ in 0..<cycles { redistribute(&banks) }
        return banks
    }

    private lazy var repetition: (cycles: Int, loop: Int) = {
        var banks = initial
        var seen: [[Int]: Int] = [:]
        while seen[banks] == nil {
            seen[banks] = seen.count
            redistribute(&banks)
        }
        return (seen.count, seen.count - seen[banks]!)
    }()

    public func solvePart1() -> Int { repetition.cycles }
    public func solvePart2() -> Int { repetition.loop }
}
