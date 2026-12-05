import Utils

public final class AoC_2018_Day21 {
    private let initial: ElfDevice

    public init(_ input: Input) throws { initial = try ElfDevice(input) }

    public func solvePart1() -> Int { haltingValue(first: true) }
    public func solvePart2() -> Int { haltingValue(first: false) }

    private func haltingValue(first: Bool) -> Int {
        var device = initial
        var comparisonStates: Set<[Int]> = [], haltingValues: Set<Int> = []
        var latestNewValue = 0
        let divisions = Dictionary(uniqueKeysWithValues: device.program.indices.compactMap { start in
            DivisionLoop(at: start, in: device).map { (start, $0) }
        })
        while device.program.indices.contains(device.pointer) {
            let instruction = device.program[device.pointer]
            if instruction.opcode == .eqrr && (instruction.a == 0 || instruction.b == 0) {
                device.registers[device.ipRegister] = device.pointer
                let other = instruction.a == 0 ? instruction.b : instruction.a
                let value = device.registers[other]
                if first { return value }
                guard comparisonStates.insert(device.registers).inserted else { return latestNewValue }
                if haltingValues.insert(value).inserted { latestNewValue = value }
                // Follow the unequal branch to observe subsequent halting values.
                device.registers[instruction.c] = 0
                device.pointer = device.registers[device.ipRegister] + 1
            } else if let loop = divisions[device.pointer], device.registers[loop.dividend] >= 0 {
                let quotient = device.registers[loop.dividend] / loop.divisor
                device.registers[loop.counter] = quotient
                device.registers[loop.scratch] = 1
                device.registers[loop.dividend] = quotient
                device.pointer += 10
                device.registers[device.ipRegister] = device.pointer - 1
            } else if !device.step() { break }
        }
        return latestNewValue
    }
}

// This loop increments a trial quotient until its next multiple exceeds the dividend.
private struct DivisionLoop {
    let counter, scratch, dividend, divisor: Int

    init?(at start: Int, in device: ElfDevice) {
        let p = device.program, ip = device.ipRegister
        guard start + 9 < p.count, p[start].opcode == .seti, p[start].a == 0 else { return nil }
        counter = p[start].c
        scratch = p[start + 1].c
        divisor = p[start + 2].b
        dividend = p[start + 3].b
        guard divisor > 0, Set([counter, scratch, dividend, ip]).count == 4 else { return nil }
        let expected = [
            ElfInstruction(.addi, counter, 1, scratch), .init(.muli, scratch, divisor, scratch),
            .init(.gtrr, scratch, dividend, scratch), .init(.addr, scratch, ip, ip), .init(.addi, ip, 1, ip),
            .init(.seti, start + 8, p[start + 6].b, ip), .init(.addi, counter, 1, counter),
            .init(.seti, start, p[start + 8].b, ip), .init(.setr, counter, p[start + 9].b, dividend)
        ]
        guard p[(start + 1)...(start + 9)].elementsEqual(expected) else { return nil }
    }
}
