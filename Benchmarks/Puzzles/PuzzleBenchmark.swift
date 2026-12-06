import Benchmark
import Foundation
import Utils

private let eventsDirectory = URL(filePath: #filePath).deletingLastPathComponent()
    .appending(path: "../../Events", directoryHint: .isDirectory).standardizedFileURL

struct PuzzleBenchmark<Puzzle> {
    private let name: String
    private let input: Input
    private let makePuzzle: (Input) throws -> Puzzle

    init(_ year: Int, day: Int, _ makePuzzle: @escaping (Input) throws -> Puzzle) {
        let directory = String(format: "Day%02d", day)
        name = "\(year) Day \(day)"
        input = .contentsOfFile(eventsDirectory.appending(components: String(year), directory, "\(year)_\(directory).txt"))
        self.makePuzzle = makePuzzle
    }

    func measure<First>(part1: @escaping (Puzzle) async throws -> First) {
        Benchmark("\(name) Init") { benchmark in
            benchmark.startMeasurement()
            let puzzle = try makePuzzle(input)
            blackHole(puzzle)
            benchmark.stopMeasurement()
            withExtendedLifetime(puzzle) {}
        }

        Benchmark("\(name) Part 1") { benchmark in
            let puzzle = try makePuzzle(input)
            benchmark.startMeasurement()
            blackHole(try await part1(puzzle))
            benchmark.stopMeasurement()
            withExtendedLifetime(puzzle) {}
        }
    }

    func measure<First, Second>(
        part1: @escaping (Puzzle) async throws -> First,
        part2: @escaping (Puzzle) async throws -> Second
    ) {
        measure(part1: part1)

        Benchmark("\(name) Part 2") { benchmark in
            let puzzle = try makePuzzle(input)
            blackHole(try await part1(puzzle))
            benchmark.startMeasurement()
            blackHole(try await part2(puzzle))
            benchmark.stopMeasurement()
            withExtendedLifetime(puzzle) {}
        }
    }
}
