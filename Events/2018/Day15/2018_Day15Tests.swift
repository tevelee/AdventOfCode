import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day15

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        private let example: Input = """
        #######
        #.G...#
        #...EG#
        #.#.#G#
        #..G#E#
        #.....#
        #######
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 27_730)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 4988)
        }

        @Test
        func elvesWinInThirtySevenRounds() throws {
            let problem = try CurrentPuzzle("""
            #######
            #G..#E#
            #E#E.E#
            #G.##.#
            #...#E#
            #...E.#
            #######
            """)
            #expect(problem.solvePart1() == 36_334)
        }

        private let fourAttackPower: Input = """
        #######
        #E..EG#
        #.#G.E#
        #E.##E#
        #G..#.#
        #..E#.#
        #######
        """

        @Test
        func elvesWinInFortySixRounds() throws {
            let problem = try CurrentPuzzle(fourAttackPower)
            #expect(problem.solvePart1() == 39_514)
        }

        @Test
        func elvesNeedFourAttackPower() throws {
            let problem = try CurrentPuzzle(fourAttackPower)
            #expect(problem.solvePart2() == 31_284)
        }

        private let fifteenAttackPower: Input = """
        #######
        #E.G#.#
        #.#G..#
        #G.#.G#
        #G..#.#
        #...E.#
        #######
        """

        @Test
        func goblinsWinInThirtyFiveRounds() throws {
            let problem = try CurrentPuzzle(fifteenAttackPower)
            #expect(problem.solvePart1() == 27_755)
        }

        @Test
        func elvesNeedFifteenAttackPower() throws {
            let problem = try CurrentPuzzle(fifteenAttackPower)
            #expect(problem.solvePart2() == 3478)
        }

        private let twelveAttackPower: Input = """
        #######
        #.E...#
        #.#..G#
        #.###.#
        #E#G#G#
        #...#G#
        #######
        """

        @Test
        func goblinsWinInFiftyFourRounds() throws {
            let problem = try CurrentPuzzle(twelveAttackPower)
            #expect(problem.solvePart1() == 28_944)
        }

        @Test
        func elvesNeedTwelveAttackPower() throws {
            let problem = try CurrentPuzzle(twelveAttackPower)
            #expect(problem.solvePart2() == 6474)
        }

        private let loneElf: Input = """
        #########
        #G......#
        #.E.#...#
        #..##..G#
        #...##..#
        #...#...#
        #.G...G.#
        #.....G.#
        #########
        """

        @Test
        func goblinsWinInTwentyRounds() throws {
            let problem = try CurrentPuzzle(loneElf)
            #expect(problem.solvePart1() == 18_740)
        }

        @Test
        func loneElfSurvives() throws {
            let problem = try CurrentPuzzle(loneElf)
            #expect(problem.solvePart2() == 1140)
        }

        @Test
        func choosesDestinationInReadingOrder() throws {
            let problem = try CurrentPuzzle("""
            #######
            #E..G.#
            #...#.#
            #.G.#G#
            #######
            """)
            #expect(problem.mapAfterTurn(x: 1, y: 1) == """
            #######
            #.E.G.#
            #...#.#
            #.G.#G#
            #######
            """)
        }

        @Test
        func choosesFirstStepInReadingOrder() throws {
            let problem = try CurrentPuzzle("""
            #######
            #.E...#
            #.....#
            #...G.#
            #######
            """)
            #expect(problem.mapAfterTurn(x: 2, y: 1) == """
            #######
            #..E..#
            #.....#
            #...G.#
            #######
            """)
        }

        @Test
        func movementAcrossThreeRounds() throws {
            let problem = try CurrentPuzzle("""
            #########
            #G..G..G#
            #.......#
            #.......#
            #G..E..G#
            #.......#
            #.......#
            #G..G..G#
            #########
            """)
            #expect(problem.mapAfterRounds(1) == """
            #########
            #.G...G.#
            #...G...#
            #...E..G#
            #.G.....#
            #.......#
            #G..G..G#
            #.......#
            #########
            """)
            #expect(problem.mapAfterRounds(2) == """
            #########
            #..G.G..#
            #...G...#
            #.G.E.G.#
            #.......#
            #G..G..G#
            #.......#
            #.......#
            #########
            """)
            #expect(problem.mapAfterRounds(3) == """
            #########
            #.......#
            #..GGG..#
            #..GEG..#
            #G..G...#
            #......G#
            #.......#
            #.......#
            #########
            """)
        }

        @Test
        func attacksWeakestAdjacentGoblinInReadingOrder() throws {
            let problem = try CurrentPuzzle("""
            G....
            ..G..
            ..EG.
            ..G..
            ...G.
            """)
            #expect(problem.mapAfterTurn(x: 2, y: 2, hitPointsInReadingOrder: [9, 4, 200, 2, 2, 1]) == """
            G....
            ..G..
            ..E..
            ..G..
            ...G.
            """)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 269_430)
            #expect(problem.solvePart2() == 55_160)
        }
    }
}
