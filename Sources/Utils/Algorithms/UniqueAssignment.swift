extension Dictionary {
    /// Resolves forced choices. Ambiguous or inconsistent candidates have no unique assignment.
    package func uniqueAssignment<Candidate>() -> [Key: Candidate]? where Value == Set<Candidate> {
        var remaining = self
        var assignment: [Key: Candidate] = [:]
        while let (key, choices) = remaining.first(where: { $0.value.count == 1 }), let choice = choices.first {
            assignment[key] = choice
            remaining.removeValue(forKey: key)
            for other in remaining.keys {
                remaining[other]?.remove(choice)
            }
        }
        return remaining.isEmpty ? assignment : nil
    }
}
