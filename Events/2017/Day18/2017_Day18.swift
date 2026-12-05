import Collections
import Utils

public final class AoC_2017_Day18 {
    private let program: [Instruction]

    public init(_ input: Input) throws { program = try input.wholeInput.lines.map(Instruction.init) }

    public func solvePart1() -> Int {
        var machine = Machine(id: 0), sound = 0
        while program.indices.contains(machine.pointer) {
            let instruction = program[machine.pointer]
            switch instruction {
            case let .send(value): sound = machine.value(value); machine.pointer += 1
            case let .receive(register):
                if machine.registers[register, default: 0] != 0 { return sound }
                machine.pointer += 1
            default: machine.execute(instruction)
            }
        }
        return 0
    }

    public func solvePart2() -> Int {
        var first = Machine(id: 0), second = Machine(id: 1)
        repeat {
            let toSecond = first.run(untilBlockedIn: program)
            second.inbox.append(contentsOf: toSecond)
            let toFirst = second.run(untilBlockedIn: program)
            first.inbox.append(contentsOf: toFirst)
            if toFirst.isEmpty { return second.sent }
        } while true
    }
}

private enum Instruction {
    case send(String), receive(String), assign(String, String), add(String, String)
    case multiply(String, String), modulo(String, String), jump(String, String)

    init(_ line: String) throws {
        let words = line.words
        self = switch words[0] {
        case "snd": .send(words[1])
        case "rcv": .receive(words[1])
        case "set": .assign(words[1], words[2])
        case "add": .add(words[1], words[2])
        case "mul": .multiply(words[1], words[2])
        case "mod": .modulo(words[1], words[2])
        case "jgz": .jump(words[1], words[2])
        default: throw ParseError()
        }
    }
}

private struct Machine {
    var registers: [String: Int]
    var inbox: Deque<Int> = []
    var sent = 0, pointer = 0

    init(id: Int) { registers = ["p": id] }

    func value(_ operand: String) -> Int { Int(operand) ?? registers[operand, default: 0] }

    mutating func execute(_ instruction: Instruction) {
        switch instruction {
        case let .assign(x, y): registers[x] = value(y)
        case let .add(x, y): registers[x, default: 0] += value(y)
        case let .multiply(x, y): registers[x, default: 0] *= value(y)
        case let .modulo(x, y): registers[x, default: 0] %= value(y)
        case let .jump(x, y) where value(x) > 0: pointer += value(y); return
        default: break
        }
        pointer += 1
    }

    mutating func run(untilBlockedIn program: [Instruction]) -> [Int] {
        var output: [Int] = []
        while program.indices.contains(pointer) {
            let instruction = program[pointer]
            switch instruction {
            case let .send(x): output.append(value(x)); sent += 1; pointer += 1
            case let .receive(x):
                guard let next = inbox.popFirst() else { return output }
                registers[x] = next
                pointer += 1
            default: execute(instruction)
            }
        }
        return output
    }
}
