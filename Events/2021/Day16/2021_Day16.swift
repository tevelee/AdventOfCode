import Utils

public final class AoC_2021_Day16 {
    private let packet: Packet

    public init(_ input: Input) throws {
        packet = try Packet(transmission: input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        do {
            packet = try Packet(transmission: input)
        } catch {
            preconditionFailure("Invalid packet transmission: \(error)")
        }
    }

    public func solvePart1() -> Int {
        packet.versionSum
    }

    public func solvePart2() -> Int {
        packet.value
    }
}

private enum Packet {
    case literal(version: Int, value: Int)
    case operation(version: Int, Operator, subpackets: [Packet])

    enum Operator: Int {
        case sum = 0, product, minimum, maximum
        case greaterThan = 5, lessThan, equalTo
    }

    var versionSum: Int {
        switch self {
        case let .literal(version, _): version
        case let .operation(version, _, subpackets): version + subpackets.sum(of: \.versionSum)
        }
    }

    var value: Int {
        switch self {
        case let .literal(_, value): value
        case let .operation(_, .sum, packets): packets.sum(of: \.value)
        case let .operation(_, .product, packets): packets.product(of: \.value)
        case let .operation(_, .minimum, packets): packets.minValue(of: \.value) ?? 0
        case let .operation(_, .maximum, packets): packets.maxValue(of: \.value) ?? 0
        case let .operation(_, .greaterThan, packets): packets[0].value > packets[1].value ? 1 : 0
        case let .operation(_, .lessThan, packets): packets[0].value < packets[1].value ? 1 : 0
        case let .operation(_, .equalTo, packets): packets[0].value == packets[1].value ? 1 : 0
        }
    }

    init(transmission: String) throws(ParseError) {
        let binary = transmission.compactMap(\.hexDigitValue).map { digit in
            let bits = String(digit, radix: 2)
            return String(repeating: "0", count: 4 - bits.count) + bits
        }.joined()
        var bits = binary[...]
        try self.init(reading: &bits)
    }

    private init(reading bits: inout Substring) throws(ParseError) {
        let version = try bits.readInteger(3)
        let typeID = try bits.readInteger(3)
        guard let operation = Operator(rawValue: typeID) else {
            // Type 4 is a literal: the first bit of each group says whether another group follows.
            var digits = ""
            var hasNextGroup: Bool
            repeat {
                hasNextGroup = try bits.read(1) == "1"
                digits += try bits.read(4)
            } while hasNextGroup
            guard let value = Int(digits, radix: 2) else { throw ParseError("Literal exceeds Int") }
            self = .literal(version: version, value: value)
            return
        }

        var subpackets: [Packet] = []
        if try bits.read(1) == "0" {
            let bitCount = try bits.readInteger(15)
            var body = try bits.read(bitCount)
            while !body.isEmpty {
                subpackets.append(try Packet(reading: &body))
            }
        } else {
            let packetCount = try bits.readInteger(11)
            for _ in 0..<packetCount {
                subpackets.append(try Packet(reading: &bits))
            }
        }
        switch operation {
        case .greaterThan, .lessThan, .equalTo:
            guard subpackets.count == 2 else { throw ParseError("Comparison requires two operands") }
        default: break
        }
        self = .operation(version: version, operation, subpackets: subpackets)
    }
}

private extension Substring {
    mutating func read(_ count: Int) throws(ParseError) -> Substring {
        guard let end = index(startIndex, offsetBy: count, limitedBy: endIndex) else {
            throw ParseError("Incomplete packet")
        }
        let prefix = self[..<end]
        self = self[end...]
        return prefix
    }

    mutating func readInteger(_ count: Int) throws(ParseError) -> Int {
        // Header fields are at most 15 binary digits.
        Int(try read(count), radix: 2)!
    }
}
