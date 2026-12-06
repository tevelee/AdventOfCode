import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day22

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day22 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("""
            Hit Points: 13
            Damage: 8
            """)
            #expect(problem.solvePart1(hitPoints: 10, mana: 250) == 226)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("""
            Hit Points: 14
            Damage: 8
            """)
            #expect(problem.solvePart1(hitPoints: 10, mana: 250) == 641)
        }

        @Test
        func part2_oneMagicMissile() throws {
            let problem = try CurrentPuzzle("Hit Points: 4\nDamage: 8")
            #expect(problem.solvePart2() == 53)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(hitPoints: 50, mana: 500) == 1269)
            #expect(problem.solvePart2() == 1309)
        }
    }
}
