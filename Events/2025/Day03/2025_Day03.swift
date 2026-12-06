import Utils

public final class AoC_2025_Day3: Puzzle {
    private let banks: AnyAsyncSequence<[Int]>

    public init(_ input: Input) {
        banks = input.lines.map { $0.compactMap(\.wholeNumberValue) }.eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await totalOutputJoltage(using: 2)
    }

    public func solvePart2() async throws -> Int {
        try await totalOutputJoltage(using: 12)
    }
    
    private func totalOutputJoltage(using batteryCount: Int) async throws -> Int {
        try await banks.sum { bank in
            Int(digits: highestJoltageDigits(in: bank[...], choosing: batteryCount))
        }
    }
    
    private func highestJoltageDigits(in bank: ArraySlice<Int>, choosing count: Int) -> [Int] {
        guard count > 0 else { return [] }
        let candidates = bank.dropLast(count - 1)
        guard let digit = candidates.max(), let index = candidates.firstIndex(of: digit) else { return [] }
        return [digit] + highestJoltageDigits(in: bank[(index + 1)...], choosing: count - 1)
    }
}
