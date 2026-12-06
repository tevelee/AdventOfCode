import Algorithms

/// Nonnegative event times with a finite prefix followed by a repeating pattern.
package struct EventSchedule {
    private let early: [Int]
    private let repeatingFrom: Int
    package let period: Int
    private let phases: [Int]

    /// Supply the hits before repetition and those observed during one complete cycle.
    package init(hits: some Sequence<Int>, repeatingFrom: Int = 0, period: Int) {
        precondition(repeatingFrom >= 0 && period > 0)
        var early: Set<Int> = [], phases: Set<Int> = []
        for hit in hits {
            precondition(hit >= 0)
            if hit < repeatingFrom { early.insert(hit) }
            else { phases.insert(hit % period) }
        }
        self.init(early: early.sorted(), repeatingFrom: repeatingFrom, period: period, phases: phases)
    }

    private init(early: [Int], repeatingFrom: Int, period: Int, phases: Set<Int>) {
        self.early = early
        self.repeatingFrom = repeatingFrom
        self.period = period
        self.phases = phases.sorted()
    }

    package func first(onOrAfter time: Int) -> Int? {
        if time < repeatingFrom, let hit = early.first(atLeast: time) { return hit }
        guard let firstPhase = phases.first else { return nil }
        let start = max(time, repeatingFrom)
        let phase = start % period
        let wait = phases.first(atLeast: phase).map { $0 - phase } ?? (period - phase + firstPhase)
        let (next, overflow) = start.addingReportingOverflow(wait)
        return overflow ? nil : next
    }

    package func events(in range: Range<Int>) -> some Sequence<Int> {
        sequence(state: range.lowerBound) { cursor in
            guard cursor < range.upperBound, let hit = first(onOrAfter: cursor), hit < range.upperBound else { return nil }
            cursor = hit + 1
            return hit
        }
    }

    /// The common period of the two repeating patterns must fit in an Int.
    package func intersection(_ other: Self) -> Self {
        let start = max(repeatingFrom, other.repeatingFrom)
        let (later, earlier) = repeatingFrom >= other.repeatingFrom ? (self, other) : (other, self)
        let sharedEarly = later.early.filter { earlier.first(onOrAfter: $0) == $0 }
        guard !phases.isEmpty, !other.phases.isEmpty else {
            return Self(early: sharedEarly, repeatingFrom: start, period: 1, phases: [])
        }

        let divisor = greatestCommonDivisor(period, other.period)
        let modulus = other.period / divisor
        let commonPeriod = period * modulus
        let inverse = modularInverse(of: period / divisor, modulo: modulus)
        var shared: Set<Int> = []
        for a in phases {
            for b in other.phases {
                // Solve a + laps * period ≡ b (mod other.period).
                let difference = b - a
                guard difference.isMultiple(of: divisor) else { continue }
                let residue = Int(Int128(difference / divisor) * Int128(inverse) % Int128(modulus))
                let laps = nonNegativeModulo(of: residue, by: modulus)
                shared.insert(a + laps * period)
            }
        }
        return Self(early: sharedEarly, repeatingFrom: start, period: commonPeriod, phases: shared)
    }
}

private extension [Int] {
    func first(atLeast value: Int) -> Int? {
        self[partitioningIndex { $0 >= value }...].first
    }
}

/// The coefficient of value in Bézout's identity for coprime value and modulus.
private func modularInverse(of value: Int, modulo modulus: Int) -> Int {
    var (remainder, nextRemainder) = (value, modulus)
    var (coefficient, nextCoefficient) = (1, 0)
    while nextRemainder != 0 {
        let quotient = remainder / nextRemainder
        (remainder, nextRemainder) = (nextRemainder, remainder % nextRemainder)
        (coefficient, nextCoefficient) = (nextCoefficient, coefficient - quotient * nextCoefficient)
    }
    return coefficient
}
