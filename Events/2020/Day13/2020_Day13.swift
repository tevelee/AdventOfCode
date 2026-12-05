import Utils

public final class AoC_2020_Day13 {
    private let earliest: Int
    private let buses: [(offset: Int, interval: Int)]

    public init(_ input: Input) throws {
        let (time, schedule) = try input.wholeInput.lines.elements()
        guard let earliest = Int(time) else { throw ParseError(time) }
        self.earliest = earliest
        buses = try schedule.split(separator: ",").enumerated().compactMap { offset, entry in
            if entry == "x" { return nil }
            guard let interval = Int(entry), interval > 0 else { throw ParseError(String(entry)) }
            return (offset, interval)
        }
    }

    public func solvePart1() -> Int {
        buses.map { ($0.interval, nonNegativeModulo(of: -earliest, by: $0.interval)) }
            .min { $0.1 < $1.1 }.map(*) ?? 0
    }

    public func solvePart2() -> Int {
        var departure = 0, period = 1
        for (offset, interval) in buses {
            guard (departure + offset).isMultiple(of: greatestCommonDivisor(period, interval)) else { return 0 }
            while !(departure + offset).isMultiple(of: interval) { departure += period }
            period = lowestCommonMultiple(period, interval)
        }
        return departure
    }
}
