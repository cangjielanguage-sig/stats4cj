package stats4cj.exception

public class NegativeException <: Exception {
    public init() {
        super("Must not contain negative values.")
    }
}
