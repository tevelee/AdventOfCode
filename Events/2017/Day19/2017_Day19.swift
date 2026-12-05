import Utils

public final class AoC_2017_Day19 {
    private let letters: String
    private let steps: Int

    public init(_ input: Input) throws {
        let rows: [[Character]] = try input.wholeInput.lines.map(Array.init)
        guard let entry = rows.first?.firstIndex(of: "|") else { throw ParseError() }

        func tile(at point: SIMD2<Int>) -> Character {
            rows[safe: point.y]?[safe: point.x] ?? " "
        }

        var position = SIMD2(entry, 0), heading = SIMD2(0, 1)
        var letters = "", steps = 0
        while tile(at: position) != " " {
            let tileHere = tile(at: position)
            if tileHere.isLetter { letters.append(tileHere) }
            if tileHere == "+" {
                let turn = SIMD2(heading.y, heading.x)
                heading = tile(at: position &+ turn) != " " ? turn : .zero &- turn
            }
            position = position &+ heading
            steps += 1
        }
        self.letters = letters
        self.steps = steps
    }

    public func solvePart1() -> String { letters }
    public func solvePart2() -> Int { steps }
}
