import Utils

public final class AoC_2018_Day19 {
    private let initial: ElfDevice

    public init(_ input: Input) throws { initial = try ElfDevice(input) }

    public func solvePart1() -> Int { execute(registerZero: 0) }
    public func solvePart2() -> Int { execute(registerZero: 1) }

    private func execute(registerZero: Int) -> Int {
        var device = initial
        device.registers[0] = registerZero
        while device.program.indices.contains(device.pointer) {
            if let loop = DivisorLoop(at: device.pointer, in: device), device.registers[loop.target] > 0 {
                let target = device.registers[loop.target]
                for divisor in 1...Int(Double(target).squareRoot()) where target.isMultiple(of: divisor) {
                    device.registers[loop.sum] += divisor
                    let quotient = target / divisor
                    if quotient != divisor { device.registers[loop.sum] += quotient }
                }
                device.registers[loop.outer] = target + 1
                device.registers[loop.inner] = target + 1
                device.registers[loop.flag] = 1
                device.pointer += 15
                device.registers[device.ipRegister] = device.pointer - 1
            } else if !device.step() { break }
        }
        return device.registers[0]
    }
}

// Recognize the nested factor-pair loops by their instructions and register roles.
private struct DivisorLoop {
    let outer, inner, flag, target, sum: Int

    init?(at start: Int, in device: ElfDevice) {
        let program = device.program, ip = device.ipRegister
        guard start + 14 < program.count, program[start].opcode == .seti, program[start].a == 1,
              program[start + 1].opcode == .seti, program[start + 1].a == 1 else { return nil }
        outer = program[start].c
        inner = program[start + 1].c
        flag = program[start + 2].c
        target = program[start + 3].b
        sum = program[start + 6].c
        guard Set([outer, inner, flag, target, sum, ip]).count == 6 else { return nil }
        let expected = [
            ElfInstruction(.mulr, outer, inner, flag), .init(.eqrr, flag, target, flag),
            .init(.addr, flag, ip, ip), .init(.addi, ip, 1, ip), .init(.addr, outer, sum, sum),
            .init(.addi, inner, 1, inner), .init(.gtrr, inner, target, flag), .init(.addr, ip, flag, ip),
            .init(.seti, start + 1, program[start + 10].b, ip), .init(.addi, outer, 1, outer),
            .init(.gtrr, outer, target, flag), .init(.addr, flag, ip, ip),
            .init(.seti, start, program[start + 14].b, ip)
        ]
        guard program[(start + 2)...(start + 14)].elementsEqual(expected) else { return nil }
    }
}
