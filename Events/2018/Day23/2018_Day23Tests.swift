import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day23

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            pos=<0,0,0>, r=4
            pos=<1,0,0>, r=1
            pos=<4,0,0>, r=3
            pos=<0,2,0>, r=1
            pos=<0,5,0>, r=3
            pos=<0,0,3>, r=1
            pos=<1,1,1>, r=1
            pos=<1,1,2>, r=1
            pos=<1,3,1>, r=1
            """)
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            pos=<10,12,12>, r=2
            pos=<12,14,12>, r=2
            pos=<16,12,12>, r=4
            pos=<14,14,14>, r=6
            pos=<50,50,50>, r=200
            pos=<10,10,10>, r=5
            """)
            #expect(problem.solvePart2() == 36)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 232)
            #expect(problem.solvePart2() == 82_010_396)
        }
    }
}
