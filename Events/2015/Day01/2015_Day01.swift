import Utils

public final class AoC_2015_Day1 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private var steps: some AsyncSequence<Int, any Error> {
        input.characters.compactMap { character in
            switch character {
            case "(": 1
            case ")": -1
            default: nil
            }
        }
    }

    public func solvePart1() async throws -> Int { try await steps.sum() }

    public func solvePart2() async throws -> Int {
        var floor = 0, position = 0
        for try await step in steps {
            position += 1
            floor += step
            if floor < 0 { return position }
        }
        return 0
    }
}
