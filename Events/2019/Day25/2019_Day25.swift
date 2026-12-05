import Utils

public final class AoC_2019_Day25 {
    private let program: [Int]
    public convenience init(_ input: Input) throws { try self.init(program: input.wholeInput.integers) }
    package init(program: [Int]) { self.program = program }

    package func transcript(after commands: [String]) -> String {
        var computer = IntcodeComputer(program)
        let output = computer.send(commands.map { $0 + "\n" }.joined())
        return String(decoding: output.compactMap(UInt8.init(exactly:)), as: UTF8.self)
    }

    private enum Direction: String {
        case north, east, west, south

        var back: Self {
            switch self {
            case .north: .south
            case .east: .west
            case .west: .east
            case .south: .north
            }
        }
    }

    private struct Room {
        let name: String
        var exits: [Direction] = []
        var items: [String] = []

        init?(_ transcript: String) {
            let lines = Array(transcript.lines)
            guard let titleIndex = lines.lastIndex(where: { $0.hasPrefix("== ") }) else { return nil }
            name = String(lines[titleIndex].dropFirst(3).dropLast(3))
            var listingItems = false
            for line in lines.dropFirst(titleIndex + 1) {
                if line == "Items here:" { listingItems = true }
                else if line.hasPrefix("- ") {
                    let entry = String(line.dropFirst(2))
                    if listingItems { items.append(entry) }
                    else if let exit = Direction(rawValue: entry) { exits.append(exit) }
                }
            }
        }
    }

    private struct Explorer {
        var computer: IntcodeComputer
        var visited: Set<String> = []
        var inventory: [String] = []
        var checkpointPath: [Direction] = []
        var pressureDoor: Direction?

        func password(in text: String) -> Int? {
            guard text.contains("keypad") else { return nil }
            return text.integers.last
        }

        mutating func command(_ text: String) -> String {
            String(decoding: computer.send(text + "\n").compactMap(UInt8.init(exactly:)), as: UTF8.self)
        }

        mutating func takeIfSafe(_ item: String) {
            var trial = computer
            guard trial.tryCommand("take " + item, instructionLimit: 50_000)?.contains("You take the \(item).") == true,
                  trial.tryCommand("drop " + item, instructionLimit: 50_000)?.contains("You drop the \(item).") == true else { return }
            _ = command("take " + item)
            inventory.append(item)
        }

        mutating func explore(_ room: Room, path: [Direction]) -> Int? {
            guard visited.insert(room.name).inserted else { return nil }
            for item in room.items { takeIfSafe(item) }
            for exit in room.exits where exit != path.last?.back {
                let report = command(exit.rawValue)
                if let code = password(in: report) { return code }
                if report.contains("Alert!") {
                    checkpointPath = path
                    pressureDoor = exit
                } else if let next = Room(report) {
                    if let code = explore(next, path: path + [exit]) { return code }
                    _ = command(exit.back.rawValue)
                }
            }
            return nil
        }

        mutating func crossCheckpoint() -> Int? {
            guard let door = pressureDoor else { return nil }
            for step in checkpointPath { _ = command(step.rawValue) }
            func tryInventory(_ computer: IntcodeComputer, from index: Int) -> Int? {
                var trial = computer
                if index == inventory.count {
                    let output = trial.send(door.rawValue + "\n")
                    return password(in: String(decoding: output.compactMap(UInt8.init(exactly:)), as: UTF8.self))
                }
                if let code = tryInventory(trial, from: index + 1) { return code }
                _ = trial.send("drop \(inventory[index])\n")
                return tryInventory(trial, from: index + 1)
            }
            return tryInventory(computer, from: 0)
        }
    }

    public func solvePart1() -> Int {
        var explorer = Explorer(computer: IntcodeComputer(program))
        let welcome = String(decoding: explorer.computer.run().compactMap(UInt8.init(exactly:)), as: UTF8.self)
        if let code = explorer.password(in: welcome) { return code }
        guard let start = Room(welcome) else { return 0 }
        return explorer.explore(start, path: []) ?? explorer.crossCheckpoint() ?? 0
    }
}
