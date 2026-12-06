import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day18

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day18 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            #########
            #b.A.@.a#
            #########
            """)
            #expect(problem.solvePart1() == 8)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            #######
            #a.#Cd#
            ##...##
            ##.@.##
            ##...##
            #cB#Ab#
            #######
            """)
            #expect(problem.solvePart2() == 8)
        }

        @Test
        func sixKeysInTwoCorridors() throws {
            let problem = try CurrentPuzzle("""
            ########################
            #f.D.E.e.C.b.A.@.a.B.c.#
            ######################.#
            #d.....................#
            ########################
            """)
            #expect(problem.solvePart1() == 86)
        }

        @Test
        func sevenKeys() throws {
            let problem = try CurrentPuzzle("""
            ########################
            #...............b.C.D.f#
            #.######################
            #.....@.a.B.c.d.A.e.F.g#
            ########################
            """)
            #expect(problem.solvePart1() == 132)
        }

        @Test
        func sixteenKeys() throws {
            let problem = try CurrentPuzzle("""
            #################
            #i.G..c...e..H.p#
            ########.########
            #j.A..b...f..D.o#
            ########@########
            #k.E..a...g..B.n#
            ########.########
            #l.F..d...h..C.m#
            #################
            """)
            #expect(problem.solvePart1() == 136)
        }

        @Test
        func nineKeys() throws {
            let problem = try CurrentPuzzle("""
            ########################
            #@..............ac.GI.b#
            ###d#e#f################
            ###A#B#C################
            ###g#h#i################
            ########################
            """)
            #expect(problem.solvePart1() == 81)
        }

        @Test
        func fourLongCorridors() throws {
            let problem = try CurrentPuzzle("""
            ###############
            #d.ABC.#.....a#
            ######...######
            ######.@.######
            ######...######
            #b.....#.....c#
            ###############
            """)
            #expect(problem.solvePart2() == 24)
        }

        @Test
        func interleavedDoors() throws {
            let problem = try CurrentPuzzle("""
            #############
            #DcBa.#.GhKl#
            #.###...#I###
            #e#d#.@.#j#k#
            ###C#...###J#
            #fEbA.#.FgHi#
            #############
            """)
            #expect(problem.solvePart2() == 32)
        }

        @Test
        func fifteenKeysAndFourRobots() throws {
            let problem = try CurrentPuzzle("""
            #############
            #g#f.D#..h#l#
            #F###e#E###.#
            #dCba...BcIJ#
            #####.@.#####
            #nK.L...G...#
            #M###N#H###.#
            #o#m..#i#jk.#
            #############
            """)
            #expect(problem.solvePart2() == 72)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 6162)
            #expect(problem.solvePart2() == 1556)
        }
    }
}
