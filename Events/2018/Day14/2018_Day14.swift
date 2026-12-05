import Utils

public final class AoC_2018_Day14 {
    private let digits: [UInt8]

    public init(_ input: Input) throws {
        digits = try input.wholeInput.compactMap { $0.wholeNumberValue.map(UInt8.init) }
    }

    private struct Scoreboard {
        var scores: [UInt8] = [3, 7]
        private var first = 0, second = 1

        mutating func makeRecipes() {
            let sum = scores[first] + scores[second]
            if sum >= 10 { scores.append(1) }
            scores.append(sum % 10)
            first = (first + 1 + Int(scores[first])) % scores.count
            second = (second + 1 + Int(scores[second])) % scores.count
        }
    }

    public func solvePart1() -> String {
        let count = digits.reduce(0) { 10 * $0 + Int($1) }
        var board = Scoreboard()
        while board.scores.count < count + 10 { board.makeRecipes() }
        return board.scores[count..<count + 10].map(String.init).joined()
    }

    public func solvePart2() -> Int {
        guard let last = digits.last else { return 0 }
        var board = Scoreboard(), checked = digits.count - 1
        while true {
            while checked < board.scores.count {
                let start = checked + 1 - digits.count
                if board.scores[checked] == last, board.scores[start...checked].elementsEqual(digits) { return start }
                checked += 1
            }
            board.makeRecipes()
        }
    }
}
