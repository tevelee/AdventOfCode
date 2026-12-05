import Testing
import Utils

private struct BlockLettersTests {
    @Test
    func screenRowsAndLitDotsDecodeTheSameMessage() {
        let rows = [
            ".##..###..####",
            "#..#.#..#.####",
            "#..#.###..####",
            "####.#..#.####",
            "#..#.#..#.####",
            "#..#.###..####",
        ]
        struct Dot: Hashable { let x, y: Int }
        var dots: Set<Dot> = []
        for (y, row) in rows.enumerated() {
            for (x, pixel) in row.enumerated() where pixel == "#" {
                dots.insert(Dot(x: x, y: y))
            }
        }
        #expect(BlockLetters4x6.read(3, from: rows) == "AB?")
        #expect(BlockLetters4x6.read(3) { x, y in dots.contains(Dot(x: x, y: y)) } == "AB?")
    }

    @Test
    func spaceImageYUsesAllFiveColumns() {
        let rows = ["#...#", "#...#", ".#.#.", "..#..", "..#..", "..#.."]
        #expect(BlockLetters4x6.read(1, from: rows) == "Y")
    }

    @Test
    func aBlankGlyphIsASpaceAndAMissingGlyphIsUnknown() {
        let rows = Array(repeating: "....", count: 6)
        #expect(BlockLetters4x6.read(2, from: rows) == " ?")
        #expect(BlockLetters4x6.read(2, from: []) == "??")
    }
}
