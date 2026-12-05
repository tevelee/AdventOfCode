import Utils

public final class AoC_2015_Day19 {
    private let rules: [(from: String, to: String)]
    private let molecule: String

    public init(_ input: Input) throws {
        let (recipes, target) = try input.wholeInput.paragraphs.elements()
        guard let target = target.first else { throw ParseError() }
        molecule = target
        rules = try recipes.map { try $0.components(separatedBy: " => ").elements() }
    }

    package func replacements() -> Set<String> {
        var products: Set<String> = []
        for (from, to) in rules {
            for index in molecule.indices where molecule[index...].hasPrefix(from) {
                let end = molecule.index(index, offsetBy: from.count)
                products.insert(molecule[..<index] + to + molecule[end...])
            }
        }
        return products
    }

    public func solvePart1() -> Int { replacements().count }

    private func atoms(in molecule: String) -> [String] {
        var atoms: [String] = []
        for character in molecule {
            if character.isLowercase && !atoms.isEmpty { atoms[atoms.count - 1].append(character) }
            else { atoms.append(String(character)) }
        }
        return atoms
    }

    public func solvePart2() -> Int {
        // Parse the molecule with the replacement grammar. Each real replacement
        // costs one step; internal pairs only split long productions into two.
        struct Pair: Hashable { let left, right: String }
        typealias Production = (parent: String, cost: Int)
        var binary: [Pair: [Production]] = [:], unary: [String: [String]] = [:]
        for (ruleIndex, rule) in rules.enumerated() {
            let children = atoms(in: rule.to)
            if children.count == 1 { unary[children[0], default: []].append(rule.from); continue }
            var parent = rule.from
            for index in children.indices.dropLast() {
                let last = index == children.count - 2
                let right = last ? children[index + 1] : "#\(ruleIndex).\(index)"
                binary[Pair(left: children[index], right: right), default: []].append((parent, index == 0 ? 1 : 0))
                parent = right
            }
        }

        let target = atoms(in: molecule), size = target.count + 1
        var costs = Array(repeating: [String: Int](), count: size * size)
        for end in 1..<size {
            for start in (0..<end).reversed() {
                var cell: [String: Int] = end == start + 1 ? [target[start]: 0] : [:]
                for split in (start + 1)..<end {
                    let right = costs[split * size + end]
                    guard !right.isEmpty else { continue }
                    for (leftAtom, leftCost) in costs[start * size + split] {
                        for (rightAtom, rightCost) in right {
                            let pair = Pair(left: leftAtom, right: rightAtom)
                            for (parent, step) in binary[pair, default: []] {
                                cell[parent] = min(cell[parent, default: .max], leftCost + rightCost + step)
                            }
                        }
                    }
                }
                var pending = Array(cell.keys)
                while let child = pending.popLast() {
                    let cost = cell[child]! + 1
                    for parent in unary[child, default: []] where cost < cell[parent, default: .max] {
                        cell[parent] = cost
                        pending.append(parent)
                    }
                }
                costs[start * size + end] = cell
            }
        }
        return costs[target.count]["e"] ?? 0
    }
}
