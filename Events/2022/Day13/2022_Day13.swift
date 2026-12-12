import Foundation
import Utils

public final class AoC_2022_Day13: Puzzle {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    private var packets: some AsyncSequence<Packet, any Error> {
        let decoder = JSONDecoder()
        return input.lines.map { line in
            try decoder.decode(Packet.self, from: Data(line.utf8))
        }
    }

    public func solvePart1() async throws -> Int {
        var sum = 0
        for try await (index, pair) in packets.chunks(ofCount: 2).enumerated() {
            let (left, right) = try pair.elements()
            if left.comesBeforeOrTies(right) {
                sum += index + 1
            }
        }
        return sum
    }

    public func solvePart2() async throws -> Int {
        let first = Packet.list([.list([.integer(2)])])
        let second = Packet.list([.list([.integer(6)])])
        // The dividers are appended after the input. Count the packets that
        // sort before each divider, including ties in their original order.
        var firstPosition = 1
        var secondPosition = 2
        for try await packet in packets {
            if packet.comesBeforeOrTies(first) { firstPosition += 1 }
            if packet.comesBeforeOrTies(second) { secondPosition += 1 }
        }
        return firstPosition * secondPosition
    }
}

private enum Packet: Decodable {
    case integer(Int)
    case list([Packet])

    init(from decoder: Decoder) throws {
        if var items = try? decoder.unkeyedContainer() {
            var packets: [Packet] = []
            while !items.isAtEnd { try packets.append(items.decode(Packet.self)) }
            self = .list(packets)
        } else {
            self = try .integer(decoder.singleValueContainer().decode(Int.self))
        }
    }

    func comesBeforeOrTies(_ other: Packet) -> Bool {
        compared(to: other) != .orderedDescending
    }

    private func compared(to other: Packet) -> ComparisonResult {
        switch (self, other) {
            case let (.integer(left), .integer(right)):
                if left == right { return .orderedSame }
                return left < right ? .orderedAscending : .orderedDescending
            case (.integer, .list):
                return Packet.list([self]).compared(to: other)
            case (.list, .integer):
                return compared(to: .list([other]))
            case let (.list(left), .list(right)):
                for (a, b) in zip(left, right) {
                    let order = a.compared(to: b)
                    if order != .orderedSame { return order }
                }
                if left.count == right.count { return .orderedSame }
                return left.count < right.count ? .orderedAscending : .orderedDescending
        }
    }
}
