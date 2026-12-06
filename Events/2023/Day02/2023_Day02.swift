private import RegexBuilder

public final class AoC_2023_Day2: Puzzle {
    private let games: [Game]

    public init(_ input: Input) throws {
        games = try input.wholeInput.lines.compactMap(Game.init)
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

    init?(raw: String) {
        guard let match = raw.wholeMatch(of: /Game (?<id>\d+): (?<subsets>.*)/),
            let id = Int(match.id) else { return nil }
        self.id = id
        subsets = match.subsets.split(separator: "; ").map { subset in
            CubeSet(
                red: Self.parseNumber(of: "red", from: subset),
                green: Self.parseNumber(of: "green", from: subset),
                blue: Self.parseNumber(of: "blue", from: subset)
            )
        }
    }

    private static func parseNumber(of color: String, from input: Substring) -> Int {
        input.firstMatch(of: Regex {
            Capture {
                OneOrMore {
                    .digit
                }
            } transform: { value in
                Int(value)
            }
            " "
            color
        })?.output.1 ?? 0
    }
}
