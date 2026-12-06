import Utils

public final class AoC_2023_Day6: Puzzle {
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
        races.product(of: \.winningHoldTimes)
    }

    public func solvePart2() -> Int {
        combinedRace.winningHoldTimes
    }
}

private struct Race {
    let time: Int
    let bestDistance: Int

    var winningHoldTimes: Int {
        // Distance rises until halfway, then falls symmetrically. Dividing by
        // travel time lets us test the record without multiplying large times.
        func beatsRecord(holding hold: Int) -> Bool {
            let travel = time - hold
            return travel > 0 && hold > bestDistance / travel
        }
        let halfway = time / 2
        guard beatsRecord(holding: halfway) else { return 0 }
        var first = 0
        var last = halfway
        while first < last {
            let mid = first + (last - first) / 2
            if beatsRecord(holding: mid) {
                last = mid
            } else {
                first = mid + 1
            }
        }
        return time - 2 * first + 1
    }
}
