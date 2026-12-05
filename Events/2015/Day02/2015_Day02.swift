import Utils

public final class AoC_2015_Day2 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private var presents: some AsyncSequence<Present, any Error> {
        input.lines.map(Present.init)
    }

    public func solvePart1() async throws -> Int { try await presents.sum(of: \.wrappingPaper) }
    public func solvePart2() async throws -> Int { try await presents.sum(of: \.ribbon) }

    private struct Present {
        let short, middle, long: Int

        init(_ line: String) throws {
            (short, middle, long) = try line.integers.sorted().elements()
        }

        var wrappingPaper: Int { 3 * short * middle + 2 * long * (short + middle) }
        var ribbon: Int { 2 * (short + middle) + short * middle * long }
    }
}
