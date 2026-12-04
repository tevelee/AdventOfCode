import Utils

public final class AoC_2023_Day6 {
    private let races: [Race]
    private let combinedRace: Race

    public init(_ input: Input) throws {
        let lines = Array(try input.wholeInput.lines)
        guard lines.count == 2 else { throw ParseError() }
        let times = lines[0].words.dropFirst()
        let distances = lines[1].words.dropFirst()
        races = zip(times.compactMap(Int.init), distances.compactMap(Int.init)).map(Race.init)
        guard let time = Int(times.joined()), let distance = Int(distances.joined()) else { throw ParseError() }
        combinedRace = Race(time: time, bestDistance: distance)
    }

    public func solvePart1() -> Int {
        races.product(of: numberOfWaysToBeat_procedual)
    }

    public func solvePart2() -> Int {
        numberOfWaysToBeat_quadraticCalculation(race: combinedRace)
    }

    private func numberOfWaysToBeat_procedual(race: Race) -> Int {
        (0...race.time).count { start in
            start * (race.time - start) > race.bestDistance
        }
    }

    private func numberOfWaysToBeat_quadraticCalculation(race: Race) -> Int {
        // x * (t - x) > d
        // -x^2 + t*x - d = 0
        // t +/- sqrt(t^2 - 4*d) / 2
        let s = sqrt(Double(race.time * race.time - 4 * (race.bestDistance + 1)))
        let one = (Double(race.time) - s) / 2.0
        let two = (Double(race.time) + s) / 2.0
        return Int(two.rounded(.down)) - Int(one.rounded(.up)) + 1
    }
}

private struct Race {
    let time: Int
    let bestDistance: Int
}
