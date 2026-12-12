import Utils

public final class AoC_2021_Day16: Puzzle {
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
        let digits = ContiguousArray(transmission.compactMap { $0.hexDigitValue.map(UInt8.init) })
        var bits = 0..<(digits.count * 4)
        self = try Self.decode(digits.span, bits: &bits)
    }

    private static func decode(_ digits: Span<UInt8>, bits: inout Range<Int>) throws(ParseError) -> Self {
        func read(_ width: Int) throws(ParseError) -> Int {
            try digits.integer(in: bits.take(width))
        }

        let version = try read(3)
        let typeID = try read(3)
        guard let operation = Operator(rawValue: typeID) else {
            var value = 0
            var hasNextGroup: Bool
            repeat {
                hasNextGroup = try read(1) == 1
                let digit = try read(4)
                guard value <= Int.max / 16 else { throw ParseError("Literal exceeds Int") }
                value = value * 16 + digit
            } while hasNextGroup
            return .literal(version: version, value: value)
        }

        var subpackets: [Packet] = []
        let lengthIsInBits = try read(1) == 0
        if lengthIsInBits {
            let bitCount = try read(15)
            var body = try bits.take(bitCount)
            while !body.isEmpty {
                try subpackets.append(decode(digits, bits: &body))
            }
        } else {
            let packetCount = try read(11)
            for _ in 0..<packetCount {
                try subpackets.append(decode(digits, bits: &bits))
            }
        }
        switch operation {
            case .greaterThan, .lessThan, .equalTo:
                guard subpackets.count == 2 else { throw ParseError("Comparison requires two operands") }
            default: break
        }
        return .operation(version: version, operation, subpackets: subpackets)
    }
}

private extension Range<Int> {
    mutating func take(_ width: Int) throws(ParseError) -> Self {
        guard width <= count else { throw ParseError("Incomplete packet") }
        let field = lowerBound..<(lowerBound + width)
        self = field.upperBound..<upperBound
        return field
    }
}

private extension Span<UInt8> {
    func integer(in bits: Range<Int>) -> Int {
        bits.reduce(0) { value, bit in
            let digit = self[bit / 4]
            let shift = 3 - bit % 4
            return value * 2 + Int((digit >> shift) & 1)
        }
    }
}
