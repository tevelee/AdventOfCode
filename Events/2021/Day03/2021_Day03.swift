import Utils

public final class AoC_2021_Day3 {
    private let lines: Lines

    public init(_ input: Input) {
        lines = input.lines.filter { !$0.isEmpty }.eraseToAnyAsyncSequence()
    }

    public convenience init(_ inputFileURL: URL) {
        self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        lines = input.lines.async.eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        var zeroCounts: [Int] = []
        var readingCount = 0
        for try await reading in lines {
            if zeroCounts.isEmpty { zeroCounts = Array(repeating: 0, count: reading.count) }
            for (column, bit) in reading.enumerated() where bit == "0" {
                zeroCounts[column] += 1
            }
            readingCount += 1
        }

        var gamma = 0
        var epsilon = 0
        for zeros in zeroCounts {
            gamma *= 2
            epsilon *= 2
            if zeros > readingCount / 2 {
                epsilon += 1
            } else {
                gamma += 1
            }
        }
        return gamma * epsilon
    }

    public func solvePart2() async throws -> Int {
        let readings = try await lines.map(Array.init).collect()
        return Rating.oxygenGenerator.value(in: readings) * Rating.co2Scrubber.value(in: readings)
    }

    private enum Rating {
        case oxygenGenerator, co2Scrubber

        func value(in readings: [[Character]]) -> Int {
            guard let first = readings.first else { return 0 }
            var candidates = readings
            for column in first.indices {
                if candidates.count == 1 { break }
                let bits = Dictionary(grouping: candidates) { $0[column] }
                let zeros = bits["0", default: []]
                let ones = bits["1", default: []]
                // Oxygen favors one on a tie. CO₂ favors zero and must keep a bit present in the report.
                let (mostCommon, leastCommon) = ones.count >= zeros.count ? (ones, zeros) : (zeros, ones)
                candidates = switch self {
                case .oxygenGenerator: mostCommon
                case .co2Scrubber: leastCommon.isEmpty ? mostCommon : leastCommon
                }
            }
            return Int(String(candidates[0]), radix: 2)!
        }
    }
}
