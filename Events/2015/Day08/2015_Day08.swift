import Utils

public final class AoC_2015_Day8 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    public func solvePart1() async throws -> Int {
        try await input.lines.sum { literal in
            var characters = literal.dropFirst().dropLast().makeIterator()
            var decoded = 0
            while let character = characters.next() {
                if character == "\\", characters.next() == "x" {
                    _ = characters.next()
                    _ = characters.next()
                }
                decoded += 1
            }
            return literal.count - decoded
        }
    }

    public func solvePart2() async throws -> Int {
        try await input.lines.sum { 2 + $0.count { $0 == "\"" || $0 == "\\" } }
    }
}
