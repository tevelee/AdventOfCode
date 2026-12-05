import Utils

public final class AoC_2020_Day16 {
    private struct Field {
        let name: String
        let ranges: [ClosedRange<Int>]
        func accepts(_ value: Int) -> Bool { ranges.contains { $0.contains(value) } }

        init(_ line: String) throws {
            let (name, specification) = try line.split(separator: ": ").elements()
            self.name = String(name)
            ranges = try specification.split(separator: " or ").map { range in
                let (lower, upper) = try range.split(separator: "-").elements()
                guard let lower = Int(lower), let upper = Int(upper), lower <= upper else { throw ParseError(line) }
                return lower...upper
            }
        }
    }

    private let fields: [Field]
    private let ticket: [Int]
    private let nearby: [[Int]]

    public init(_ input: Input) throws {
        let (rules, own, nearby) = try input.wholeInput.paragraphs.elements()
        fields = try rules.map(Field.init)
        guard let values = own.dropFirst().first else { throw ParseError("Missing ticket") }
        ticket = values.integers
        self.nearby = nearby.dropFirst().map(\.integers)
        guard self.nearby.allSatisfy({ $0.count == ticket.count }), fields.count == ticket.count else {
            throw ParseError("Inconsistent ticket width")
        }
    }

    private func isValid(_ value: Int) -> Bool { fields.contains { $0.accepts(value) } }

    public func solvePart1() -> Int {
        nearby.joined().filter { !isValid($0) }.sum()
    }

    public func solvePart2(fieldPrefix: String) -> Int {
        let validTickets = [ticket] + nearby.filter { $0.allSatisfy(isValid) }
        let candidates = Dictionary(uniqueKeysWithValues: fields.map { field in
            (field.name, Set(ticket.indices.filter { index in validTickets.allSatisfy { field.accepts($0[index]) } }))
        })
        guard let columns = candidates.uniqueAssignment() else { return 0 }
        return columns.filter { $0.key.hasPrefix(fieldPrefix) }.product { ticket[$0.value] }
    }
}
