import Utils

public final class AoC_2018_Day4 {
    private let minutesAsleep: [Int: [Int]]

    public init(_ input: Input) throws {
        var minutes: [Int: [Int]] = [:], onDuty = 0, sleepStart = 0
        for line in try input.wholeInput.lines.sorted() {
            if let marker = line.firstIndex(of: "#") {
                guard let id = line[marker...].integers.first else { throw ParseError() }
                onDuty = id
            } else {
                guard let minute = Int(line.dropFirst(15).prefix(2)) else { throw ParseError() }
                if line.hasSuffix("falls asleep") {
                    sleepStart = minute
                } else {
                    if minutes[onDuty] == nil { minutes[onDuty] = Array(repeating: 0, count: 60) }
                    for asleep in sleepStart..<minute { minutes[onDuty]![asleep] += 1 }
                }
            }
        }
        minutesAsleep = minutes
    }

    private func checksum(choosing score: ([Int]) -> Int) -> Int {
        guard let (id, minutes) = minutesAsleep.max(by: { score($0.value) < score($1.value) }),
              let minute = minutes.firstIndex(of: minutes.max()!) else { return 0 }
        return id * minute
    }

    public func solvePart1() -> Int { checksum { $0.sum() } }
    public func solvePart2() -> Int { checksum { $0.max() ?? 0 } }
}
