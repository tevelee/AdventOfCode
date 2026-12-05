import Collections
import Utils

public final class AoC_2016_Day17 {
    private let passcode: [UInt8]
    public init(_ input: Input) throws { passcode = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8) }

    private static let doors: [(letter: UInt8, dx: Int, dy: Int)] = [
        (UInt8(ascii: "U"), 0, -1), (UInt8(ascii: "D"), 0, 1),
        (UInt8(ascii: "L"), -1, 0), (UInt8(ascii: "R"), 1, 0)
    ]

    private func openDoors(x: Int, y: Int, path: [UInt8]) -> [(letter: UInt8, dx: Int, dy: Int)] {
        var digest = [UInt8](repeating: 0, count: 16)
        PuzzleMD5.hash(passcode + path, into: &digest)
        let nibbles = [digest[0] >> 4, digest[0] & 15, digest[1] >> 4, digest[1] & 15]
        return zip(Self.doors, nibbles).compactMap { door, nibble in
            nibble >= 11 && (0..<4).contains(x + door.dx) && (0..<4).contains(y + door.dy) ? door : nil
        }
    }

    package func availableMoves(after path: String) -> Set<Character> {
        var x = 0, y = 0
        for letter in path.utf8 {
            guard let door = Self.doors.first(where: { $0.letter == letter }) else { return [] }
            x += door.dx
            y += door.dy
        }
        return Set(openDoors(x: x, y: y, path: Array(path.utf8)).map { Character(UnicodeScalar($0.letter)) })
    }

    private lazy var routes: (shortest: String, longest: Int) = {
        var pending: Deque<(x: Int, y: Int, path: [UInt8])> = [(0, 0, [])]
        var shortest: [UInt8]?, longest = 0
        while let (x, y, path) = pending.popFirst() {
            if x == 3 && y == 3 {
                if shortest == nil { shortest = path }
                longest = path.count
                continue
            }
            for door in openDoors(x: x, y: y, path: path) {
                pending.append((x + door.dx, y + door.dy, path + [door.letter]))
            }
        }
        return (String(decoding: shortest ?? [], as: UTF8.self), longest)
    }()

    public func solvePart1() -> String { routes.shortest }
    public func solvePart2() -> Int { routes.longest }
}
