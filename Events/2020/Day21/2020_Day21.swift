import Utils

public final class AoC_2020_Day21 {
    private let ingredients: [String]
    private let candidates: [String: Set<String>]

    public init(_ input: Input) throws {
        var ingredients: [String] = []
        var candidates: [String: Set<String>] = [:]
        for line in try input.wholeInput.lines {
            let parts = line.components(separatedBy: " (contains ")
            let food = parts[0].split(separator: " ").map(String.init)
            ingredients.append(contentsOf: food)
            guard parts.count > 1 else { continue }
            guard parts.count == 2, let label = parts.last else { throw ParseError(line) }
            guard label.last == ")" else { throw ParseError(line) }
            for allergen in label.dropLast().split(separator: ", ").map(String.init) {
                candidates[allergen] = candidates[allergen]?.intersection(food) ?? Set(food)
            }
        }
        self.ingredients = ingredients
        self.candidates = candidates
    }

    public func solvePart1() -> Int {
        let suspects = Set(candidates.values.joined())
        return ingredients.count { !suspects.contains($0) }
    }

    public func solvePart2() -> String {
        guard let allergens = candidates.uniqueAssignment() else { return "" }
        return allergens.sorted { $0.key < $1.key }.map(\.value).joined(separator: ",")
    }
}
