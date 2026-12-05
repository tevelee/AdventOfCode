import Utils

public final class AoC_2016_Day25 {
    private let computer: Assembunny
    public init(_ input: Input) throws { computer = try Assembunny(input) }

    private struct Clock: Hashable {
        var machine: Assembunny
        var next = 0
    }

    private func producesClockSignal(startingAt a: Int) -> Bool {
        var clock = Clock(machine: computer.starting(a: a)), outputs = 0
        // Brent's algorithm detects a repeated machine state with one checkpoint.
        // Revisiting it must also have emitted output: a silent loop is not a clock.
        var checkpoint = clock, outputsAtCheckpoint = 0, interval = 1, elapsed = 0
        while !clock.machine.halted {
            if let value = clock.machine.step() {
                guard value == clock.next else { return false }
                outputs += 1
                clock.next = 1 - clock.next
            }
            elapsed += 1
            if clock == checkpoint { return outputs > outputsAtCheckpoint }
            if elapsed == interval {
                checkpoint = clock
                outputsAtCheckpoint = outputs
                interval *= 2
                elapsed = 0
            }
        }
        return false
    }

    public func solvePart1() -> Int { (1...).first(where: producesClockSignal) ?? 0 }
}
