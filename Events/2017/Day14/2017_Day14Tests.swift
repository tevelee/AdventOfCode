import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day14

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day14 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("flqrgnkx")
            #expect(problem.solvePart1() == 8108)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("flqrgnkx")
            #expect(problem.solvePart2() == 1242)
        }

        @Test
        func topLeftCornerOfDisk() throws {
            let problem = try CurrentPuzzle("flqrgnkx")
            let corner = (0..<8).map { String(problem.usedSquares(row: $0).prefix(8)) }
            #expect(corner == [
                "##.#.#..", ".#.#.#.#", "....#.#.", "#.#.##.#",
                ".##.#...", "##..#..#", ".#...#..", "##.#.##.",
            ])
        }

        @Test
        func nineRegionsInTopLeftCorner() throws {
            let problem = try CurrentPuzzle("flqrgnkx")
            let seeds: [SIMD2<Int>] = [
                .init(0, 0), .init(3, 0), .init(5, 0), .init(7, 1), .init(4, 2),
                .init(6, 2), .init(0, 3), .init(2, 3), .init(7, 3),
            ]
            let regions = seeds.map { problem.region(containing: $0) }
            let rows = (0..<8).map { y in
                (0..<8).map { x in
                    regions.firstIndex { $0.contains(.init(x, y)) }.map { String($0 + 1) } ?? "."
                }.joined()
            }
            #expect(rows == ["11.2.3..", ".1.2.3.4", "....5.6.", "7.8.55.9", ".88.5...", "88..5..8", ".8...8..", "88.8.88."])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 8148)
            #expect(problem.solvePart2() == 1180)
        }
    }
}
