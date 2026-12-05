import Utils

public final class AoC_2025_Day11 {
    private let outputs: [String: [String]]

    public init(_ input: Input) throws {
        let devices = try input.wholeInput.lines.map { line in
            let (device, outputs) = try line.split(separator: ": ").elements()
            return (String(device), outputs.split(separator: " ").map(String.init))
        }
        outputs = Dictionary(uniqueKeysWithValues: devices)
    }

    public func solvePart1() -> Int {
        paths(from: "you", to: "out")
    }

    public func solvePart2() -> Int {
        paths(through: ["svr", "fft", "dac", "out"]) + paths(through: ["svr", "dac", "fft", "out"])
    }

    private func paths(through devices: [String]) -> Int {
        var count = 1
        for (start, end) in devices.adjacentPairs() {
            count *= paths(from: start, to: end)
            if count == 0 { break }
        }
        return count
    }

    private func paths(from start: String, to destination: String) -> Int {
        var counts = [destination: 1]
        func count(from device: String) -> Int {
            if let known = counts[device] { return known }
            let total = outputs[device, default: []].sum { count(from: $0) }
            counts[device] = total
            return total
        }
        return count(from: start)
    }
}
