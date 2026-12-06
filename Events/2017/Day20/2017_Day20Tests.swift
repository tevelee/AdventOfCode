import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day20

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day20 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            p=<3,0,0>, v=<2,0,0>, a=<-1,0,0>
            p=<4,0,0>, v=<0,0,0>, a=<-2,0,0>
            """)
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            p=<-6,0,0>, v=<3,0,0>, a=<0,0,0>
            p=<-4,0,0>, v=<2,0,0>, a=<0,0,0>
            p=<-2,0,0>, v=<1,0,0>, a=<0,0,0>
            p=<3,0,0>, v=<-1,0,0>, a=<0,0,0>
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 170)
            #expect(problem.solvePart2() == 571)
        }
    }
}
