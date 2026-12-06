import AoC_2025
import Testing

private typealias CurrentPuzzle = AoC_2025_Day12

extension Year2025 {
    struct Day12 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            0:
            ###
            ##.
            ##.

            1:
            ###
            ##.
            .##

            2:
            .##
            ###
            ##.

            3:
            ##.
            ###
            ##.

            4:
            ###
            #..
            ###

            5:
            ###
            .#.
            ###

            4x4: 0 0 0 0 2 0
            12x5: 1 0 1 0 2 2
            12x5: 1 0 1 0 3 2
            """)
            // The part one statement shows packings for the 4×4 and first 12×5 regions.
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_shapeCanRotateIntoANarrowRegion() throws {
            let problem = try CurrentPuzzle("""
            0:
            ###
            ...
            ...

            1x3: 1
            2x2: 1
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 541)
        }
    }
}
