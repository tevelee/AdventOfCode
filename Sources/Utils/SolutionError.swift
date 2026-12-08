/// The puzzle's constraints prevent the solver from producing the requested answer.
public struct SolutionError: Error, Equatable, CustomStringConvertible {
    public let description: String

    public init(_ description: String) {
        self.description = description
    }
}
