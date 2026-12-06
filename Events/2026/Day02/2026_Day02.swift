import Utils

public final class AoC_2026_Day2: Puzzle {
    private let colors: [Color]

    public init(_ input: Input) throws {
        colors = try input.wholeInput.compactMap(Color.init)
    }
    
    private enum Color: Character, CaseIterable {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
    }

    public func solvePart1() -> Int {
        var currentPosition = 0
        var steps = 0
        for color in colors {
            let nextPosition = position(of: color)
            steps += distance(between: (currentPosition, nextPosition))
            currentPosition = nextPosition
        }
        return steps
    }

    public func solvePart2() -> Int {
        var frequenciesOfRemainingColors: [Color: Int] = colors.frequencies()
        var currentPosition = 0
        var steps = 0
        while let nextColor = colorWithMaxDistance(to: currentPosition, in: frequenciesOfRemainingColors.keys) {
            let nextPosition = position(of: nextColor)
            steps += distance(between: (currentPosition, nextPosition))
            currentPosition = nextPosition
            frequenciesOfRemainingColors.decrementFrequency(of: nextColor, by: 1)
        }
        return steps
    }
    
    private func colorWithMaxDistance(to currentPosition: Int, in colors: some Sequence<Color>) -> Color? {
        colors.max { color in
            let nextPosition = position(of: color)
            return distance(between: (currentPosition, nextPosition))
        }
    }

    private let numberOfColors = Color.allCases.count
    private func distance(between values: (lower: Int, upper: Int)) -> Int {
        let distance = values.upper - values.lower
        return distance > 0 ? distance : distance + numberOfColors
    }

    private lazy var positionOfEachColor: [Color: Int] = Color.allCases.enumerated().grouped(by: \.element).compactMapValues(\.first?.offset)
    private func position(of color: Color) -> Int {
        positionOfEachColor[color]!
    }
}

private extension Dictionary where Value == Int {
    mutating func decrementFrequency(of key: Key, by amount: Int) {
        self[key] = if let value = self[key], value > amount {
            value - amount
        } else {
            nil
        }
    }
}
