import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day24

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day24 {
        private let example: Input = """
        Immune System:
        17 units each with 5390 hit points (weak to radiation, bludgeoning) with an attack that does 4507 fire damage at initiative 2
        989 units each with 1274 hit points (immune to fire; weak to bludgeoning, slashing) with an attack that does 25 slashing damage at initiative 3

        Infection:
        801 units each with 4706 hit points (weak to radiation) with an attack that does 116 bludgeoning damage at initiative 1
        4485 units each with 2961 hit points (immune to radiation; weak to fire, cold) with an attack that does 12 slashing damage at initiative 4
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 5216)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 51)
        }

        @Test
        func publishedBoostedArmy() throws {
            let problem = try CurrentPuzzle("""
            Immune System:
            17 units each with 5390 hit points (weak to radiation, bludgeoning) with an attack that does 6077 fire damage at initiative 2
            989 units each with 1274 hit points (immune to fire; weak to bludgeoning, slashing) with an attack that does 1595 slashing damage at initiative 3

            Infection:
            801 units each with 4706 hit points (weak to radiation) with an attack that does 116 bludgeoning damage at initiative 1
            4485 units each with 2961 hit points (immune to radiation; weak to fire, cold) with an attack that does 12 slashing damage at initiative 4
            """)
            #expect(problem.solvePart1() == 51)
        }

        @Test
        func exampleGroupDealsItsEffectivePower() throws {
            let problem = try CurrentPuzzle("""
            Immune System:
            18 units each with 729 hit points (weak to fire; immune to cold, slashing) with an attack that does 8 radiation damage at initiative 10

            Infection:
            1 units each with 144 hit points with an attack that does 13122 fire damage at initiative 1
            """)
            #expect(problem.solvePart1() == 18)
        }

        @Test
        func damageRemovesOnlyWholeUnits() throws {
            // The infection kills seven defenders. The surviving three attack next and win.
            let problem = try CurrentPuzzle("""
            Immune System:
            10 units each with 10 hit points with an attack that does 1 fire damage at initiative 1

            Infection:
            1 units each with 3 hit points with an attack that does 75 cold damage at initiative 2
            """)
            #expect(problem.solvePart1() == 3)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 17_738)
            #expect(problem.solvePart2() == 3057)
        }
    }
}
