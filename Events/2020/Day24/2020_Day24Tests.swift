import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day24

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day24 {
        private let example: Input = """
        sesenwnenenewseeswwswswwnenewsewsw
        neeenesenwnwwswnenewnwwsewnenwseswesw
        seswneswswsenwwnwse
        nwnwneseeswswnenewneswwnewseswneseene
        swweswneswnenwsewnwneneseenw
        eesenwseswswnenwswnwnwsewwnwsene
        sewnenenenesenwsewnenwwwse
        wenwwweseeeweswwwnwwe
        wsweesenenewnwwnwsenewsenwwsesesenwne
        neeswseenwwswnwswswnw
        nenwswwsewswnenenewsenwsenwnesesenew
        enewnwewneswsewnwswenweswnenwsenwsw
        sweneswneswneneenwnewenewwneswswnese
        swwesenesewenwneswnwwneseswwne
        enesenwswwswneneswsenwnewswseenwsese
        wnwnesenesenenwwnenwsewesewsesesew
        nenewswnwewswnenesenwnesewesw
        eneswnwswnwsenenwnwnwwseeswneewsenese
        neswnwewnwnwseenwseesewsenwsweewe
        wseweeenwnesenwwwswnew
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 10)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2(days: 100) == 2208)
        }

        @Test
        func fourDirectionsResolveToThreeEast() async throws {
            let problem = CurrentPuzzle("esenee\neee")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func southeastOfReference() async throws {
            let problem = CurrentPuzzle("esew\nse")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func returnsToReference() async throws {
            let problem = CurrentPuzzle("nwwswee\new")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func dailyBlackTileCounts() async throws {
            let problem = CurrentPuzzle(example)
            let days = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
            var counts: [Int] = []
            for day in days {
                try await counts.append(problem.solvePart2(days: day))
            }
            #expect(counts == [15, 12, 25, 14, 23, 28, 41, 37, 49, 37, 132, 259, 406, 566, 788, 1106, 1373, 1844, 2208])
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 512)
            #expect(try await problem.solvePart2(days: 100) == 4120)
        }
    }
}
