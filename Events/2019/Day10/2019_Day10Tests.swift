import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day10

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day10 {
        private let example: Input = """
        .#..##.###...#######
        ##.############..##.
        .#.######.########.#
        .###.#######.####.#.
        #####.##.#.##.###.##
        ..#####..#.#########
        ####################
        #.####....###.#.#.##
        ##.#################
        #####.##.###..####..
        ..######..##.#######
        ####.##.####...##..#
        .#####..#.######.###
        ##...#.##########...
        #.##########.#######
        .####.#.###.###.#.##
        ....##.##.###..#####
        .#.#.###########.###
        #.#.#.#####.####.###
        ###.##.####.##.#..##
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 210)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(vaporized: 200) == 802)
        }

        @Test
        func eightVisible() throws {
            let problem = try CurrentPuzzle("""
            .#..#
            .....
            #####
            ....#
            ...##
            """)
            #expect(problem.solvePart1() == 8)
        }

        @Test
        func thirtyThreeVisible() throws {
            let problem = try CurrentPuzzle("""
            ......#.#.
            #..#.#....
            ..#######.
            .#.#.###..
            .#..#.....
            ..#....#.#
            #..#....#.
            .##.#..###
            ##...#..#.
            .#....####
            """)
            #expect(problem.solvePart1() == 33)
        }

        @Test
        func thirtyFiveVisible() throws {
            let problem = try CurrentPuzzle("""
            #.#...#.#.
            .###....#.
            .#....#...
            ##.#.#.#.#
            ....#.#.#.
            .##..###.#
            ..#...##..
            ..##....##
            ......#...
            .####.###.
            """)
            #expect(problem.solvePart1() == 35)
        }

        @Test
        func fortyOneVisible() throws {
            let problem = try CurrentPuzzle("""
            .#..#..###
            ####.###.#
            ....###.#.
            ..###.##.#
            ##.##.#.#.
            ....###..#
            ..#.#..#.#
            #..#.#.###
            .##...##.#
            .....#.#..
            """)
            #expect(problem.solvePart1() == 41)
        }

        @Test
        func smallLaserRotations() throws {
            let problem = try CurrentPuzzle("""
            .#....#####...#..
            ##...##.#####..##
            ##...#...#.#####.
            ..#.....#...###..
            ..#.#.....#....##
            """)
            #expect((1...36).map { problem.solvePart2(vaporized: $0) } == [
                801, 900, 901, 1000, 902, 1101, 1201, 1102, 1501,
                1202, 1302, 1402, 1502, 1203, 1604, 1504, 1004, 404,
                204, 203, 2, 102, 1, 101, 502, 100, 501,
                601, 600, 700, 800, 1001, 1400, 1601, 1303, 1403,
            ])
        }

        @Test
        func largeLaserRotations() throws {
            let problem = try CurrentPuzzle(example)
            let ordinals = [1, 2, 3, 10, 20, 50, 100, 199, 200, 201, 299]
            #expect(ordinals.map { problem.solvePart2(vaporized: $0) } == [
                1112, 1201, 1202, 1208, 1600, 1609, 1016, 906, 802, 1009, 1101,
            ])
        }

        @Test
        func blockedLinesOfSight() throws {
            let problem = try CurrentPuzzle("""
            #.........
            ...#......
            ...#..#...
            .####....#
            ..#.#.#...
            .....#....
            ..###.#.##
            .......#..
            ....#...#.
            ...#..#..#
            """)
            #expect(problem.visible(from: .init(0, 0)) == [
                .init(3, 1), .init(3, 2), .init(1, 3), .init(2, 3), .init(3, 3), .init(4, 3), .init(2, 4),
            ])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 214)
            #expect(problem.solvePart2(vaporized: 200) == 502)
        }
    }
}
