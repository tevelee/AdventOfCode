private import RegexBuilder

public final class AoC_2023_Day2: Puzzle {
    private let games: [Game]

    public init(_ input: Input) throws {
        let game = Regex {
            "Game "
            integerCapture()
            #/: (.*)/#
        }
        let red = /(\d+) red/, green = /(\d+) green/, blue = /(\d+) blue/
        func cubes(in subset: Substring) -> CubeSet {
            func count(_ color: Regex<(Substring, Substring)>) -> Int {
                subset.firstMatch(of: color).flatMap { Int($0.1) } ?? 0
            }
            return CubeSet(red: count(red), green: count(green), blue: count(blue))
        }
        games = try input.wholeInput.lines.compactMap { line in
            guard let (_, id, subsets) = line.wholeMatch(of: game)?.output else { return nil }
            return Game(id: id, subsets: subsets.split(separator: "; ").map(cubes))
        }
    }

    public func solvePart1() -> Int {
        let bag = CubeSet(red: 12, green: 13, blue: 14)
        return games.filter { $0.isPossible(with: bag) }.sum(of: \.id)
    }

    public func solvePart2() -> Int {
        games.sum(of: \.minimumBag.power)
    }
}

private struct CubeSet {
    let red, green, blue: Int

    var power: Int { red * green * blue }

    func contains(_ other: Self) -> Bool {
        red >= other.red && green >= other.green && blue >= other.blue
    }

    func including(_ other: Self) -> Self {
        Self(red: max(red, other.red), green: max(green, other.green), blue: max(blue, other.blue))
    }
}

private struct Game {
    let id: Int
    let subsets: [CubeSet]

    func isPossible(with bag: CubeSet) -> Bool {
        subsets.allSatisfy(bag.contains)
    }

    var minimumBag: CubeSet {
        subsets.reduce(CubeSet(red: 0, green: 0, blue: 0)) { $0.including($1) }
    }
}
