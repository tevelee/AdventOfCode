import Foundation

public enum BlockLetters4x6 {
    private static let width = 4
    private static let height = 6
    private static let pitch = width + 1

    public static func read(_ count: Int, isLit: (_ column: Int, _ row: Int) -> Bool) -> String {
        decode(count) { column, row in isLit(column, row) ? "#" : "." }
    }

    public static func read(_ count: Int, from rows: [String]) -> String {
        guard rows.count == height else { return String(repeating: "?", count: count) }
        return decode(count) { column, row in rows[row][relativeIndex: column] ?? "?" }
    }

    private static func decode(_ count: Int, pixel: (Int, Int) -> Character) -> String {
        String((0..<count).map { letter in
            let firstColumn = letter * pitch
            let glyph = (0..<height).map { row in
                String((0..<width).map { offset in pixel(firstColumn + offset, row) })
            }.joined(separator: "\n")
            return characters4x6[glyph] ?? "?"
        })
    }
}

public let characters4x6: [String: Character] = [
    "A": """
        .##.
        #..#
        #..#
        ####
        #..#
        #..#
        """,

    "B": """
        ###.
        #..#
        ###.
        #..#
        #..#
        ###.
        """,

    "C": """
        .##.
        #..#
        #...
        #...
        #..#
        .##.
        """,

    "D": """
        ###.
        #..#
        #..#
        #..#
        #..#
        ###.
        """,

    "E": """
        ####
        #...
        ###.
        #...
        #...
        ####
        """,

    "F": """
        ####
        #...
        ###.
        #...
        #...
        #...
        """,

    "G": """
        .##.
        #..#
        #...
        #.##
        #..#
        .###
        """,

    "H": """
        #..#
        #..#
        ####
        #..#
        #..#
        #..#
        """,

    "I": """
        .#..
        .#..
        .#..
        .#..
        .#..
        .#..
        """,

    "J": """
        ...#
        ...#
        ...#
        ...#
        #..#
        .##.
        """,

    "K": """
        #..#
        #.#.
        ##..
        #.#.
        #.#.
        #..#
        """,

    "L": """
        #...
        #...
        #...
        #...
        #...
        ####
        """,

    "M": """
        #..#
        ####
        #..#
        #..#
        #..#
        #..#
        """,

    "N": """
        #..#
        ##.#
        ##.#
        #.##
        #.##
        #..#
        """,

    "O": """
        .##.
        #..#
        #..#
        #..#
        #..#
        .##.
        """,

    "P": """
        ###.
        #..#
        #..#
        ###.
        #...
        #...
        """,

    "Q": """
        .##.
        #..#
        #..#
        #..#
        #.##
        .###
        """,

    "R": """
        ###.
        #..#
        #..#
        ###.
        #.#.
        #..#
        """,

    "S": """
        .##.
        #..#
        .#..
        ..#.
        #..#
        .##.
        """,

    "T": """
        ####
        .#..
        .#..
        .#..
        .#..
        .#..
        """,

    "U": """
        #..#
        #..#
        #..#
        #..#
        #..#
        .##.
        """,

    "V": """
        #..#
        #..#
        #..#
        #..#
        .##.
        .##.
        """,

    "W": """
        #..#
        #..#
        #..#
        ####
        ####
        .##.
        """,

    "X": """
        #..#
        #..#
        .##.
        .##.
        #..#
        #..#
        """,

    "Y": """
        #..#
        #..#
        .##.
        .#..
        .#..
        .#..
        """,

    "Z": """
        ####
        ...#
        ..#.
        .#..
        #...
        ####
        """,

    ".": """
        ....
        ....
        ....
        ....
        ....
        #...
        """,

    "?": """
        .##.
        #..#
        ...#
        ..#.
        ....
        ..#.
        """,

    " ": """
        ....
        ....
        ....
        ....
        ....
        ....
        """,

    ].flipped.merging([
        """
        ..##
        ...#
        ...#
        ...#
        #..#
        .##.
        """: "J",
        """
        .###
        #...
        #...
        .##.
        ...#
        ###.
        """: "S",
    ]) { existing, _ in existing }
