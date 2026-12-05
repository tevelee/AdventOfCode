import Utils

public final class AoC_2016_Day4 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private struct Room {
        let name: Substring, sector: Int, checksum: Substring

        init(_ line: String) throws {
            guard let match = line.wholeMatch(of: /([a-z-]+)-(\d+)\[([a-z]+)\]/),
                  let sector = Int(match.2) else { throw ParseError(line) }
            name = match.1
            self.sector = sector
            checksum = match.3
        }

        var isReal: Bool {
            let frequencies = name.filter { $0 != "-" }.frequencies()
            let letters = frequencies.sorted { a, b in a.value == b.value ? a.key < b.key : a.value > b.value }
            return letters.prefix(5).map(\.key).elementsEqual(checksum)
        }

        var decryptedName: String {
            String(decoding: name.utf8.map { letter in
                letter == 45 ? 32 : UInt8((Int(letter - 97) + sector) % 26 + 97)
            }, as: UTF8.self)
        }
    }

    public func solvePart1() async throws -> Int {
        try await input.lines.map(Room.init).filter(\.isReal).sum(of: \.sector)
    }

    public func solvePart2(roomName: String) async throws -> Int {
        for try await room in input.lines.map(Room.init) where room.isReal && room.decryptedName == roomName {
            return room.sector
        }
        return 0
    }
}
