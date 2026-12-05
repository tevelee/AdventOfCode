import Utils

public final class AoC_2019_Day1 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private static func fuel(for mass: Int) -> Int { max(0, mass / 3 - 2) }

    private var masses: some AsyncSequence<Int, any Error> {
        input.lines.map { line in
            guard let mass = Int(line) else { throw ParseError() }
            return mass
        }
    }

    public func solvePart1() async throws -> Int { try await masses.sum(of: Self.fuel) }

    public func solvePart2() async throws -> Int {
        try await masses.sum { mass in
            sequence(first: Self.fuel(for: mass), next: Self.fuel).prefix { $0 > 0 }.sum()
        }
    }
}
