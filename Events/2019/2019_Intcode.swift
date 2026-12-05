import Collections

/// Execution stops at the next observable event. Copying a computer snapshots its memory and input.
struct IntcodeComputer {
    enum Event: Equatable {
        case output(Int), needsInput, halted
    }

    private(set) var memory: [Int]
    var input: Deque<Int>
    private var pointer = 0
    private var relativeBase = 0

    init(_ program: [Int], input: [Int] = []) {
        memory = program
        self.input = Deque(input)
    }

    subscript(address: Int) -> Int {
        get { address < memory.count ? memory[address] : 0 }
        set {
            if address >= memory.count {
                memory.append(contentsOf: repeatElement(0, count: address + 1 - memory.count))
            }
            memory[address] = newValue
        }
    }

    private func address(_ offset: Int, mode: Int) -> Int {
        let parameter = self[pointer + offset]
        switch mode {
        case 0: return parameter
        case 1: return pointer + offset
        case 2: return relativeBase + parameter
        default: preconditionFailure("Invalid Intcode parameter mode \(mode)")
        }
    }

    mutating func nextEvent() -> Event {
        nextEvent(while: { true })!
    }

    private mutating func nextEvent(while canExecute: () -> Bool) -> Event? {
        while canExecute() {
            let instruction = self[pointer]
            let first = address(1, mode: instruction / 100 % 10)
            switch instruction % 100 {
            case 1, 2, 7, 8:
                let second = address(2, mode: instruction / 1000 % 10)
                let destination = address(3, mode: instruction / 10000 % 10)
                let a = self[first], b = self[second]
                self[destination] = switch instruction % 100 {
                case 1: a + b
                case 2: a * b
                case 7: a < b ? 1 : 0
                default: a == b ? 1 : 0
                }
                pointer += 4
            case 3:
                guard let value = input.popFirst() else { return .needsInput }
                self[first] = value
                pointer += 2
            case 4:
                let value = self[first]
                pointer += 2
                return .output(value)
            case 5, 6:
                let target = address(2, mode: instruction / 1000 % 10)
                let jump = instruction % 100 == 5 ? self[first] != 0 : self[first] == 0
                pointer = jump ? self[target] : pointer + 3
            case 9:
                relativeBase += self[first]
                pointer += 2
            case 99: return .halted
            default: preconditionFailure("Invalid Intcode instruction \(instruction) at \(pointer)")
            }
        }
        return nil
    }

    mutating func run() -> [Int] {
        var output: [Int] = []
        while case .output(let value) = nextEvent() { output.append(value) }
        return output
    }

    mutating func send(_ text: String) -> [Int] {
        input.append(contentsOf: text.utf8.map(Int.init))
        return run()
    }

    /// Explore an unknown interaction on a snapshot, including programs that never yield.
    mutating func tryCommand(_ command: String, instructionLimit: Int) -> String? {
        input.append(contentsOf: (command + "\n").utf8.map(Int.init))
        var remaining = instructionLimit
        var bytes: [UInt8] = []
        while let event = nextEvent(while: {
            guard remaining > 0 else { return false }
            remaining -= 1
            return true
        }) {
            switch event {
            case .output(let value):
                if let byte = UInt8(exactly: value) { bytes.append(byte) }
            case .halted, .needsInput: return String(decoding: bytes, as: UTF8.self)
            }
        }
        return nil
    }
}
