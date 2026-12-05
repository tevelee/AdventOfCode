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
        var seen: [Clock: Int] = [:]
        while !clock.machine.halted {
            if let previous = seen.updateValue(outputs, forKey: clock) { return outputs > previous }
            if let value = clock.machine.step() {
                guard value == clock.next else { return false }
                outputs += 1
                clock.next = 1 - clock.next
            }
        }
        return false
    }

    public func solvePart1() -> Int { (0...).first(where: producesClockSignal) ?? 0 }
}
