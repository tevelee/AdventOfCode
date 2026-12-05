import Collections
import Utils

public final class AoC_2019_Day23 {
    private let program: [Int]
    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    private struct Packet {
        let x, y: Int
    }

    private func monitorNetwork(untilRepeatedDelivery: Bool) -> Int {
        var network = (0..<50).map { IntcodeComputer(program, input: [$0]) }
        var fragments = Array(repeating: [Int](), count: network.count)
        var nat: Packet?
        var lastDelivery: Int?
        while true {
            var idle = true
            for address in network.indices {
                if network[address].input.isEmpty {
                    network[address].input.append(-1)
                } else {
                    idle = false
                }
                let output = fragments[address] + network[address].run()
                if !output.isEmpty { idle = false }
                let complete = output.count - output.count % 3
                fragments[address] = Array(output.dropFirst(complete))
                for i in stride(from: 0, to: complete, by: 3) {
                    let destination = output[i], packet = Packet(x: output[i + 1], y: output[i + 2])
                    if destination == 255 {
                        if !untilRepeatedDelivery { return packet.y }
                        nat = packet
                    } else {
                        network[destination].input.append(contentsOf: [packet.x, packet.y])
                    }
                }
            }
            if idle, let nat {
                if lastDelivery == nat.y { return nat.y }
                lastDelivery = nat.y
                network[0].input.append(contentsOf: [nat.x, nat.y])
            }
        }
    }

    public func solvePart1() -> Int { monitorNetwork(untilRepeatedDelivery: false) }
    public func solvePart2() -> Int { monitorNetwork(untilRepeatedDelivery: true) }
}
