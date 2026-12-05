import Utils

public final class AoC_2019_Day14 {
    private struct Ingredient {
        let name: String
        let amount: Int

        init(_ text: Substring) throws {
            let (quantity, chemical) = try text.split(separator: " ").elements()
            guard let amount = Int(quantity), amount > 0 else { throw ParseError() }
            self.amount = amount
            name = String(chemical)
        }
    }

    private struct Reaction {
        let output: Ingredient
        let inputs: [Ingredient]
    }

    private let reactions: [String: Reaction]

    public init(_ input: Input) throws {
        let recipes = try input.wholeInput.lines.map { line in
            let (ingredients, result) = try line.split(separator: " => ").elements()
            let output = try Ingredient(result)
            let inputs = try ingredients.split(separator: ", ").map(Ingredient.init)
            return (output.name, Reaction(output: output, inputs: inputs))
        }
        reactions = Dictionary(uniqueKeysWithValues: recipes)
    }

    private func ore(for fuel: Int) -> Int {
        var surplus: [String: Int] = [:]
        func make(_ chemical: String, amount: Int) -> Int {
            if chemical == "ORE" { return amount }
            let available = min(amount, surplus[chemical, default: 0])
            surplus[chemical, default: 0] -= available
            let required = amount - available
            guard required > 0 else { return 0 }
            let recipe = reactions[chemical]!
            let batches = (required + recipe.output.amount - 1) / recipe.output.amount
            surplus[chemical, default: 0] += batches * recipe.output.amount - required
            return recipe.inputs.sum { make($0.name, amount: batches * $0.amount) }
        }
        return make("FUEL", amount: fuel)
    }

    public func solvePart1() -> Int { ore(for: 1) }

    public func solvePart2() -> Int {
        let budget = 1_000_000_000_000
        var low = 0, high = 1
        while ore(for: high) <= budget { low = high; high *= 2 }
        while low + 1 < high {
            let candidate = low + (high - low) / 2
            if ore(for: candidate) <= budget { low = candidate } else { high = candidate }
        }
        return low
    }
}
