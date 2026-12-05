import Utils

public final class AoC_2018_Day16 {
    private struct Sample {
        let before, instruction, after: [Int]
        var matches: Set<ElfOpcode> {
            Set(ElfOpcode.allCases.filter { opcode in
                var registers = before
                return ElfInstruction(opcode, instruction[1], instruction[2], instruction[3]).apply(to: &registers)
                    && registers == after
            })
        }
    }

    private let samples: [Sample]
    private let program: [[Int]]

    public init(_ input: Input) throws {
        var lines = Array(try input.wholeInput.lines)[...], samples: [Sample] = []
        while lines.first?.hasPrefix("Before:") == true {
            guard let before = lines.popFirst(), let instruction = lines.popFirst(), let after = lines.popFirst(),
                  instruction.integers.count == 4 else { throw ParseError() }
            samples.append(Sample(before: before.integers, instruction: instruction.integers, after: after.integers))
        }
        self.samples = samples
        program = lines.map(\.integers)
    }

    public func solvePart1() -> Int { samples.count { $0.matches.count >= 3 } }

    public func solvePart2() -> Int {
        var candidates: [Int: Set<ElfOpcode>] = [:]
        for sample in samples {
            candidates[sample.instruction[0], default: Set(ElfOpcode.allCases)].formIntersection(sample.matches)
        }
        func identify(_ pending: [Int: Set<ElfOpcode>], assigned: [Int: ElfOpcode]) -> [Int: ElfOpcode]? {
            guard let (number, options) = pending.min(by: { $0.value.count < $1.value.count }) else { return assigned }
            for opcode in options {
                var rest = pending
                rest[number] = nil
                let reduced = rest.mapValues { $0.subtracting([opcode]) }
                if let solution = identify(reduced, assigned: assigned.merging([number: opcode]) { _, new in new }) {
                    return solution
                }
            }
            return nil
        }
        guard let opcodes = identify(candidates, assigned: [:]) else { return 0 }
        var registers = [0, 0, 0, 0]
        for line in program {
            guard let opcode = opcodes[line[0]], ElfInstruction(opcode, line[1], line[2], line[3]).apply(to: &registers) else { return 0 }
        }
        return registers[0]
    }
}

enum ElfOpcode: String, CaseIterable {
    case addr, addi, mulr, muli, banr, bani, borr, bori, setr, seti
    case gtir, gtri, gtrr, eqir, eqri, eqrr
}

struct ElfInstruction: Equatable {
    let opcode: ElfOpcode, a, b, c: Int

    init(_ opcode: ElfOpcode, _ a: Int, _ b: Int, _ c: Int) {
        self.opcode = opcode
        self.a = a
        self.b = b
        self.c = c
    }

    @discardableResult
    func apply(to registers: inout [Int]) -> Bool {
        guard registers.indices.contains(c) else { return false }
        let lhs: Int
        switch opcode {
        case .seti, .gtir, .eqir: lhs = a
        default:
            guard registers.indices.contains(a) else { return false }
            lhs = registers[a]
        }
        let rhs: Int
        switch opcode {
        case .addr, .mulr, .banr, .borr, .gtir, .gtrr, .eqir, .eqrr:
            guard registers.indices.contains(b) else { return false }
            rhs = registers[b]
        default: rhs = b
        }
        registers[c] = switch opcode {
        case .addr, .addi: lhs + rhs
        case .mulr, .muli: lhs * rhs
        case .banr, .bani: lhs & rhs
        case .borr, .bori: lhs | rhs
        case .setr, .seti: lhs
        case .gtir, .gtri, .gtrr: lhs > rhs ? 1 : 0
        case .eqir, .eqri, .eqrr: lhs == rhs ? 1 : 0
        }
        return true
    }
}

struct ElfDevice {
    let ipRegister: Int, program: [ElfInstruction]
    var registers = Array(repeating: 0, count: 6)
    var pointer = 0

    init(_ input: Input) throws {
        var lines = Array(try input.wholeInput.lines)[...]
        guard let ip = lines.popFirst()?.integers.first, registers.indices.contains(ip) else { throw ParseError() }
        ipRegister = ip
        program = try lines.map { line in
            guard let name = line.words.first, let opcode = ElfOpcode(rawValue: name) else { throw ParseError() }
            let (a, b, c) = try line.integers.elements()
            return ElfInstruction(opcode, a, b, c)
        }
    }

    @discardableResult
    mutating func step() -> Bool {
        guard program.indices.contains(pointer) else { return false }
        registers[ipRegister] = pointer
        guard program[pointer].apply(to: &registers) else { return false }
        pointer = registers[ipRegister] + 1
        return true
    }
}
