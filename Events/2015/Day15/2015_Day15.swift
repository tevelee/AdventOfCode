import Utils

public final class AoC_2015_Day15 {
    private let ingredients: [[Int]]

    public init(_ input: Input) throws {
        ingredients = try input.wholeInput.lines.map(\.integers)
        guard !ingredients.isEmpty, ingredients.allSatisfy({ $0.count == 5 }) else { throw ParseError() }
    }

    private func bestScore(calories: Int? = nil) -> Int {
        func bestRecipe(from ingredient: Int, remaining: Int, totals: [Int]) -> Int {
            let properties = ingredients[ingredient]
            func adding(_ teaspoons: Int) -> [Int] {
                zip(totals, properties).map { $0 + $1 * teaspoons }
            }
            if ingredient == ingredients.count - 1 {
                let recipe = adding(remaining)
                guard calories == nil || calories == recipe.last else { return 0 }
                return recipe.dropLast().product { max(0, $0) }
            }
            return (0...remaining).maxValue { amount in
                bestRecipe(from: ingredient + 1, remaining: remaining - amount, totals: adding(amount))
            } ?? 0
        }
        return bestRecipe(from: 0, remaining: 100, totals: Array(repeating: 0, count: 5))
    }

    public func solvePart1() -> Int { bestScore() }
    public func solvePart2() -> Int { bestScore(calories: 500) }
}
