private import Collections
import Graphs
import Utils

public final class AoC_2023_Day20 {
    private let network: PulseNetwork

    public init(_ input: Input) throws {
        network = try PulseNetwork(input.wholeInput)
    }

    public func solvePart1() -> Int {
        var memory = PulseMemory()
        var low = 0, high = 0
        for _ in 0..<1000 {
            network.pressButton(memory: &memory) { delivery in
                switch delivery.pulse {
                case .low: low += 1
                case .high: high += 1
                }
            }
        }
        return low * high
    }

    public func solvePart2() -> Int {
        network.firstLowPulse(to: "rx")
    }
}

private enum Pulse { case low, high }

private struct Delivery {
    let sender: String
    let pulse: Pulse
    let destination: String
}

private struct PulseMemory: Hashable {
    var onFlipFlops: Set<String> = []
    var highInputs: [String: Set<String>] = [:]

    mutating func receive(_ delivery: Delivery, at module: PulseNetwork.Module) -> Pulse? {
        let name = delivery.destination
        switch module.kind {
        case .broadcaster:
            return delivery.pulse
        case .flipFlop:
            guard delivery.pulse == .low else { return nil }
            if onFlipFlops.remove(name) != nil { return .low }
            onFlipFlops.insert(name)
            return .high
        case .conjunction:
            switch delivery.pulse {
            case .high: highInputs[name, default: []].insert(delivery.sender)
            case .low:
                highInputs[name]?.remove(delivery.sender)
                if highInputs[name]?.isEmpty == true { highInputs[name] = nil }
            }
            return highInputs[name, default: []].count == module.inputs.count ? .low : .high
        }
    }

    mutating func include(_ independentBranch: Self) {
        onFlipFlops.formUnion(independentBranch.onFlipFlops)
        highInputs.merge(independentBranch.highInputs) { $0.union($1) }
    }
}

private struct PulseNetwork {
    struct Module {
        enum Kind { case broadcaster, flipFlop, conjunction }
        let kind: Kind
        let outputs: [String]
        var inputs: Set<String> = []
    }

    private let modules: [String: Module]

    init(_ text: String) throws {
        var modules: [String: Module] = [:]
        for line in text.lines {
            let (label, destinations) = try line.split(separator: " -> ").elements()
            let kind: Module.Kind = switch label.first {
            case "%": .flipFlop
            case "&": .conjunction
            default: .broadcaster
            }
            let name = kind == .broadcaster ? String(label) : String(label.dropFirst())
            modules[name] = Module(kind: kind, outputs: destinations.split(separator: ", ").map(String.init))
        }
        for (name, module) in modules {
            for destination in module.outputs {
                modules[destination]?.inputs.insert(name)
            }
        }
        self.modules = modules
    }

    private init(modules: [String: Module]) {
        self.modules = modules
    }

    func pressButton(memory: inout PulseMemory, observe: (Delivery) -> Void) {
        var queue: Deque = [Delivery(sender: "button", pulse: .low, destination: "broadcaster")]
        while let delivery = queue.popFirst() {
            observe(delivery)
            guard let module = modules[delivery.destination],
                  let pulse = memory.receive(delivery, at: module) else { continue }
            for output in module.outputs {
                queue.append(Delivery(sender: delivery.destination, pulse: pulse, destination: output))
            }
        }
    }

    private func deliversLow(to receiver: String, memory: inout PulseMemory) -> Bool {
        var received = false
        pressButton(memory: &memory) { delivery in
            if delivery.destination == receiver && delivery.pulse == .low { received = true }
        }
        return received
    }

    func firstLowPulse(to receiver: String) -> Int {
        let senders = modules.compactMap { name, module in module.outputs.contains(receiver) ? name : nil }
        guard !senders.isEmpty else { return 0 }
        if senders.count == 1, let answer = firstLowFromIndependentCounters(gate: senders[0], receiver: receiver) {
            return answer
        }

        var memory = PulseMemory()
        var visited: Set<PulseMemory> = []
        var press = 0
        while visited.insert(memory).inserted {
            press += 1
            if deliversLow(to: receiver, memory: &memory) { return press }
        }
        return 0 // The entire machine repeated without delivering low.
    }

    private struct CounterCycle {
        let start: Int
        let period: Int
        let memoryBeforeHigh: PulseMemory
    }

    // The live receiver has a single conjunction fed by independent counters. A low
    // delivery is possible only where all their high-pulse presses coincide.
    private func firstLowFromIndependentCounters(gate: String, receiver: String) -> Int? {
        guard let cycles = independentCounterCycles(feeding: gate) else { return nil }

        // Check the transient before using the repeating states.
        let transient = cycles.maxValue(of: \.start) ?? 0
        var memory = PulseMemory()
        for step in 0..<transient {
            if deliversLow(to: receiver, memory: &memory) { return step + 1 }
        }
        let interval = cycles.lowestCommonMultiple(of: \.period)
        let firstAlignment = (transient / interval + 1) * interval

        // Recreate that press and observe the actual FIFO delivery. All subsequent
        // alignments begin in the same relevant state, including the gate's low inputs.
        var aligned = PulseMemory()
        for cycle in cycles { aligned.include(cycle.memoryBeforeHigh) }
        return deliversLow(to: receiver, memory: &aligned) ? firstAlignment : 0
    }

    private func independentCounterCycles(feeding gate: String) -> [CounterCycle]? {
        guard let conjunction = modules[gate], conjunction.kind == .conjunction,
              !conjunction.inputs.isEmpty, !conjunction.inputs.contains("broadcaster"),
              modules["broadcaster"]?.inputs.isEmpty == true else { return nil }

        let upstream = LazyIncidenceGraph { (name: String) in modules[name]?.inputs ?? [] }
            .filterVertices { $0 != "broadcaster" }
        var claimedModules: Set<String> = []
        var cycles: [CounterCycle] = []
        for sender in conjunction.inputs {
            let counterModules = Set(upstream.traverse(from: sender, using: .bfs()).vertices)
            guard !counterModules.contains(gate), claimedModules.isDisjoint(with: counterModules) else { return nil }
            claimedModules.formUnion(counterModules)
            let branch = PulseNetwork(modules: modules.filter { $0.key == "broadcaster" || counterModules.contains($0.key) })
            guard let cycle = branch.counterCycle(from: sender, to: gate) else { return nil }
            cycles.append(cycle)
        }
        return cycles
    }

    private func counterCycle(from sender: String, to gate: String) -> CounterCycle? {
        var memory = PulseMemory()
        var seen: [PulseMemory: Int] = [:]
        var highPresses: [(press: Int, before: PulseMemory)] = []
        var press = 0
        while seen[memory] == nil {
            seen[memory] = press
            let before = memory
            press += 1
            var sentHigh = false
            var lastPulse: Pulse = .low
            pressButton(memory: &memory) { delivery in
                guard delivery.sender == sender, delivery.destination == gate else { return }
                if delivery.pulse == .high { sentHigh = true }
                lastPulse = delivery.pulse
            }
            // A gate retaining high between presses requires the general simulation.
            guard lastPulse == .low else { return nil }
            if sentHigh { highPresses.append((press, before)) }
        }
        let start = seen[memory]!
        let period = press - start
        let highs = highPresses.filter { $0.press > start }
        guard highs.count == 1, highs[0].press.isMultiple(of: period) else { return nil }
        return CounterCycle(start: start, period: period, memoryBeforeHigh: highs[0].before)
    }
}
