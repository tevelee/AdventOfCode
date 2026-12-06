import AsyncAlgorithms

public final class AoC_2022_Day3: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        try await input.lines
            .map(compartments)
            .compactMap(sharedItem)
            .sum(of: priority)
    }

    public func solvePart2() async throws -> Int {
        try await input.lines
            .chunks(ofCount: 3)
            .compactMap(sharedItem)
            .sum(of: priority)
    }
}

private let priorities = Dictionary(uniqueKeysWithValues: zip("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", 1...))

private func priority(of item: Character) -> Int {
    priorities[item, default: 0]
}

private func compartments(of rucksack: String) -> [Substring] {
    let middle = rucksack.index(rucksack.startIndex, offsetBy: rucksack.count / 2)
    return [rucksack[..<middle], rucksack[middle...]]
}

private func sharedItem(in contents: some Sequence<some StringProtocol>) -> Character? {
    contents.map { Set($0) }.reduce { $0.intersection($1) }?.first
}
